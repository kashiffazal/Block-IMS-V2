import React, { Component } from 'react';
import PageTitle from '../../../mutual/pageTitle';
import { Row, Col, Form, Button } from 'antd';
import { HTTP, setFormStateValues, isJSON, LoadArrLocalStorage } from '../../../../services';
import { AntInput } from '../../../../externalComponents/antd-fields';
import MultipleDeliveryBy from '../../form/partial/4_1_delivery_multiple';
import ScreenLoader from '../../../../externalComponents/screen-loader';

import '../../styles.less';

class PurchaseOrderReceiveMethods extends Component {
   constructor(props) {
      super(props);
      this.state = {
         getLoader: false,
         postLoader: false,
         data: {},
         formValues: {}
      }//End state
   }//End constructor
   formRef = React.createRef();
   submitForm = (values) => {
      // e.preventDefault();
      // this.formRef.current.validateFields((err, values) => {
      //    if (err) { return false }//End if condition
      values = this.state.formValues;
      this.setState({ postLoader: true });
      if (values.delivery_details && !isJSON(values.delivery_details)) { values.delivery_details = JSON.stringify(values.delivery_details) }
      HTTP('post', '/purchaseOrder/post/receiveMethod/', values).then(res => {
         this.setState({ postLoader: false });
         if (!res) return false;
         this.props.history.push(`/${window.urlpk}/purchaseOrderLog`);
      });
      // });
   }//End function

   onChangeField = (fieldName, fieldValue) => {
      this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
         //console.log(this.state.formValues);
      })
   }//End function

   render() {
      const st = this.state;
      const fp = this.formRef.current;
      return (
         <div className="po-form-container">
            <PageTitle
               titleIcon="las la-exchange-alt"
               titleSpan="PO Receive"
               titleHeading="Method"
               titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
               breadcrumb={[
                  { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
                  { iconLas: 'las la-th-list', label: 'Log', link: 'purchaseOrderLog' },
                  { iconLas: 'las la-exchange-alt', label: 'PO Receive Method' }
               ]}
               breadcrumbWithRender={
                  <div className="formNumber">
                     <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/purchaseOrderForm')}><i className="fs-18 las las la-file-medical pos-relative top-1" /> &nbsp;Add New PO</Button>
                  </div>
               }
            />
            <div>
               <Row gutter={window.rowGutter}>
                  <Col lg={19} md={24} sm={24} xs={24}>
                     <div className="container">
                        <ScreenLoader active={st.getLoader}>
                           <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
                              <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
                              <Row gutter={window.rowGutter}>
                                 <Col lg={6} md={12}>
                                    <AntInput label="PO Number" name="po_number" value={st.formValues.po_number} disabled={true} />
                                 </Col>
                                 <Col lg={12} md={24}></Col>
                                 <Col lg={6} md={12}>
                                    <AntInput label="Date" type="datepicker" disabledNextDate name="po_date" placeholder="Please select date" value={st.formValues.po_date} disabled={true} />
                                 </Col>
                              </Row>
                              <hr className="hr-1 m-b-20" />
                              <MultipleDeliveryBy data={st.data} fp={fp} onChange={(e) => this.onChangeField('delivery_details', e)} formValues={st.formValues} />
                              <hr className="hr-1" /><br />
                              <div className="flex-r-m">
                                 <Button size="large" type="primary" htmlType="submit" loading={st.postLoader}>Update</Button>
                              </div>
                           </Form>
                        </ScreenLoader>
                     </div>
                  </Col>
                  <Col lg={5} md={24} sm={24} xs={24}>
                     <ScreenLoader active={st.getLoader}>
                        {st.getLoader ? <div className="h-210"></div> :
                           <div className="container side_details">
                              <p className="heding">Total Quantity:</p>
                              <p className="value">{st.formValues.quantity}</p>
                              <p className="heding">Seller:</p>
                              <p className="value">{st.formValues.seller_name}</p>
                              <p className="heding">Buyer:</p>
                              <p className="value">{st.formValues.buyer_name}</p>
                           </div>
                        }
                     </ScreenLoader>
                  </Col>
               </Row>

            </div>
         </div>
      )//End Return statement
   }//end End Render
   componentDidMount() {
      this.setState({ getLoader: true });
      let id = this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '';
      HTTP('get', '/purchaseOrder/get/getReceiveMethod/' + id).then(res => {
         this.setState({ getLoader: false });
         if (!res) return false;
         let fv = res.formValues;
         fv.delivery_details && (fv.delivery_details = JSON.parse(fv.delivery_details));
         this.setState({ data: res.data, formValues: fv });
         //console.log(res);
      });
   }//End componentDidMount
}//End class

export default PurchaseOrderReceiveMethods;