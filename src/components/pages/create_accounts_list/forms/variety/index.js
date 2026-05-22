import React, { Component } from 'react';
import { Row, Col, Form, Button } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import ListService from '../../itemService';
import { HTTP } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';

class VarietyForm extends Component {

  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    item_list: [],
    disableItemFieldFixed: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  getItemData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_item_list/list_dropdown/true').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      this.setState({ item_list: res.data });
    });
  }//End function

  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ loader: true });
        HTTP('post', '/listCreation/post/post_variety', values).then(res => {
          this.setState({ loader: false });
          if (!res) { return false; }
          this.formRef.current.resetFields();

          //Getting item updated name by item id as value-----------//
          var item_list = this.state.item_list;
          var dataIndex = item_list.findIndex(x => x.value === values.item_ref_id);
          values.item = item_list[dataIndex].label;
          //---------------------------------------------------------//

          if (this.state.data) {
            //Update item
            this.props.closeModal(false);
            this.props.resetRow(values);//Reset row in log and do not get whole list from server
          } else {
            //Add item
            values.id = res.id;
            this.props.addVarietyData(values);//Update log list without get from db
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
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm}>
          <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
          <Row gutter={10}>
            <Col lg={prr ? 8 : 4} md={8} sm={24} xs={24}>
              <ScreenLoader active={st.loader} inline={true}>
                <AntInput filter={true} type="select" label="Item" name="item_ref_id"  options={st.item_list} disabled={st.disableItemFieldFixed} />
              </ScreenLoader>
            </Col>
            <Col lg={prr ? 8 : 4} md={8} sm={12} xs={24}>
              <AntInput name="variety_title" label="Variety Name"  placeholder="e.g. 60-62" />
            </Col>
            <Col lg={prr ? 8 : 4} md={8} sm={12} xs={24}>
              <AntInput name="variety_abbr" label="Abbreviation"  placeholder="e.g. 60/62" />
            </Col>
            <Col lg={prr ? 24 : 8} md={prr ? 24 : 16} sm={prr ? 24 : 16} xs={24}>
              <AntInput name="variety_desc" label="Description"  placeholder="Type description (Optional)" noRequired="true" />
            </Col>
            <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={prr ? 24 : 8} xs={24}>
              {prr && <hr />}
              <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.data ? 'Update' : 'Add'} Variety
              </Button>
            </Col>
          </Row>
        </Form>
      </div>
    );//End return
  }//End render

  componentDidMount() {
    this.getItemData();
    var row = this.props.updateData;
    if (row) {
      var updateData = {
        id: row.id,
        item_ref_id: row.item_ref_id,
        variety_title: row.variety_title,
        variety_abbr: row.variety_abbr,
        variety_desc: row.variety_desc
      }
      this.setState({ data: updateData }, () => { this.formRef.current.setFieldsValue(this.state.data); });
    }//End if condition

    //This props is set by PO or SO form as Modal
    if (this.props.itemValueFixed) {
      this.setState({ disableItemFieldFixed: true });
      this.formRef.current.setFieldsValue({ 'item_ref_id': this.props.itemValueFixed });
    }//End if condition

  }//End componentDidMount

  componentDidUpdate(prevProps) {
    if (prevProps.updatedItemList !== this.props.updatedItemList) {
      let newItem = this.props.updatedItemList;
      newItem = { value: newItem.id, label: newItem.item_abbr };
      this.setState({
        item_list: ListService.resetList(newItem, this.state.item_list)
      });
    }//end if condition
  }//End componentDidUpdate


}//End class

export default VarietyForm;