import React, { Component } from 'react';
import { Row, Col, Button, Modal } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MFS from '../../../../services/multiple_field_services';
import { arraySum } from '../../../../services';
import BuyerForm from '../../../create_accounts_list/forms/buyer';

class MultipleOnAccountBuyer extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      fieldValues: {},
      quantity: [],
      viewAddNewBuyerModal: false,
      updatableBuyerFieldName: ''
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
    });
  }//End function

  onChangeQuantity = (e, index, type = false) => {
    let quantity = [...this.state.quantity];
    let fvq = this.props.formValues.quantity ? this.props.formValues.quantity : 0;
    //Calculate amount from percentage
    if (type === '9') { e = Math.floor((fvq * e) / 100); }//End if condition
    quantity[index] = e;
    this.setState({ quantity }, () => {
      quantity = arraySum(quantity);
      if (fvq.toString().trim() === quantity.toString().trim()) {
        this.props.allowNext([true, quantity.toString()]);
      } else {
        this.props.allowNext([false, quantity.toString()]);
      }//End if condition
    });
  }//End function


  setQuantialInitial = (quantityVal, callBack = false) => {
    if (!this.props.fp.getFieldValue('on_account_percent_or_amount%1')) {
      let quantity = [quantityVal]
      this.setState({ quantity }, () => {
        this.props.fp.setFieldsValue({
          'on_account_type%1': '10',
          'on_account_percent_or_amount%1': quantityVal
        })
        this.onChangeVal(`on_account_type%1`, '10');
        this.onChangeVal(`on_account_percent_or_amount%1`, quantityVal);
        if (this.props.formValues.quantity === arraySum(this.state.quantity)) { this.props.allowNext([true, arraySum(this.state.quantity)]); }
        callBack && callBack();
      })
    } else {
      callBack && callBack();
    }//End if condition
  }//End function

  getQuantityTotalOnLoad = (data) => {
    let quantity = [];
    let fvq = this.props.formValues.quantity ? this.props.formValues.quantity : 0;
    Object.keys(data.on_account_type).map(item => {
      if (data.on_account_type[item] === '9') {
        return quantity.push(Math.floor((fvq * data.on_account_percent_or_amount[item]) / 100));
      } else {
        return quantity.push(data.on_account_percent_or_amount[item]);
      }//End if condition
    });
    this.setState({ quantity }, () => {
      if (fvq.toString() === arraySum(quantity).toString()) {
        this.props.allowNext([true, arraySum(quantity).toString()]);
      } else {
        this.props.allowNext([false, arraySum(quantity).toString()]);
      }
    });
  }//End function

  addNewBuyerInList = (e) => {
    this.props.updateData(e, 'buyer', this.state.updatableBuyerFieldName, false);
    this.onChangeVal(this.state.updatableBuyerFieldName, e.id);
  }//End function

  setFormOnLoad = () => {
    let fv = this.props.formValues;
    let fp = this.props.fp;
    if (fv.on_account_details) {
      let data = fv.on_account_details;
      //console.log(data);
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        fp.setFieldsValue(set.formValObj);
        setTimeout(() => {
          this.setQuantialInitial(fv.quantity, () => {
            this.getQuantityTotalOnLoad(fv.on_account_details);
          });
        }, 100);
      });
    } else {
      this.setQuantialInitial(fv.quantity);
    }//End if condition
  }//End function




  render() {
    const data = this.props.data;
    const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    return (
      <div className="showHide">
        {rowArr.map((item, index) => {
          return (
            <span key={index}>
              <Row gutter={window.rowGutter}>
                <Col lg={6} md={12} sm={24} xs={24}>
                  {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBuyerModal: true, updatableBuyerFieldName: `on_account_of%${item}` })}><i className="las la-plus-circle add_new_icon"></i> Add New Buyer</button>}
                  <AntInput type="select" label="On Account of" name={`on_account_of%${item}`} options={data.buyer} setValueLabel={['id', 'ac_name']} filter={true}
                    onChange={(e) => this.onChangeVal(`on_account_of%${item}`, e)}
                    disabled={data.partialReceived}
                  />
                </Col>
                <Col lg={6} md={12} sm={24} xs={24}>
                  <AntInput type="select" label="On Account Type" name={`on_account_type%${item}`} options={data.on_account} filter={true}
                    onChange={(e) => {
                      this.onChangeVal(`on_account_type%${item}`, e);
                      var obj = {}
                      obj[`on_account_percent_or_amount%${item}`] = '';
                      fp.setFieldsValue(obj);
                      this.onChangeQuantity(0, index)
                    }}
                    disabled={data.partialReceived}
                  />
                </Col>
                <Col lg={6} md={12} sm={24} xs={24}>
                  <AntInput
                    name={`on_account_percent_or_amount%${item}`}
                    type="number"
                    className="hide-arrow number-text-right"
                    step={0}

                    onChange={(e) => {
                      this.onChangeVal(`on_account_percent_or_amount%${item}`, e);
                      this.onChangeQuantity(e, index, fp.getFieldValue(`on_account_type%${item}`));
                    }}
                    label={
                      (fp.getFieldValue(`on_account_type%${item}`) === '9' ? 'Percentage (%)' :
                        (fp.getFieldValue(`on_account_type%${item}`) === '10' ? 'Quantity' : 'Select On Account Type'))
                    }
                    placeholder={'Please ' +
                      (fp.getFieldValue(`on_account_type%${item}`) === '9' ? 'type percentage' :
                        (fp.getFieldValue(`on_account_type%${item}`) === '10' ? 'type quantity' : 'select On Account Type'))
                    }
                    disabled={!fp.getFieldValue(`on_account_type%${item}`) || data.partialReceived}
                  />
                </Col>
                <Col lg={6} md={12} sm={24} xs={24}>
                  <Row gutter={10}>
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.addDisabled(rowArr, index) || data.partialReceived}
                        onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}>Add <i className="las la-plus-circle m-l-3" /></Button>
                    </Col>
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.lessDisabled(rowArr) || data.partialReceived}
                        onClick={() => {
                          let rr = MFS.removeRow(rowArr, index, fv, item);
                          this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                          this.onChangeQuantity(0, index)
                        }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                    </Col>
                  </Row>
                </Col>
              </Row>
            </span>
          )
        })}


        {/*Add New Buyer Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Buyer"
          visible={this.state.viewAddNewBuyerModal}
          onOk={() => this.setState({ viewAddNewBuyerModal: false })}
          onCancel={() => this.setState({ viewAddNewBuyerModal: false })}
          footer={[]}
        >
          {this.state.viewAddNewBuyerModal && <BuyerForm responsive={true} closeModal={(e) => this.setState({ viewAddNewBuyerModal: e })} addBuyerData={(e) => this.addNewBuyerInList(e)} subGroupList={data.sub_group_list} />}
        </Modal>

      </div>
    );//End return
  }//End render

  componentDidMount() { this.setFormOnLoad(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) { this.setFormOnLoad(); }//End if condition
  }//End componentDidMount

}//End Class
export default MultipleOnAccountBuyer;