import React, { Component } from 'react';
import { Row, Col, Button, Form, Spin, Alert } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MFS from '../../../../services/multiple_field_services';
import { HTTP } from '../../../../services';
// import ScreenLoader from '../../../../../externalComponents/screen-loader';

// import BuyerForm from '../../../../../create_accounts_list/forms/buyer';

class MultipleGroup extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      rowNestedObj: {},
      fieldValues: {},
      getLoader: false,
      groupList: []
      // viewAddNewBuyerModal: false,
      //updatableBuyerFieldName: ''
    }//End state
  }//End constructor
  formRef = React.createRef();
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

  reset = () => {
    this.setState({ rowArr: [1], fieldValues: {}, rowNestedObj: {} });
    this.formRef.current.resetFields();
  }//End function

  render() {
    const data = this.props.data;
    // const fp = this.formRef.current;
    const rowArr = this.state.rowArr;
    const rowNestedObj = this.state.rowNestedObj;
    const fv = this.state.fieldValues;
    const st = this.state;
    const acListBox = data.length > 1 ? true : false;
    return (
      <React.Fragment>
        <div className={acListBox ? 'flexList' : ''}>
          <div className="f-div">
            {acListBox ?
              <div className="listBox">
                <p>Selected Account List:</p>
                <ul>
                  {data.map((i, k) => {
                    return (<li key={k}><i className="las la-angle-double-right" />{i.ac_name}</li>)
                  })}
                </ul>
              </div>
              : <Alert
                description={<span><b>Selected Ac:</b> {data[0].ac_name}</span>}
                type="info"
              />
            }


          </div>
          <div className="s-div">
            <Spin spinning={st.getLoader} tip="Loading, Please wait">
              <Form className="showHide form-style-1" layout="vertical" ref={this.formRef} onFinish={() => this.props.onAdd(this.reset)}>
                {rowArr.map((item, index) => {
                  return (
                    <span key={index}>
                      <Row gutter={window.rowGutter}>
                        <Col lg={12} md={12}>
                          {/* <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBuyerModal: true, updatableBuyerFieldName: `delivery_from%${item}` })}><i className="las la-plus-circle add_new_icon"></i> Add New Buyer</button> */}
                          <AntInput type="select" label="Group Name" name={`group_name%${item}`} options={st.groupList} setValueLabel={['id', 'group_name']} filter={true} onChange={(e) => this.onChangeVal(`group_name%${item}`, e)} />
                        </Col>
                        <Col lg={12} md={12}>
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
                              <Col lg={12} md={12} sm={24} xs={24} className="nested-multi-field">
                                <span className="arrow"><i className="las la-undo"></i></span>
                                {/* <button className="field-side-label-btn" type="button" onClick={() => this.setState({ viewAddNewBuyerModal: true, updatableBuyerFieldName: `delivery_from_nes${item}%${nItem}` })}><i className="las la-plus-circle add_new_icon"></i> Add New</button> */}
                                <AntInput containerClassName="field" type="select" label="Group Name" name={`group_name_nes${item}%${nItem}`} options={st.groupList} setValueLabel={['id', 'group_name']} filter={true} onChange={(e) => this.onChangeNestedVal(`group_name_nes${item}%${nItem}`, e, item)} />
                              </Col>
                              <Col lg={12} md={12} sm={24} xs={24} className="nested-multi-field">
                                <span className="arrow"><i className="las la-undo"></i></span>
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

                {/*Add New Group Modal*/}
                {/* <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Buyer"
          visible={this.state.viewAddNewBuyerModal}
          onOk={() => this.setState({ viewAddNewBuyerModal: false })}
          onCancel={() => this.setState({ viewAddNewBuyerModal: false })}
          footer={[]}
        >
          {this.state.viewAddNewBuyerModal && <BuyerForm responsive={true} closeModal={(e) => this.setState({ viewAddNewBuyerModal: e })} addBuyerData={(e) => this.props.updateData(e, 'buyer', this.state.updatableBuyerFieldName)} />}
        </Modal> */}


                <hr className="hr-1 m-b-20" />
                <div className="flex-r-m m-t-7">
                  <Button size="large" htmlType="button" onClick={() => { this.props.onCancel(); this.reset() }}>Cancel</Button>&nbsp;&nbsp;
                  {/* <Button size="large" type="primary" htmlType="button" loading={this.props.postLoader} onClick={() => this.props.onAdd(this.reset)}>Add</Button> */}
                  <Button size="large" type="primary" htmlType="submit" loading={this.props.postLoader}>Add</Button>
                </div>
              </Form>
            </Spin>
          </div>
        </div>

      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() {
    //If list already loaded then skip this
    if (this.state.groupList.length === 0) {
      this.setState({ getLoader: true });
      HTTP('get', '/chartOfAccount/get/get_ac_group').then(res => {
        this.setState({ getLoader: false });
        if (!res) { return false; }
        //console.log(res.data);
        this.setState({ groupList: res.data });
      });
    }//End if condition
    this.props.onLoad(this.reset);
  }//End componentDidMount

}//End Class
export default MultipleGroup;