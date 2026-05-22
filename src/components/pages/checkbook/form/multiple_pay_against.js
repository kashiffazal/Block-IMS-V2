import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import MFS from '../../../services/multiple_field_services';
import ModalPOSOAmountLedger from '../../mutual/modalPOSOAmountLedger';
import { GetObjectFromArr } from '../../../services';

class MultiplePayAgainst extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      fieldValues: {},
      disabledOnMaxAmount: false,
      showLedgerModal: {}
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue, callBack = false) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
      if (callBack) { callBack(); }
    });
  }//End function

  setFieldsOnLoad = () => {
    //If amount is get without SO list ('-' value is set from parent component for single amount field without SO list)
    if (this.props.data.amount_list.length === 1 && this.props.data.amount_list[0].value === '-') {
      this.onChangeVal(`payAmountList%1`, '-', () => {
        let obj = {};
        obj[`payAmountList%1`] = '-';
        this.props.fp.setFieldsValue(obj);
        //this.getSelectedAmount(index, e);
      });
    } else if (this.props.data.amount_list.length === 1) {
      this.onChangeVal(`payAmountList%1`, this.props.data.amount_list[0].value, () => {
        let obj = {};
        obj[`payAmountList%1`] = this.props.data.amount_list[0].value;
        this.props.fp.setFieldsValue(obj);
        //this.getSelectedAmount(index, e);
      });
    }//End if condition





    if (this.props.formValues.pay_against_data) {
      // console.log(this.props.formValues.pay_against_data);
      let data = this.props.formValues.pay_against_data;
      //console.log('check');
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
    const singleAmount = (data.amount_list.length === 1);
    const moreSingleAmount = (data.amount_list.length > 1);
    // console.log(data.amount_list.length);
    return (
      <React.Fragment>
        {rowArr.map((item, index) => {
          return (
            <div className="inner-multi-container" key={index}>
              <Row gutter={window.rowGutter}>
                <Col
                  lg={(singleAmount || !moreSingleAmount) ? 16 : 8}
                  md={(singleAmount || !moreSingleAmount) ? 16 : 8} 
                  sm={12} xs={24}>
                  <AntInput type="select" label={`${data.label_name} Number`} name={`po_im_number%${item}`} options={data.po_im_list} filter={true}
                    onChange={(e) => this.onChangeVal(`po_im_number%${item}`, e)}
                  />
                </Col>
                <Col lg={8} md={8} sm={12} xs={24}>

                  {this.props.allowLedger && <span className="field-side-label">{fv['po_im_number'] &&
                    <React.Fragment>
                      <button type="button" className="btnToLink" onClick={() => this.showLedgerInModal(index, !st.showLedgerModal[index])}>
                        {GetObjectFromArr(fv['po_im_number'][item], 'value', data.po_im_list).amount}
                      </button>
                      <ModalPOSOAmountLedger onClose={() => this.showLedgerInModal(index, false)} visible={st.showLedgerModal[index]} type="po" soRefId={fv['po_im_number'][item]} />
                    </React.Fragment>
                  }</span>}

                  <AntInput type="select" label='Amount' name={`payAmountList%${item}`} options={data.amount_list} filter={true}
                    onChange={(e) => {
                      this.onChangeVal(`payAmountList%${item}`, e, () => {
                        //this.getSelectedAmount(index, e);
                      });
                    }}
                    disabled={singleAmount || (data.amount_list.length < 1)}
                  // && data.amount_list[0].value === '-')
                  />
                  {/* {(amList.length === 1 && amList[0].value === '-') && ? } */}


                </Col>
                {moreSingleAmount &&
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
          )
        })}
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    //Update selected Check amount on change
    if (prevProps.data.amount_list !== this.props.data.amount_list) {
      // console.log(this.props.formValues.pay_against_data);
      // console.log(this.props.data.amount_list);
      let paData = this.props.formValues.pay_against_data;
      let amList = this.props.data.amount_list;
      //console.log(paData);
      if (paData && paData.payAmountList) {
        if ((amList.length === 1 && amList[0].value === '-')) {
          // console.log(paData.payAmountList);
          paData.payAmountList[1] = amList[0].value;
        } else {
          if (amList.lenth > 0) {
            Object.keys(paData.payAmountList).forEach(i => {
              paData.payAmountList[i] = amList[parseInt(paData.payAmountList[i])].value;
            })
          } else {
            paData.payAmountList[1] = '';
          }//End if condition
          this.setFieldsOnLoad();
        }//End if condition
      }//End if condition
    }
  }//End componentDidMount
}//End Class
export default MultiplePayAgainst;