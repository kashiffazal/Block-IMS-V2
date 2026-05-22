import React, { Component } from 'react';
import { Row, Col, Form, Button, Spin } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP, GetUserData } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';

class EmployeeForm extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    company_list: [],
    disableCompanyFieldFixed: false,
    allowSubGroup: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  getCompanyData = (callBack = false) => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_company_list').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      this.setState({ company_list: res.data }, () => {
        callBack && callBack()
      });
    });
  }//End function

  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ loader: true });

        //If there is a one company then set it default
        if (this.state.company_list.length === 1) { values.company_ref_id = this.state.company_list[0].value; }

        HTTP('post', '/listCreation/post/post_employee', values).then(res => {
          this.setState({ loader: false });
          if (!res) { return false; }
          this.formRef.current.resetFields();

          //Getting company updated name by company id as value-----------//
          var company_list = this.state.company_list;
          var dataIndex = company_list.findIndex(x => x.value === values.company_ref_id);
          values.company_name = company_list[dataIndex].label;
          //---------------------------------------------------------//

          if (this.state.data) {
            //Update company
            this.props.closeModal(false);
            this.props.resetRow(values);//Reset row in log and do not get whole list from server
          } else {
            //Add company
            values.id = res.id;
            this.props.addEmployeeData(values);//Update log list without get from db
            this.props.closeModal && this.props.closeModal();
          }//End if condition
        });
    //   }//End if condition
    // });//End form properties
  }//End function

  render() {
    // const fp = this.formRef.current;
    const prr = this.props.responsive;
    const st = this.state;
    const sc = (st.company_list.length > 1);//Single Company
    const pr = this.props;
    const asg = this.state.allowSubGroup;
    return (
      <div>
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm}>
          <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
          <Row gutter={10}>
            {sc &&
              <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={24} xs={24}>
                <Spin tip="loading" size="small" spinning={st.loader}>
                  <AntInput filter={true} type="select" label="Company" name="company_ref_id"  options={st.company_list} disabled={st.disableCompanyFieldFixed} />
                </Spin>
              </Col>
            }
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="ac_name" label="Employee Name"  placeholder="e.g. Kashif Fazal" />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="ac_abbr" label="Abbreviation"  placeholder="e.g. KF" />
            </Col>
            <Col lg={prr ? 12 : 4} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="phone_number" label="Phone Number"  placeholder="e.g. 0315-2048416" noRequired={true} />
            </Col>
            <Col lg={prr ? 12 : (sc && !asg ? 8 : 4)} md={prr ? 12 : 8} sm={12} xs={24}>
              <AntInput name="email" label="Email Address"  placeholder="e.g. kashiffazal99@gmail.com" noRequired={true} />
            </Col>
            <Col lg={prr ? 24 : (sc ? (sc && !asg ? 12 : 4) : 8)} md={prr ? 24 : (asg ? 8 : (sc && !asg ? 8 : 16))} sm={prr ? 24 : (asg ? 12 : 24)} xs={24}>
              <AntInput name="address" label="Street Address"  placeholder="e.g. Ali Arcade , Flat # 403, Karachi" noRequired={true} />
            </Col>
            {asg &&
              <Col lg={prr ? 12 : 8} md={prr ? 12 : 8} sm={12} xs={24}>
                <ScreenLoader active={pr.getSubGroupLoader} inline={true}>
                  <AntInput filter={true} mode="multiple" type="select" name="sub_group_ref_id" label="Sub Group (COA Hierarchy)"  options={pr.subGroupList} noRequired={true} />
                </ScreenLoader>
              </Col>
            }
            <Col lg={prr ? (asg ? 12 : 24) : (asg ? 12 : (sc && !asg ? 8 : 20))} md={prr ? (asg ? 12 : 24) : (sc ? (sc && !asg ? 16 : 8) : 16)} sm={prr ? (asg ? 12 : 24) : 16} xs={24}>
              <AntInput name="description" label="Description"  placeholder="Type description (Optional)" noRequired="true" />
            </Col>
            <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={prr ? 24 : 8} xs={24}>
              {prr && <hr />}
              <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.data ? 'Update' : 'Add'} Employee
              </Button>
            </Col>
          </Row>
        </Form>
      </div>
    );//End return
  }//End render

  componentDidMount() {
    this.getCompanyData(() => {
      var row = this.props.updateData;
      if (row) {
        //console.log(row)
        var updateData = {
          id: row.id,
          company_ref_id: row.company_ref_id ? row.company_ref_id : '',
          ac_name: row.ac_name,
          ac_abbr: row.ac_abbr,
          phone_number: row.phone_number,
          email: row.email,
          address: row.address,
          sub_group_ref_id: row.sub_group_ref_id,
          description: row.description
        }
        this.setState({ data: updateData }, () => { this.formRef.current.setFieldsValue(this.state.data); });
      }//End if condition
    });
    this.setState({ allowSubGroup: GetUserData().st.dst.coa.showSubGroupFieldInListCreation }, () => {
      //allowSubGroup is true then fetch sub group list if it's not in props
      if (this.props.subGroupList.length === 0) { this.props.geSubGroupData(); }//End if condition
    });
  }//End componentDidMount

  // componentDidUpdate(prevProps) {
  //   if (prevProps.updatedCompanyList !== this.props.updatedCompanyList) {
  //     let newCompany = this.props.updatedCompanyList;
  //     newCompany = { value: newCompany.id, label: newCompany.company_abbr };
  //     this.setState({
  //       company_list: ListService.resetList(newCompany, this.state.company_list)
  //     });
  //   }//end if condition
  // }//End componentDidUpdate


}//End class

export default EmployeeForm;