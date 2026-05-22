import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import MFS from '../../../services/multiple_field_services';
import ModalPOSOAmountLedger from '../../mutual/modalPOSOAmountLedger';
import { GetObjectFromArr } from '../../../services';
import moment from "moment";

class MultipleReceivedAgainst extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      fieldValues: {},
      disabledOnMaxAmount: false,
      showLedgerModal: {}
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
    });
  }//End function



  setFieldsOnLoad = () => {
    if (this.props.formValues.received_against_data) {
      let data = this.props.formValues.received_against_data;
      data['cheque_date'] && Object.keys(data['cheque_date']).forEach(item => {
        data['cheque_date'][item] = (data['cheque_date'][item] && data['cheque_date'][item] !== '-') ? moment(data['cheque_date'][item]) : '';
      });
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.fp.setFieldsValue(set.formValObj);
      })
    }//End if condition
  }//End if condition

  showLedgerInModal = (index, status) => {
    let showLedgerModal = this.state.showLedgerModal;
    showLedgerModal[index] = status;
    this.setState({ showLedgerModal });
  }//End function

  render() {
    const pr = this.props;
    const data = pr.data;
    // const fp = pr.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    const st = this.state;

    const noAll = (!pr.chequeNum && !pr.chequeBank && !pr.multifields);
    const yesAll = (pr.chequeNum && pr.chequeBank && pr.multifields);
    const yesMulOneOf = (pr.multifields && (!pr.chequeNum || !pr.chequeBank));
    const yesMulNonOf = (pr.multifields && (!pr.chequeNum && !pr.chequeBank));
    const noMulYesAll = (!pr.multifields && (pr.chequeNum && pr.chequeBank));
    return (


      rowArr.map((item, index) => {
        return (
          <React.Fragment key={index}>
            <div className="inner-multi-container">
              <Row gutter={window.rowGutter} >
                {/* <Col md={(!pr.chequeNum && !pr.chequeBank) ? ((!pr.chequeNum && !pr.chequeBank && !pr.multifields) ? 8 : 24) : ((pr.chequeNum && pr.chequeBank && pr.multifields) ? 8 : ((!pr.multifields && pr.chequeNum && pr.chequeBank) ? 16 : 24))} sm={24} xs={24}> */}
                <Col md={(noAll || yesAll) ? 8 : (yesMulOneOf ? (yesMulNonOf ? 24 : 16) : (noMulYesAll ? 16 : 24))} sm={(pr.chequeNum || pr.chequeBank) ? ((pr.chequeNum && pr.chequeBank) ? 24 : 12) : 24} xs={24}>
                  <AntInput type="select" label={`${data.label_name} Number`} name={`so_im_number%${item}`} options={data.so_im_list} filter={true}
                    onChange={(e) => this.onChangeVal(`so_im_number%${item}`, e)}
                  />
                </Col>
                <Col md={8} sm={12} xs={24}>
                  <AntInput type="datepicker" label="Cheque Date" name={`cheque_date%${item}`} options={data} onChange={(e) => this.onChangeVal(`cheque_date%${item}`, e)}
                  />
                </Col>
                <Col md={8} sm={12} xs={24}>

                  {this.props.allowLedger && <span className="field-side-label">{fv['so_im_number'] &&
                    <React.Fragment>
                      <button type="button" className="btnToLink" onClick={() => this.showLedgerInModal(index, !st.showLedgerModal[index])}>
                        {GetObjectFromArr(fv['so_im_number'][item], 'value', data.so_im_list).amount}
                      </button>
                      <ModalPOSOAmountLedger onClose={() => this.showLedgerInModal(index, false)} visible={st.showLedgerModal[index]} type="so" soRefId={fv['so_im_number'][item]} />
                    </React.Fragment>
                  }</span>}

                  <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Amount" placeholder="e.g. 75000" name={`amount%${item}`} comma={true}
                    onChange={(e) => this.onChangeVal(`amount%${item}`, e)}
                    max={this.props.maxAmount ? this.props.maxAmount : undefined}
                  />
                </Col>
                {pr.chequeNum &&
                  <Col md={8} sm={12} xs={24}>
                    <AntInput label="Cheque Number" name={`cheque_number%${item}`} placeholder="Please type cheque number" onChange={(e) => this.onChangeVal(`cheque_number%${item}`, e)} noRequired={true} />
                  </Col>
                }
                {pr.chequeBank &&
                  <Col md={8} sm={12} xs={24}>
                    <AntInput label="Cheque Bank" type="select" name={`cheque_bank_ref_id%${item}`} options={data.bank_list} setValueLabel={['id', 'bank_title']} onChange={(e) => this.onChangeVal(`cheque_bank_ref_id%${item}`, e)} noRequired={true} />
                  </Col>
                }
                {pr.multifields &&
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <Row gutter={10} className="m-b-15">
                      <Col lg={12} md={12} sm={12} xs={12}>
                        <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                          onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
                          disabled={MFS.addDisabled(rowArr, index) || this.state.disabledOnMaxAmount}
                        >Add <i className="las la-plus-circle m-l-3" /></Button>
                      </Col>
                      <Col lg={12} md={12} sm={12} xs={12}>
                        <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                          disabled={MFS.lessDisabled(rowArr)}
                          onClick={() => {
                            let rr = MFS.removeRow(rowArr, index, fv, item);
                            this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                          }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                      </Col>
                    </Row>
                  </Col>
                }
              </Row>
            </div>
            {/* <hr className="hr-2 m-t-5 m-b-15" /> */}
          </React.Fragment>
        )
      })
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  // componentDidUpdate(prevProps) {
  //   console.log(prevProps.formValues.received_against_data,this.props.formValues.received_against_data)
  //   if ((prevProps.formValues.received_against_data !== this.props.formValues.received_against_data)) { 
  //   console.log('===============================');
  //     this.setFieldsOnLoad() 
  //   }//End if condition
  // }//End componentDidMount


}//End Class
export default MultipleReceivedAgainst;