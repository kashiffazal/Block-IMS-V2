import React, { Component } from 'react';
import { Row, Col, Button, Modal } from 'antd';
import { SetDatePicker } from '../../../../services';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MFS from '../../../../services/multiple_field_services';
import BuyerForm from '../../../create_accounts_list/forms/buyer';

class MultipleDeliveryBy extends Component {
  constructor(props) {
    super(props);
  this.state = {
    rowArr: [1],
    rowNestedObj: {},
    fieldValues: {},
    viewAddNewBuyerModal: false,
    updatableBuyerFieldName: ''
  }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
    });
  }//End function


  onChangeNestedVal = (fieldName, fieldValue, parentIndex) => {
    this.setState({ fieldValues: MFS.onChangeNestd(fieldName, fieldValue, parentIndex, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
    })
  }//End function

  setFormOnLoad = () => {
    if (this.props.formValues.delivery_details) {
      let data = this.props.formValues.delivery_details;
      //console.log(data);
      // let data = {
      //   delivery_date: { 1: SetDatePicker('02-03-2020'), 2: SetDatePicker('21-03-2020'), 3: SetDatePicker('28-03-2020') },
      //   delivery_from: { 1: '9', 2: '9', 3: '8' },
      //   delivery_quantity: { 1: 34443, 2: 900, 3: 789 },
      //   nested: {
      //     1: {
      //       delivery_date_nes1: { 1: SetDatePicker('17-03-2020'), 2: SetDatePicker('14-03-2020') },
      //       delivery_from_nes1: { 1: '8', 2: '9' },
      //       delivery_quantity_nes1: { 1: 34, 2: 1000 }
      //     },
      //     3: {
      //       delivery_date_nes3: { 1: SetDatePicker('28-03-2020'), 2: SetDatePicker('27-03-2020'), 4: SetDatePicker('28-03-2020') },
      //       delivery_from_nes3: { 1: '9', 2: '8', 4: '9' },
      //       delivery_quantity_nes3: { 1: 788, 2: 799, 4: 800 }
      //     }
      //   }
      // }
      // this.setState({ fieldValues: data });

      let set = MFS.loadDataOnMount(data, ['delivery_date'], SetDatePicker);
      //console.log(set);
      this.setState({ rowArr: set.rowArr, fieldValues: data, rowNestedObj: set.rowNestedObj }, () => {
        this.props.fp.setFieldsValue(set.formValObj)
      })
    }//End if condition
  }//End function

  render() {
    const data = this.props.data;
    // const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const rowNestedObj = this.state.rowNestedObj;
    const fv = this.state.fieldValues;
    return (
      <div className="showHide">
        {rowArr.map((item, index) => {
          return (
            <span key={index}>
              <Row gutter={window.rowGutter}>
                <Col lg={6} md={12}>
                  <AntInput type="datepicker" label="Delivery Date" name={`delivery_date%${item}`}  onChange={(e) => this.onChangeVal(`delivery_date%${item}`, e)} />
                </Col>
                <Col lg={6} md={12}>
                  <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBuyerModal: true, updatableBuyerFieldName : `delivery_from%${item}` })}><i className="las la-plus-circle add_new_icon"></i> Add New Buyer</button>
                  <AntInput type="select" label="Delivery From" name={`delivery_from%${item}`}  options={data.buyer} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => this.onChangeVal(`delivery_from%${item}`, e)} />
                </Col>
                <Col lg={6} md={12}>
                  <AntInput type="number" name={`delivery_quantity%${item}`}
                    className="hide-arrow number-text-right"
                    step={0}
                    
                    onChange={(e) => this.onChangeVal(`delivery_quantity%${item}`, e)}
                    label="Delivery Quantity"
                    placeholder="Please type delivery quantity"
                  />
                </Col>
                <Col lg={6} md={12}>
                  <Row gutter={10}>
                    <Col lg={8} md={8} sm={8} xs={8}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.addNestedDisabled(rowNestedObj[item])}
                        onClick={() => this.setState({ rowNestedObj: MFS.addNestedRow(rowNestedObj, item) })}><i className="las la-arrow-circle-down pos-relative top-1 fs-18" /></Button>
                    </Col>
                    <Col lg={8} md={8} sm={8} xs={8}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.addDisabled(rowArr, index)}
                        onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}>Add</Button>
                    </Col>
                    <Col lg={8} md={8} sm={8} xs={8}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.lessDisabled(rowArr)}
                        onClick={() => {
                          let rr = MFS.removeRow(rowArr, index, fv, item);
                          this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                        }}>Less</Button>
                    </Col>
                  </Row>
                </Col>
              </Row>
              {rowNestedObj[item] && rowNestedObj[item].map((nItem, nIndex) => {
                return (
                  <div key={nIndex} className="nested-milti-container">
                    <Row gutter={window.rowGutter} type="flex">
                      <Col lg={6} md={12} sm={24} xs={24} className="nested-multi-field">
                        <span className="arrow"><i className="las la-level-up-alt"></i></span>
                        <AntInput type="datepicker" label="Delivery Date" containerClassName="field" name={`delivery_date_nes${item}%${nItem}`}  onChange={(e) => this.onChangeNestedVal(`delivery_date_nes${item}%${nItem}`, e, item)} />
                      </Col>
                      <Col lg={6} md={12} sm={24} xs={24} className="nested-multi-field">
                        <span className="arrow"><i className="las la-level-up-alt"></i></span>
                        <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBuyerModal: true, updatableBuyerFieldName : `delivery_from_nes${item}%${nItem}` })}><i className="las la-plus-circle add_new_icon"></i> Add New</button>
                        <AntInput containerClassName="field" type="select" label="Delivery From" name={`delivery_from_nes${item}%${nItem}`}  options={data.buyer} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => this.onChangeNestedVal(`delivery_from_nes${item}%${nItem}`, e, item)} />
                      </Col>
                      <Col lg={6} md={12} sm={24} xs={24} className="nested-multi-field">
                        <span className="arrow"><i className="las la-level-up-alt"></i></span>
                        <AntInput type="number" name={`delivery_quantity_nes${item}%${nItem}`}
                          containerClassName="field"
                          className="hide-arrow number-text-right"
                          step={0}
                          
                          onChange={(e) => this.onChangeNestedVal(`delivery_quantity_nes${item}%${nItem}`, e, item)}
                          label="Delivery Quantity"
                          placeholder="Please type delivery quantity"
                        />
                      </Col>
                      <Col lg={6} md={12} sm={24} xs={24} className="nested-multi-field">
                        <span className="arrow"><i className="las la-level-up-alt"></i></span>
                        <Row gutter={10} className="multi-btn">
                          <Col lg={12} md={12} sm={12} xs={12}>
                            <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                              disabled={MFS.addNestedDisabled(rowNestedObj[item], nIndex)}
                              onClick={() => this.setState({ rowNestedObj: MFS.addNestedRow(rowNestedObj, item) })}
                            >Add</Button>
                          </Col>
                          <Col lg={12} md={12} sm={12} xs={12}>
                            <Button className="w-full btn_label_space btn_side_by_side" type="dashed" onClick={() => {
                              let nrr = MFS.lessNestedRow(rowNestedObj, item, nIndex, fv);
                              this.setState({ rowNestedObj: nrr[0], fieldValues: nrr[1] })
                            }}>Less</Button>
                          </Col>
                        </Row>
                      </Col>
                    </Row>
                  </div>
                )
              })}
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
          {this.state.viewAddNewBuyerModal && <BuyerForm responsive={true} closeModal={(e) => this.setState({ viewAddNewBuyerModal: e })} addBuyerData={(e) => this.props.updateData(e, 'buyer', this.state.updatableBuyerFieldName)} />}
        </Modal>
      </div>
    );//End return
  }//End render

  componentDidMount() { this.setFormOnLoad(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) { this.setFormOnLoad(); }//End if condition
  }//End componentDidMount

}//End Class
export default MultipleDeliveryBy;