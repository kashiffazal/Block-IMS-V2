import React, { Component } from 'react';
import { Row, Col, Form, Button, Spin } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP } from '../../../../services';

class LotForm extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    godown_list: [],
    disableGodownFieldFixed: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  getGodownData = (callBack = false) => {
    if (!this.props.godownList) {
      this.setState({ loader: true });
      HTTP('get', '/listCreation/get/get_godown_list').then(res => {
        this.setState({ loader: false });
        if (!res) { return false; }
        //console.log(res)
        this.setState({ godown_list: res.data }, () => {
          callBack && callBack()
        });
      });
    } else {
      //alert('pass');
      this.setState({ godown_list: this.props.godownList })
      callBack && callBack();
    }//End if condition
  }//End function

  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ loader: true });

        HTTP('post', '/listCreation/post/post_lot', values).then(res => {
          this.setState({ loader: false });
          if (!res) { return false; }
          this.formRef.current.resetFields();

          //Getting godown updated name by godown id as value-----------//
          var godown_list = this.state.godown_list;
          var dataIndex = godown_list.findIndex(x => x.id === values.godown_ref_id);
          values.godown_name = godown_list[dataIndex].godown_name;
          //---------------------------------------------------------//

          if (this.state.data) {
            //Update godown
            this.props.closeModal(false);
            this.props.resetRow(values);//Reset row in log and do not get whole list from server
          } else {
            //Add godown
            values.id = res.id;
            this.props.addLotData(values);//Update log list without get from db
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
              <Spin tip="loading" size="small" spinning={st.loader}>
                <AntInput filter={true} type="select" label="Godown" name="godown_ref_id"  options={st.godown_list} setValueLabel={['id', 'godown_name']} disabled={st.disableGodownFieldFixed} />
              </Spin>
            </Col>
            <Col lg={prr ? 8 : 4} md={8} sm={12} xs={24}>
              <AntInput name="lot_number" label="Lot Name"  placeholder="e.g. Lot # 001" />
            </Col>
            <Col lg={prr ? 8 : 4} md={8} sm={12} xs={24}>
              <AntInput name="lot_abbr" label="Abbreviation"  placeholder="e.g. Lot-001" />
            </Col>
            <Col lg={prr ? 24 : 8} md={prr ? 24 : 16} sm={prr ? 24 : 16} xs={24}>
              <AntInput name="lot_desc" label="Description"  placeholder="Type description (Optional)" noRequired="true" />
            </Col>
            <Col lg={prr ? 24 : 4} md={prr ? 24 : 8} sm={prr ? 24 : 8} xs={24}>
              {prr && <hr />}
              <Button className="btn_label_space btn_side_by_side w-full" htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.data ? 'Update' : 'Add'} Lot
              </Button>
            </Col>
          </Row>
        </Form>
      </div>
    );//End return
  }//End render

  componentDidMount() {
    //alert('mount');
    this.getGodownData(() => {
      var row = this.props.updateData;
      if (row) {
        //console.log(row)
        var updateData = {
          id: row.id,
          godown_ref_id: row.godown_ref_id,
          lot_number: row.lot_number,
          lot_abbr: row.lot_abbr,
          lot_desc: row.lot_desc
        }
        this.setState({ data: updateData }, () => { this.formRef.current.setFieldsValue(this.state.data); });
      }//End if condition
    });
  }//End componentDidMount

  componentDidUpdate(prevProps) {
    if (prevProps.godownList !== this.props.godownList) {
      this.setState({ godown_list: this.props.godownList });
    }//end if condition
  }//End componentDidUpdate


}//End class

export default LotForm;