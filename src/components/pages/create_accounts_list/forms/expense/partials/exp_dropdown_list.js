import React, { Component } from 'react';
import { Row, Col, Form, Button, Spin } from 'antd';
import { EditTwoTone, CloseCircleOutlined } from '@ant-design/icons';
import { AntInput } from '../../../../../externalComponents/antd-fields';
import { HTTP } from '../../../../../services';
import ListService from '../../../itemService';
import DataTable from '../../../../../externalComponents/andt-data-table-component';


class ExpenseDropdownListForm extends Component {
   constructor(props) {
      super(props);
   this.state = {
      loader: false,
      listLoader: false,
      listData: [],
      updateModeToggle: false
   }//End state
  }//End constructor
   formRef = React.createRef();
   submitForm = (values) => {
      // e.preventDefault();
      // this.formRef.current.validateFields((err, values) => {
      //    if (!err) {
      this.setState({ loader: true });
      HTTP('post', '/listCreation/post/post_expense_dropdown_list', values).then(res => {
         this.setState({ loader: false });
         if (!res) { return false; }
         this.formRef.current.resetFields();
         if (values.id) {
            //Update List
            this.setState({ listData: ListService.resetRow(values, this.state.listData), updateModeToggle: false }, () => { this.props.addExpenseCatData(this.state.listData, values); });
         } else {
            //Add exp cat into list
            values.id = res.id;
            this.setState({ listData: ListService.resetList(values, this.state.listData) }, () => { this.props.addExpenseCatData(this.state.listData, false); });
         }//End if condition

      });
      //    }//End if condition
      // });//End form properties
   }//End function


   getList = () => {
      this.setState({ listLoader: true });
      HTTP('get', '/listCreation/get/get_expenses_dropdown_list').then(res => {
         this.setState({ listLoader: false });
         if (!res) { return false; }
         this.formRef.current.resetFields();
         this.setState({ listData: res.data }, () => {
            this.props.addExpenseCatData(res.data, false);
         });
      });
   }//End function

   updateMode = (data) => {
      this.setState({ updateModeToggle: true }, () => {
         this.formRef.current.setFieldsValue({ 'id': data.id, 'name': data.name });
      });
   }//End function

   render() {
      const columns = [
         {
            title: 'Sr',
            dataIndex: 'key',
            width: '15%',
            sorter: (a, b) => a.key - b.key,
         }, {
            title: 'Expense Category',
            dataIndex: 'name',
            width: '70%',
            sorter: (a, b) => a.name.length - b.name.length,
         }, {
            title: 'Edit',
            dataIndex: 'status',
            align: 'center',
            width: '15%',
            render: (record, row) =>
               <div>
                  <button className="btnToLink" onClick={() => this.updateMode(row)}>
                     {/* <Icon type="edit" theme="twoTone" className="fs-18" /> */}
                     <EditTwoTone className="fs-18" />
                  </button>
               </div>
         }];
      const ut = this.state.updateModeToggle;
      return (
         <div>
            <Form layout="vertical" className="form-style-1 form-box" ref={this.formRef} onFinish={this.submitForm}>
               <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
               <Row gutter={10}>
                  <Col lg={ut ? 11 : 16} md={ut ? 11 : 16} sm={ut ? 11 : 16} xs={24}>
                     <AntInput name="name" label="Expense Category"  placeholder="e.g. Godown Expenses" />
                  </Col>
                  <Col lg={ut ? 10 : 8} md={ut ? 10 : 8} sm={ut ? 10 : 8} xs={ut ? 12 : 24}>
                     <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                        {this.state.updateModeToggle ? 'Update' : 'Add'} Exp Category
                     </Button>
                  </Col>
                  {ut &&
                     <Col lg={3} md={3} sm={3} xs={12}>
                        <Button className="btn_label_space btn_side_by_side w-full" htmlType="button" type="primary" onClick={() => this.setState({ updateModeToggle: false }, () => { this.formRef.current.resetFields() })}>
                           {/* <Icon type="close-circle" className="fs-18 pos-relative top-1" /> */}
                           <CloseCircleOutlined className="fs-18 pos-relative top-1" />
                        </Button>
                     </Col>
                  }
               </Row>
            </Form>
            <br />
            <Spin tip="Loading..." spinning={this.state.listLoader}>
               <DataTable
                  columns={columns}
                  styleType={2}
                  dataSource={this.state.listData}
                  showSizeChanger={true}
                  smallTable={true}
                  filter="true"
                  pagination={{ itemDetails: true }}
               />
            </Spin>
         </div>
      );//End return
   }//End render
   componentDidMount() { this.getList(); }//End componentDidMount
}//End class

export default ExpenseDropdownListForm;