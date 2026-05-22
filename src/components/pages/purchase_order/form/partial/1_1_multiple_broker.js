import React, { Component } from 'react';
import { Row, Col, Button, Modal } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MFS from '../../../../services/multiple_field_services';
import BrokerForm from '../../../create_accounts_list/forms/broker';

class MultipleBroker extends Component {
  constructor(props) {
    super(props);
  this.state = {
    rowArr: [1],
    fieldValues: {},
    viewAddNewBrokerModal: false,//Visible Add Broker modal
    updatableBrokerFieldName: ''
  }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
    });
  }//End function

  onChangeBrokeryType = (index, value) => {
    this.onChangeVal(`brokery_type_ref_id%${index}`, value);
    let obj = {};
    obj[`brokery%${index}`] = '';
    if (value === '37') {//If it's NETT
      this.onChangeVal(`brokery%${index}`, '0');
      obj[`brokery%${index}`] = '0';
    }//End if condition
    this.props.fp.setFieldsValue(obj);
  }//End function

  addNewBrokerInList = (e) => {
    this.props.updateData(e, 'broker', this.state.updatableBrokerFieldName, false);
    this.onChangeVal(this.state.updatableBrokerFieldName, e.id);
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.formValues.brokery_details) {
      let data = this.props.formValues.brokery_details;
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.fp.setFieldsValue(set.formValObj)
      })
    }//End if condition
  }//End if condition

  render() {
    const data = this.props.data;
    const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    const multifields = this.props.multifields;
    return (
      <React.Fragment>
        {rowArr.map((item, index) => {
          return (
            <React.Fragment key={index}>
              <Col lg={6} md={12} sm={24} xs={24}>
                {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBrokerModal: true, updatableBrokerFieldName: `broker_ref_id%${item}` })}><i className="las la-plus-circle add_new_icon"></i> Add New Broker</button>}
                <AntInput type="select" label="Broker" name={`broker_ref_id%${item}`}  options={data.broker} setValueLabel={['id', 'ac_name']} filter={true}
                  onChange={(e) => this.onChangeVal(`broker_ref_id%${item}`, e)}
                  disabled={data.partialReceived}
                  noRequired={true}
                />
              </Col>
              <Col lg={6} md={12} sm={24} xs={24}>
                <AntInput type="select" label="Brokery Type" name={`brokery_type_ref_id%${item}`}  options={data.brokery_type} filter={true}
                  //onChange={(e) => this.onChangeVal(`brokery_type_ref_id%${item}`, e)}
                  onChange={(e) => this.onChangeBrokeryType(item, e)}
                  disabled={data.partialReceived}
                  noRequired={fp && !fp.getFieldValue(`broker_ref_id%${item}`)}
                />
              </Col>
              <Col lg={6} md={12} sm={24} xs={24}>
                <AntInput
                  name={`brokery%${item}`}
                  type="number"
                  className="hide-arrow number-text-right"
                  step={0}
                  
                  //onChange={(e) => ocf(`brokery%${item}`, e)}
                  onChange={(e) => this.onChangeVal(`brokery%${item}`, e)}
                  label={fp && (
                    (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '1' ? 'Brokery Per Bags' :
                      (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '2' ? 'Brokery Per KG' :
                        (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '3' ? 'Brokery by Percent (%)' :
                          (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '4' ? 'Brokery Fixed Amount' :
                            (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '37' ? 'No Brokery' : 'Rate')))))
                  )}
                  placeholder={fp && (
                    (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '1' ? 'Rate Per Bags' :
                      (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '2' ? 'Rate Per KG' :
                        (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '3' ? 'Rate by Percent (%)' :
                          (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '4' ? 'Fixed brokery Amount' :
                            (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '37' ? '0' : 'Please select brokery type')))))
                  )}
                  comma={fp && fp.getFieldValue(`brokery_type_ref_id%${item}`) !== '3' ? true : false}
                  disabled={fp && (!fp.getFieldValue(`brokery_type_ref_id%${item}`) || (fp.getFieldValue(`brokery_type_ref_id%${item}`) === '37') || data.partialReceived)}
                  noRequired={fp && !fp.getFieldValue(`broker_ref_id%${item}`)}
                />
              </Col>
              {multifields &&
                <Col lg={6} md={12} sm={24} xs={24}>
                  <Row gutter={10} className="m-b-15">
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
                        disabled={MFS.addDisabled(rowArr, index) || data.partialReceived}
                      >Add <i className="las la-plus-circle m-l-3" /></Button>
                    </Col>
                    <Col lg={12} md={12} sm={12} xs={12}>
                      <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                        disabled={MFS.lessDisabled(rowArr) || data.partialReceived}
                        onClick={() => {
                          let rr = MFS.removeRow(rowArr, index, fv, item);
                          this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                        }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                    </Col>
                  </Row>
                </Col>
              }

            </React.Fragment>
          )
        })}

        {/*Add New Broker Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Broker"
          visible={this.state.viewAddNewBrokerModal}
          onOk={() => this.setState({ viewAddNewBrokerModal: false })}
          onCancel={() => this.setState({ viewAddNewBrokerModal: false })}
          footer={[]}
        >
          {this.state.viewAddNewBrokerModal && <BrokerForm responsive={true} closeModal={(e) => this.setState({ viewAddNewBrokerModal: e })} addBrokerData={(e) => this.addNewBrokerInList(e)} subGroupList={this.props.subGroupList} />}
        </Modal>

      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) { this.setFieldsOnLoad() }//End if condition
  }//End componentDidMount


}//End Class
export default MultipleBroker;