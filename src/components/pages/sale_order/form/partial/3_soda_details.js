import React, { Component } from 'react';
import { Row, Col, Button, Alert } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { SetDatePicker } from '../../../../services';

class SodaDetails extends Component {
   constructor(props) {
      super(props);
      this.state = {
         editTermDate: true,
         term: null
      }//End state
   }//End constructor

   onTermChange = (e) => {
      this.setState({ term: e, editTermDate: true }, () => {
         let fv = this.props.formValues;
         this.props.onChangeField('term_ref_id', e);
         setTimeout(() => {
            if (this.state.term === '5') {
               //Add Date and delete days from parent state (formvalue) to avoid error [You cannot setfield before rendering...]
               this.props.onChangeField('term_date', SetDatePicker(fv.so_date));
               this.props.formProps.setFieldsValue({ term_date: SetDatePicker(fv.so_date) });
               setTimeout(() => { this.props.onChangeField('term_days', 'delete'); }, 1000);
            }//End if condition
            if (this.state.term === '6') {
               //Add Date and delete days from parent state (formvalue) to avoid error [You cannot setfield before rendering...]
               this.props.onChangeField('term_days', 3);
               setTimeout(() => {
                  let d = SetDatePicker(fv.so_date, 'DD-MM-YYYY', 3);
                  this.props.formProps.setFieldsValue({ term_date: d });
                  this.props.onChangeField('term_date', d)
               }, 100)
            }//End if condition
            if (this.state.term === '7') {
               //Add Date and delete days from parent state (formvalue) to avoid error [You cannot setfield before rendering...]
               this.props.onChangeField('term_days', 3);
               setTimeout(() => { this.props.onChangeField('term_date', 'delete'); }, 1000);
            }//End if condition
            if (this.state.term === '8') {
               //Add Date and delete days from parent state (formvalue) to avoid error [You cannot setfield before rendering...]
               this.props.onChangeField('term_date', SetDatePicker(fv.so_date));
               this.props.formProps.setFieldsValue({ term_date: SetDatePicker(fv.so_date) });
               setTimeout(() => { this.props.onChangeField('term_days', 'delete'); }, 1000);
            }//End if condition
         }, 100)

      })
   }//End function

   changeTermDateByDays = (e) => {
      if (!e) { return false }
      e = e.replace(/[^\d.-]/g, '');
      this.props.onChangeField('term_days', e);
      let fv = this.props.formValues;
      let date = SetDatePicker(fv.so_date, 'DD-MM-YYYY', parseInt(e))
      this.props.formProps.setFieldsValue({ term_date: date });
      this.props.onChangeField('term_date', date);
   }//End function

   setFormOnLoad = () => {
      let fv = this.props.formValues;
      if (fv.selling_price) {
         this.setState({ term: fv.term_ref_id }, () => {
            //console.log(fv);
            this.props.formProps.setFieldsValue({ term_ref_id: fv.term_ref_id });
            let fieldObj = {
               selling_price: fv.selling_price,
               bags: fv.bags,
               ///term_date: SetDatePicker(fv.term_date),
               packing_ref_id: fv.packing_ref_id,
               remarks: fv.remarks
            };//End obj
            if (fv.term_days) { fieldObj = { ...fieldObj, term_days: fv.term_days } }
            if (fv.term_date) { fieldObj = { ...fieldObj, term_date: SetDatePicker(fv.term_date) } }
            if (!this.props.offMiltiOnAccount) { fieldObj = { ...fieldObj, on_account_ref_id: fv.on_account_ref_id } }
            this.props.formProps.setFieldsValue(fieldObj);//End set Fields
         })//Ens set State
      }//End if condition
   }//End function

