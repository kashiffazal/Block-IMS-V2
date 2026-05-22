import React, { Component } from 'react';
import { Row, Col, Form, Button, Spin } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP } from '../../../../services';

class ExpenseForm extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    exp_cat_list: [],
    disableExpCatFieldFixed: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  // getExpCatData = (callBack = false) => {
  //   this.setState({ loader: true });
  //   HTTP('get', '/listCreation/get/get_expenses_dropdown_list').then(res => {
  //     this.setState({ loader: false });
  //     if (!res) { return false; }
  //     console.log(res)
  //     this.setState({ exp_cat_list: res.data }, () => {
  //       callBack && callBack()
  //     });
  //   });
  // }//End function

  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ loader: true });

        HTTP('post', '/listCreation/post/post_expenses', values).then(res => {
          this.setState({ loader: false });
          if (!res) { return false; }
          this.formRef.current.resetFields();

          //Getting exp_cat updated name by exp_cat id as value-----------//
          var exp_cat_list = this.state.exp_cat_list;
          var dataIndex = exp_cat_list.findIndex(x => x.id === values.exp_cat_dropdown_ref_id);
          values.name = exp_cat_list[dataIndex].name;
          //---------------------------------------------------------//

          if (this.state.data) {
            //Update exp_cat
            this.props.closeModal(false);
            this.props.resetRow(values);//Reset row in log and do not get whole list from server
          } else {
            //Add exp_cat
            values.id = res.id;
            this.props.addExpenseData(values);//Update log list without get from db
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
    return (
      <div>
        <Form layout="vertical" className="form-style-1 form-box" ref={this.formRef} onFinish={this.submitForm}>
          <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
          <Row gutter={10}>
            <Col lg={prr ? 8 : 5} md={8} sm={24} xs={24}>
              <Spin tip="loading" size="small" spinning={st.loader}>
                <AntInput filter={true} type="select" label="Exp Category" name="exp_cat_dropdown_ref_id"  options={st.exp_cat_list} setValueLabel={['id', 'name']} disabled={st.disableExpCatFieldFixed} />
              </Spin>
            </Col>
            <Col lg={prr ? 8 : 5} md={8} sm={12} xs={24}>
              <AntInput name="ac_name" label="Exp Name"  placeholder="e.g. Quli" />
            </Col>
            <Col lg={prr ? 8 : 5} md={8} sm={12} xs={24}>
              <AntInput name="ac_abbr" label="Abbr"  placeholder="e.g. quli" />
            </Col>
            <Col lg={prr ? 24 : 5} md={prr ? 24 : 16} sm={prr ? 24 : 16} xs={24}>
              <AntInput name="description" label="Description"  placeholder="Type description (Optional)" noRequired="true" />
            </Col>
            <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={prr ? 24 : 8} xs={24}>
              {prr && <hr />}
              <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.data ? 'Update' : 'Add'} Exp
                  </Button>
            </Col>
          </Row>
        </Form>
        <br />
      </div>
    );//End return
  }//End render

  componentDidMount() {
    //this.getExpCatData(() => {
    this.setState({ exp_cat_list: this.props.updatedEpCatList }, () => {
      //console.log(this.state.exp_cat_list);
      var row = this.props.updateData;
      if (row) {
        //console.log(row)
        var updateData = {
          id: row.id,
          exp_cat_dropdown_ref_id: row.exp_cat_dropdown_ref_id,
          ac_name: row.ac_name,
          ac_abbr: row.ac_abbr,
          description: row.description
        }
        this.setState({ data: updateData }, () => { this.formRef.current.setFieldsValue(this.state.data); });
      }//End if condition
    });
    //});
  }//End componentDidMount

  componentDidUpdate(prevProps) {
    if (prevProps.updatedEpCatList !== this.props.updatedEpCatList) {
      this.setState({ exp_cat_list: this.props.updatedEpCatList });
    }//end if condition
  }//End componentDidUpdate




}//End class

export default ExpenseForm;