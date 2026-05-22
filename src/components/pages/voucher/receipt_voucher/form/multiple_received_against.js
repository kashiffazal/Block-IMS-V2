import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MFS from '../../../../services/multiple_field_services';
import { singleObjSum, GetObjectFromArr } from '../../../../services';
import ModalPOSOAmountLedger from '../../../mutual/modalPOSOAmountLedger';

class MultipleReceivedAgainst extends Component {
  constructor(props) {
    super(props);
  this.state = {
    rowArr: [1],
    fieldValues: {},
    showLedgerModal: {}
  }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
      this.state.fieldValues.amount_re && this.props.totalAmount(singleObjSum(this.state.fieldValues.amount_re));
    });
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.formValues.rec_against_data) {
      let data = this.props.formValues.rec_against_data;
      // data['cheque_date'] && Object.keys(data['cheque_date']).forEach(item => {
      //   data['cheque_date'][item] = (data['cheque_date'][item] && data['cheque_date'][item] !== '-') ? moment(data['cheque_date'][item]) : '';
      // });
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
    const data = this.props.data;
    // const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    const st = this.state;
    return (
      <React.Fragment>
        {rowArr.map((item, index) => {
          return (
            <Row gutter={window.rowGutter} key={index}>
              <Col lg={8} md={8} sm={12} xs={24}>
                <AntInput type="select" label={`${data.label_name} Number`} name={`so_im_number%${item}`}  options={data.so_im_list} filter={true}
                  onChange={(e) => this.onChangeVal(`so_im_number%${item}`, e)}
                />
              </Col>
              <Col lg={8} md={8} sm={12} xs={24}>


                {this.props.allowLedger && <span className="field-side-label">{fv['so_im_number'] &&
                  <React.Fragment>
                    <button type="button" className="btnToLink" onClick={() => this.showLedgerInModal(index, !st.showLedgerModal[index])}>
                      {GetObjectFromArr(fv['so_im_number'][item], 'value', data.so_im_list).amount}
                    </button>
                    <ModalPOSOAmountLedger onClose={() => this.showLedgerInModal(index, false)} visible={st.showLedgerModal[index]} type="so" soRefId={fv['so_im_number'][item]} />
                  </React.Fragment>
                }</span>}


                <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Amount" placeholder="e.g. 75000" name={`amount_re%${item}`}  comma={true}
                  onChange={(e) => this.onChangeVal(`amount_re%${item}`, e)}
                  max={this.props.maxAmount ? this.props.maxAmount : undefined}
                />
              </Col>
              <Col lg={8} md={8} sm={24} xs={24}>
                <Row gutter={10} className="m-b-15">
                  <Col lg={12} md={12} sm={12} xs={12}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                      onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
                      disabled={MFS.addDisabled(rowArr, index) || (data.so_im_list && ((index + 1) === data.so_im_list.length))}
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
            </Row>

          )
        })
        }
      </React.Fragment >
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