   render() {
      const data = this.props.data;
      // const fp = this.props.formProps;
      const ocf = this.props.onChangeField;
      const fv = this.props.formValues;
      const st = this.state;
      const fsh = this.props.sectionHeading;//Form section heading
      const qtyBtnDis = this.props.data.partialSaled && (this.props.data.sor_rec_qty > this.props.formValues.quantity);
      return (
         <React.Fragment>
            <div className={fsh ? "form-section-container" : ""}>
               {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
               <Row gutter={window.rowGutter} type="flex">
                  <Col lg={6} md={12} sm={24} xs={24}>
                     <AntInput type="number" step={0} className="hide-arrow" label="Selling Price" name="selling_price" onChange={(e) => ocf('selling_price', e)} disabled={data.partialReceived} />
                  </Col>
                  <Col lg={6} md={12} sm={24} xs={24}>
                     <AntInput type="number" step={0} className="hide-arrow" label="Bags" name="bags" onChange={(e) => ocf('bags', e)} noRequired={true} />
                  </Col>
                  <Col lg={6} md={12} sm={24} xs={24}>
                     <AntInput type="select" label="Terms" name="term_ref_id" options={data.term} onChange={(e) => this.onTermChange(e)} />
                  </Col>
                  {st.term === '5' &&
                     <Col lg={6} md={12} sm={24} xs={24}>
                        <button className="field-side-label-btn" type="button" onClick={() => this.setState({ editTermDate: !st.editTermDate })}><i className="las la-edit add_new_icon"></i> Edit Date</button>
                        <AntInput label="Term Date" type="datepicker" name="term_date" placeholder="Please select date" onChange={(e) => ocf('term_date', e)} value={fv.so_date && SetDatePicker(fv.so_date)} disabled={st.editTermDate} />
                     </Col>
                  }
                  {st.term === '6' &&
                     <React.Fragment>
                        <Col lg={6} md={12} sm={24} xs={24}>
                           <AntInput label="Term Days" name="term_days" onChange={(e) => this.changeTermDateByDays(e)} value={'3'} />
                        </Col>
                        <Col lg={6} md={12} sm={24} xs={24}>
                           {/* <button className="field-side-label-btn" type="button" onClick={() => this.setState({ editTermDate: !st.editTermDate })}><i className="las la-edit add_new_icon"></i> Edit Date</button> */}
                           <AntInput label="Term Date" type="datepicker" name="term_date" placeholder="Please select date" onChange={(e) => ocf('term_date', e)} value={fv.so_date} disabled={st.editTermDate} />
                        </Col>
                     </React.Fragment>
                  }
                  {st.term === '7' &&
                     <Col lg={6} md={12} sm={24} xs={24}>
                        <AntInput label="Term Days" name="term_days" onChange={(e) => ocf('term_days', e)} value={'3'} />
                     </Col>
                  }
                  {st.term === '8' &&
                     <Col lg={6} md={12} sm={24} xs={24}>
                        <AntInput label="Term Date" type="datepicker" name="term_date" placeholder="Please select date" onChange={(e) => ocf('term_date', e)} value={fv.so_date && SetDatePicker(fv.so_date)} />
                     </Col>
                  }
                  <Col lg={6} md={12} sm={24} xs={24}>
                     <AntInput type="select" label="Packing" name="packing_ref_id" options={data.packing} setValueLabel={['id', 'packing_title']} onChange={(e) => ocf('packing_ref_id', e)} />
                  </Col>

                  <Col
                     lg={(st.term === '5' || st.term === '7' || st.term === '8') ? 18 : (st.term === '6' ? 12 : 24)}
                     md={((st.term === '5' || st.term === '7' || st.term === '8') ? 12 : 24)}
                     sm={24} xs={24}
                  >
                     <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={true} />
                  </Col>
               </Row>
            </div>

            {this.props.separateDelivery ?
               <React.Fragment>
                  <span><hr className="hr-1" /><br /></span>
                  <div className="flex-sb">
                     <Button size="large" type="primary" onClick={() => this.props.back()}><i className="las la-angle-double-left m-r-5 pos-relative top-1" /> Back</Button>
                     <span className="flex-m">
                        {qtyBtnDis && <Alert message="Quantity can not be less then received quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
                        <Button size="large" type="primary" htmlType="submit" loading={this.props.postLoader} onClick={() => this.props.submit()}>
                           {this.props.formValues.id ? 'Update' : 'Submit'}
                        </Button>
                     </span>
                  </div>
               </React.Fragment>
               :
               <React.Fragment>
                  <hr className="hr-1" /><br />
                  <div className="flex-sb">
                     <Button size="large" type="primary" onClick={() => this.props.back()}><i className="las la-angle-double-left m-r-5 pos-relative top-1" /> Back</Button>
                     <Button size="large" type="primary" htmlType="submit" onClick={() => this.props.next()}>Next <i className="las la-angle-double-right m-l-5 pos-relative top-1" /></Button>
                  </div>
               </React.Fragment>
            }

         </React.Fragment>
      );//End return
   }//End render

   componentDidMount() { this.setFormOnLoad(); }//End componentDidMount
   componentDidUpdate(prevProps) {
      if ((prevProps.data !== this.props.data)) { this.setFormOnLoad(); }//End if condition
   }//End componentDidMount

}//End class

export default SodaDetails;