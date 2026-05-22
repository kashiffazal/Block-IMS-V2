import React, { Component } from 'react';
import { Row, Col, Form, Button } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP, GetUserData, RemoveCurrentIdDataFromArr } from '../../../../services';
import ListService from '../../itemService';
import ScreenLoader from '../../../../externalComponents/screen-loader';

class BrokerForm extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    data: null,
    catList: [],
    allowSubGroup: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ loader: true });
        HTTP('post', '/listCreation/post/post_broker', values).then(res => {
          this.setState({ loader: false });
          if (!res) { return false; }
          this.formRef.current.resetFields();
          values.ac_category_ref_id_joint_names = values.ac_category_ref_id_joint ? ListService.getJointCategoryNameByIds(values.ac_category_ref_id_joint, this.state.catList) : '-';
          if (this.state.data) {
            //Update Item
            this.props.closeModal(false);
            this.props.resetRow(values);//Reset row in log and do not get whole list from server
          } else {
            //Add item
            values.id = res.id;
            this.props.addBrokerData(values);//Update log list without get from db
            this.props.closeModal && this.props.closeModal();
          }//End if condition
        });
    //   }//End if condition
    // });//End form properties
  }//End function

  render() {
    // const fp = this.formRef.current;
    const prr = this.props.responsive;
    const pr = this.props;
    const asg = this.state.allowSubGroup;
    return (
      <div>
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm}>
          <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
          <Row gutter={10}>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="ac_name" label="Broker Name"  placeholder="e.g. Kashif Fazal" />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="ac_abbr" label="Abbreviation"  placeholder="e.g. KF" />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="phone_number" label="Phone Number"  placeholder="e.g. 0315-2048416" noRequired={true} />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="email" label="Email Address"  placeholder="e.g. kashiffazal99@gmail.com" noRequired={true} />
            </Col>
            <Col lg={prr ? 12 : 8} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="address" label="Business Address"  placeholder="e.g. Jodia Bazar, Shop # 1, Karachi" noRequired={true} />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput filter={true} mode="tags" type="select" name="ac_category_ref_id_joint" label="Joint Categories"  options={this.state.catList} noRequired={true} />
            </Col>
            {asg &&
              <Col lg={prr ? 24 : 8} md={prr ? 24 : 8} sm={prr ? 24 : 12} xs={24}>
                <ScreenLoader active={pr.getSubGroupLoader} inline={true}>
                  <AntInput filter={true} mode="multiple" type="select" name="sub_group_ref_id" label="Sub Group (COA Hierarchy)"  options={pr.subGroupList} noRequired={true} />
                </ScreenLoader>
              </Col>
            }
            <Col lg={prr ? 24 : (asg ? 8 : 16)} md={prr ? 24 : (asg ? 8 : 16)} sm={prr ? 24 : (asg ? 12 : 24)} xs={24}>
              <AntInput name="description" label="Description"  placeholder="Type description (Optional)" noRequired="true" />
            </Col>
            <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={24} xs={24}>
              {prr && <hr />}
              <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.data ? 'Update' : 'Add'} Broker
              </Button>
            </Col>
          </Row>
        </Form>
      </div>
    );//End return
  }//End render

  componentDidMount() {
    var row = this.props.updateData;
    if (row) {
      delete row.key;
      delete row.ac_category_ref_id_joint_names;
      this.setState({ data: row }, () => { this.formRef.current.setFieldsValue(this.state.data); });
    }//End if condition
    let userData = GetUserData();
    this.setState({ catList: RemoveCurrentIdDataFromArr('3', userData.catList, 'value'), allowSubGroup: userData.st.dst.coa.showSubGroupFieldInListCreation }, () => {
      //allowSubGroup is true then fetch sub group list if it's not in props
      if (this.props.subGroupList.length === 0) { this.props.geSubGroupData(); }//End if condition
    });
  }//End componentDidMount

}//End class

export default BrokerForm;