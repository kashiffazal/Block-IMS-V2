import React, { Component } from 'react';
import { Row, Col, Modal, Form, Button, message } from 'antd';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
// import { AntInput, AntDynamicFieldsSet } from '../../../externalComponents/antd-fields';
import { AntInput } from '../../../externalComponents/antd-fields';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP } from '../../../services';
import ItemMultiFields from '../../chart_of_accounts/form/itemMultiFields';
import '../../chart_of_accounts/styles.less';

class ModalAddPurchaseCOA extends Component {
   constructor(props) {
      super(props);
      this.state = {
         loader: false,
         data: {},
         isDataLoaded: false,
         showItemFields: false
      }//End state
   }//End constructor
   formRef = React.createRef();
   submit_handle = (values) => {
      // e.preventDefault();
      // this.formRef.current.validateFields((err, values) => {
      //    if (!err) {
      // values = AntDynamicFieldsSet(values, 'item_details');
      this.setState({ loader: true });
      HTTP('post', '/mutual/post/modalAddPurchaseCOA', values).then(res => {
         this.setState({ loader: false });
         if (!res) { return false; }
         this.props.addItemData({ id: res.id, ac_name: values.ac_name });
         this.props.onCancel()
         //console.log(res);
      });
      //    }//End if condition
      // });//End form properties
   }//End function

   showItemFieldsForContract = (e) => {
      let conData = this.props.stv.st.addCOA.contractPrefix;
      var showItemFields = false;
      for (var i = 0; i < conData.length; i++) {
         if (conData[i].trim() === e.substr(0, conData[i].length).trim()) { showItemFields = true; break; }//End if condition
      }//End for loop
      this.setState({ showItemFields });
   }//end function

   subGroupTagCount = (e) => {
      // console.log(e);
      if (e && e.length > 10) {
         e = e.splice(e.length - 1, 1);
         this.formRef.current.setFieldsValue({ sub_group_ref_id: e });
         message.info("Sub group can not be more then 10")
      }//End if condition
   }//End function

   render() {
      const st = this.state;
      // const fp = this.formRef.current;
      const showItemField = this.props.stv.st.addCOA.showItemFieldOnContPre;
      const showItemFiledOnChange = this.props.stv.st.addCOA.showItemFieldOnChange;
      const { visible, onCancel } = this.props;
      return (
         <div>
            <Modal
               title="Add New Contract"
               visible={visible}
               centered={true}
               maskClosable={false}
               className="hide-footer coa_module_modal"
               onCancel={onCancel}
            //destroyOnClose={true}
            >
               <ScreenLoader active={st.loader}>
                  <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submit_handle}>
                     <Row gutter={window.rowGutter}>
                        <Col lg={12} md={24}>
                           <AntInput label="Account Name" name="ac_name" placeholder="Please type account name"
                              onChange={(e) => (showItemField && showItemFiledOnChange) ? this.showItemFieldsForContract(e) : ''}
                              onBlur={(e) => (showItemField && !showItemFiledOnChange) ? this.showItemFieldsForContract(e) : ''}
                           />
                        </Col>
                        <Col lg={12} md={24}>
                           <AntInput label="Abbreviation" name="ac_abbr" placeholder="Please type account name" />
                        </Col>
                        <Col lg={24} md={24}>
                           {st.showItemFields && <ItemMultiFields itemData={{ ...st.data.item, initialRow: '1' }} />}
                        </Col>
                        <Col lg={24} md={24}>
                           <AntInput filter={true} mode="multiple" type="select" name="sub_group_ref_id" label="Sub Group (COA Hierarchy)" options={st.data.subGroup} noRequired={true} onChange={(e) => this.subGroupTagCount(e)} />
                        </Col>
                        <Col lg={24} md={24}>
                           <AntInput type="select" filter={true} label="Purchase Type" name="purchase_type_ref_id" options={st.data.purchaseCat} />
                        </Col>
                        <Col lg={24} md={24}>
                           <AntInput label="Description" name="description" noRequired={true} />
                        </Col>
                     </Row>
                     <Button htmlType="submit" loading={st.loaderModal} type="primary" className="w-full">Add Account</Button>
                  </Form>
               </ScreenLoader>
            </Modal>
         </div>
      );///End return
   }//End render
   componentDidUpdate(prevProps) {
      if ((prevProps.visible !== this.props.visible) && this.props.visible !== false && !this.state.isDataLoaded) {
         this.setState({ getLoader: true });
         HTTP('get', '/mutual/get/modalAddPurchaseCOA').then(res => {
            this.setState({ getLoader: false });
            if (!res) { return false; }
            this.setState({ data: res.data, isDataLoaded: true });
            // console.log(res.data);
         });
      }//End if condition
   }//End componentDidMount
}//End class

export default connect(StoreGet)(ModalAddPurchaseCOA);