import React, { Component } from 'react';
import { Modal, Form, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import { HTTP } from '../../../services';

class ModalAddLotNumber extends Component {
  constructor(props) {
    super(props);
  this.state = {
    getLoader: false,
    postLoader: false,
    godownList: {},
    disabledOnSelected: false
  }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
        this.setState({ postLoader: true });
        HTTP('post', '/lotNumber/post/index', values).then(res => {
          this.setState({ postLoader: false });
          if (!res) { return false; }
          this.props.addDatainLotList && this.props.addDatainLotList({id : res.id, lot_number : values.lot_number});
          this.props.onCancel()
          //console.log(res);
        });
    //   }//End if condition
    // });//End form properties
  }//End function

  setSelectedGodown = () => {
    if (this.props.selectedGodown) {
      this.setState({ disabledOnSelected: true });
      setTimeout(() => { this.formRef.current.setFieldsValue({ godown_ref_id: this.props.selectedGodown }); }, 100)
    }//End if condition
  }//End function


  render() {
    const visible = this.props.visible;
    const onCancel = this.props.onCancel;
    const godownList = this.props.godownList ? this.props.godownList : this.state.godownList;
    // const fp = this.formRef.current;
    const st = this.state;
    return (
      <div>
        <Modal
          width={300}
          title="Add New Lot Number"
          visible={visible}
          centered={true}
          maskClosable={false}
          className="hide-footer"
          onCancel={onCancel}
          destroyOnClose={true}
        >
          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
            <AntInput name="id" containerClassName="dis-none-imp"  noRequired={true} />
            <AntInput type="select" label="Godown" name="godown_ref_id"  options={godownList} setValueLabel={['id', 'godown_name']} loading={st.getLoader} disabled={st.disabledOnSelected} />
            <AntInput label="New Lot Number" name="lot_number"  />
            <div className="text-right">
              <hr className="hr-1" /><br />
              <Button size="large" className="w-full" type="primary" htmlType="submit" loading={st.postLoader}>Submit</Button>
            </div>
          </Form>
        </Modal>
      </div>
    );//End return
  }//End render
  componentDidMount() {
    //If there is nor godown list then fetch from database
    if (!this.props.godownList) {
      this.setState({ getLoader: true });
      HTTP('get', '/lotNumber/get/getGodownList').then(res => {
        this.setState({ getLoader: false });
        if (!res) { return false; }
        this.setState({ godownList: res.data })
        //console.log(res);
      });
    }//End if condition
  }//End componentDidMount

  componentDidUpdate(prevProps) {
    if (prevProps.visible !== this.props.visible) { if (this.props.visible) { this.setSelectedGodown(); } }//End if condition
  }//End componentDidMount

}//End class

export default ModalAddLotNumber;