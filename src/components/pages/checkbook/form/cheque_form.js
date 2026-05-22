import React, { Component } from 'react';
import { withRouter } from "react-router";
import { Form, Row, Col, Button, message } from 'antd';
import { HTTP, setFormStateValues, GetCurrentDate, LoadArrLocalStorage, GetObjectFromArr, isJSON, SetDatePicker } from '../../../services';
import { AntInput } from '../../../externalComponents/antd-fields';
import ScreenLoader from '../../../externalComponents/screen-loader';
import FormRefNumber from '../../mutual/formRefNo';
import MultipleReceivedAgainst from './multiple_received_against';
import MultiplePayAgainst from './multiple_pay_against';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import '../styles.less';

class ChequeBookForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      resetFormRefField: false,
      formValues: {},
      payAgainsAmountList: [],
      // showNarration: false,
      data: {},
      getSOIMListLoader: false,
      getPOIMListLoader: false,
      rf: null,//Receive From
      pt: null, //Paid To
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {

    values = { ...this.state.formValues };
    var rec_against_data = values.received_against_data;//For support variable to make narration
    var pay_against_data = values.pay_against_data;//For support variable to make narration
    if (values.received_against_data && !isJSON(values.received_against_data)) { values.received_against_data = JSON.stringify(values.received_against_data) }
    if (values.pay_against_data && !isJSON(values.pay_against_data)) { values.pay_against_data = JSON.stringify(values.pay_against_data) }
    //console.log(values);

    //Check if amount of payment and receipt is available on SO and PO
    //It must be equal
    if (rec_against_data && pay_against_data) {
      // console.log(rec_against_data);
      // console.log(pay_against_data);
      let recAmount = 0;
      let payAmount = 0;
      Object.keys(rec_against_data.amount).map(i => {
        recAmount = parseInt(recAmount) + parseInt(rec_against_data.amount[i]);
        var k = Object.values(rec_against_data.amount)[pay_against_data.payAmountList[i]];
        payAmount = parseInt(payAmount) + parseInt(k ? k : 0);
      })
      if (recAmount !== payAmount) {
        message.error('Received and Paid Cheque Amount are not Equal');
        return false;
      }//End if condition
      // console.log(recAmount, payAmount); return false;
    }//End if condition

    let support = {};
    support.received_from = GetObjectFromArr(values.cheque_from_ref_id, 'id', this.state.data.cheque_from).ac_name;
    support.received_in = GetObjectFromArr(values.cheque_to_ref_id, 'id', this.state.data.cheque_to).ac_name;

    //SO / IM Number and Amount variables for Narrations
    if (rec_against_data) {
      let so_im_list = this.state.formValues.received_against === '38' ? this.state.data.so_number_list : this.state.data.im_s_number_list;
      support.ref_number_so_im = [];
      support.ref_number_so_im_with_amount = [];
      support.so_item = [];
      Object.keys(rec_against_data.so_im_number).map(i => {
        var getObjData = GetObjectFromArr(rec_against_data.so_im_number[i], 'value', so_im_list);
        support.ref_number_so_im.push(getObjData.label);
        support.ref_number_so_im_with_amount.push(getObjData.label + ' ' + rec_against_data.amount[i]);
        support.so_item.push(getObjData.item_name);
        return true
      })
      support.ref_number_so_im = support.ref_number_so_im.join(',');
      support.ref_number_so_im_with_amount = support.ref_number_so_im_with_amount.join(',');
      support.so_item = support.so_item.join(',');
    }//End if condition

    //PO / IM Number and Amount variables for Narrations
    if (pay_against_data) {
      // console.log(pay_against_data);
      // console.log(this.state.payAgainsAmountList);
      let po_im_list = this.state.formValues.pay_against === '11' ? this.state.data.po_number_list : this.state.data.im_s_number_list;
      support.ref_number_po_im = [];
      support.ref_number_po_im_with_amount = [];
      support.po_item = [];
      Object.keys(pay_against_data.po_im_number).map((i, key) => {
        var getObjData = GetObjectFromArr(pay_against_data.po_im_number[i], 'value', po_im_list);
        support.ref_number_po_im.push(getObjData.label);
        support.ref_number_po_im_with_amount.push(getObjData.label + ' ' + (this.state.payAgainsAmountList[key] && this.state.payAgainsAmountList[key].label));
        support.po_item.push(getObjData.item_name);
        return true;
      })
      support.ref_number_po_im = support.ref_number_po_im.join(',');
      support.ref_number_po_im_with_amount = support.ref_number_po_im_with_amount.join(',');
      support.po_item = support.po_item.join(',');
    }//End if condition

    values.support = JSON.stringify(support);
    // console.log(values);
    this.setState({ postLoader: true });
    HTTP('post', '/chequeBook/post/', values).then(res => {
      //console.log(res);
      this.setState({ postLoader: false });
      if (!res) { return false; }
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      if (this.props.modalEdit) {
        values.tr_code = res.data.logUpdateData.tr_code;
        values.amount_decimal = res.data.logUpdateData.amount_decimal;
        values.ram = res.data.logUpdateData.ram;
        values.ch_from = support.received_from;
        values.ch_to = support.received_in ? support.received_in : '-';
        this.props.updateList(values);
        this.props.onCloseModal();
        return false;
      }//End if condition

      this.formRef.current.resetFields();
      if (this.props.id) {
        this.props.history.push(`/${window.urlpk}/checkBookLog`);
      } else {
        let new_tr_code = res.new_tr_code.tr_code;
        let selectedDate = this.state.formValues.tr_date;
        let formValues = { 'tr_code_prefix': new_tr_code.split('-')[0], 'tr_code': new_tr_code, 'tr_code_edit_year': new_tr_code.split('-')[this.state.bp ? 3 : 2], 'tr_date': this.props.stv.st.formSetting.ch.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate }
        this.setState({ formValues: formValues }, () => {
          this.formRef.current.setFieldsValue({ tr_code: res.new_tr_code.tr_code, tr_date: SetDatePicker(this.state.formValues.tr_date) })
        });
        //Update Logs (Insert new data in log)
        values.tr_code = res.data.logUpdateData.tr_code;
        values.amount_decimal = res.data.logUpdateData.amount_decimal;
        values.received_from = support.received_from;
        // console.log(values);
        this.props.updateLog(values);

      }//End if condition
    });
    //   }//End if condition
    // });//End form properties
  }//End function

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    })
  }//End functionF

  receivedAgainsOnChange = (e) => {
    this.onChangeField('received_against_data', e);
    if (e.amount) {
      let amount = [];
      Object.keys(e.amount).forEach(i => {
        amount.push({ 'label': e.amount[i], 'value': (i - 1).toString(), key: (i - 1) });
      })
      this.setState({ payAgainsAmountList: amount })


      //this.onChangeField('pay_against_data',this.state.formValues.pay_against_data);

      //console.log(amount);
    }//End if condition
  }//End function

  setPostedAndReturnDate = (keyword) => {
    if (keyword === 'posted') {
      this.formRef.current.setFieldsValue({ return_date: undefined });
      this.onChangeField('return_date', '');
    }//End if condition
    if (keyword === 'return') {
      this.formRef.current.setFieldsValue({ posted_date: undefined });
      this.onChangeField('posted_date', '');
    }//End if condition
  }//End function

  getSOIMListByCHRecFromAc = (recFromId, formDataForEditForm = false) => {
    //If this is Off from setting then skip this function
    if (!this.props.stv.st.dst.form.re.allowReceiptByRef) { return false; }
    this.setState({ rf: false })
    //If there is no any value just reset 'refBy_ref_id' field if it has previous value
    this.onChangeField('received_against', '');
    this.formRef.current.getFieldValue('received_against') && this.formRef.current.setFieldsValue({ 'received_against': '' });
    this.setState({ getSOIMListLoader: true });
    HTTP('get', '/chequeBook/get/getSOIMListByCHRecFrom/buyerId/' + recFromId + '/recIds/' + ((formDataForEditForm && formDataForEditForm.rec_ids) ? formDataForEditForm.rec_ids : '')).then(res => {
      this.setState({ getSOIMListLoader: false });
      if (!res) return false;
      //console.log(res);
      this.setState({ data: { ...this.state.data, ...res.data } }, () => {
        let d = this.state.data;
        //If there is any PO / IM available then show fields
        if ((d.so_number_list.length > 0) || (d.im_s_number_list.length > 0)) { this.setState({ rf: true }); }//End if condition
        //If form open in Edit mod then set field values
        if (formDataForEditForm) {
          let fv = formDataForEditForm;
          //console.log(fv);
          this.formRef.current.setFieldsValue({ 'received_against': fv.received_against });
          this.onChangeField('received_against', fv.received_against);
        }//End if condition
      })
    });
  }//End function

  getPOIMListByCHPaidToAc = (paidToId, formDataForEditForm = false) => {
    //If this is Off from setting then skip this function
    if (!this.props.stv.st.dst.form.py.allowPaymentByRef) { return false; }
    this.setState({ pt: false })
    //If there is no any value just reset 'refBy_ref_id' field if it has previous value
    this.onChangeField('pay_against', '');
    this.formRef.current.getFieldValue('pay_against') && this.formRef.current.setFieldsValue({ 'pay_against': '' });


    //If there is bank account is selected then avoid api call
    let k = GetObjectFromArr(paidToId, 'id', this.state.data.cheque_to).ac_category_ref_id;
    if (!paidToId || k === '5') { return false; }//End if condition

    this.setState({ getPOIMListLoader: true });
    HTTP('get', '/chequeBook/get/getPOIMListByCHPaidTo/sellerId/' + paidToId + '/payIds/' + ((formDataForEditForm && formDataForEditForm.pay_ids) ? formDataForEditForm.pay_ids : '')).then(res => {
      this.setState({ getPOIMListLoader: false });
      if (!res) return false;
      //console.log(res);
      this.setState({ data: { ...this.state.data, ...res.data } }, () => {
        let d = this.state.data;
        //If there is any PO / IM available then show fields
        if ((d.po_number_list.length > 0) || (d.im_p_number_list.length > 0)) {
          this.setState({ pt: true }, () => {
            //If form open in Edit mod then set field values
            if (formDataForEditForm) {
              let fv = formDataForEditForm;
              //console.log(fv);
              this.formRef.current.setFieldsValue({ 'pay_against': fv.pay_against });
              this.onChangeField('pay_against', fv.pay_against);
            }//End if condition
          });
        }//End if condition
      })
    });
  }//End function

  getData = () => {
    this.setState({ getLoader: true });
    let id = this.props.id ? (this.props.modalEdit ? this.props.id : LoadArrLocalStorage(this.props.id)) : '';
    HTTP('get', '/chequeBook/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      //console.log(id, res.formValues);
      if (id && res.formValues) {
        let fv = res.formValues;
        res.data.id = id;
        fv.received_against_data && (fv.received_against_data = JSON.parse(fv.received_against_data));
        fv.pay_against_data && (fv.pay_against_data = JSON.parse(fv.pay_against_data));
        formValues = { ...formValues, 'tr_code_prefix': res.formValues.tr_code.split('-')[0], 'tr_code': res.formValues.tr_code, 'tr_code_edit_year': res.formValues.tr_code.split('-')[this.state.bp ? 3 : 2] }

        let formObj = {
          'user_br_ref_id': formValues.user_br_ref_id,
          'cheque_from_ref_id': formValues.cheque_from_ref_id,
          'cheque_date': SetDatePicker(formValues.cheque_date),
          'received_against': formValues.received_against,
          'cheque_to_ref_id': formValues.cheque_to_ref_id,
          'paid_from_ref_id': formValues.paid_from_ref_id,
          'pay_against': formValues.pay_against,
          'amount': formValues.amount,
          'cheque_number': formValues.cheque_number,
          'cheque_bank_ref_id': formValues.cheque_bank_ref_id,
          'posted_date': formValues.posted_date ? SetDatePicker(formValues.posted_date) : '',
          'return_date': formValues.return_date ? SetDatePicker(formValues.return_date) : '',
          'remarks': formValues.remarks
        };


        this.setState({ data: res.data }, () => {
          if (formObj.received_against) {
            this.receivedAgainsOnChange(fv.received_against_data);//Set amount list for pay against milti fields
          }//End if condition
          this.getSOIMListByCHRecFromAc(formValues.cheque_from_ref_id, formValues);
          //if (formObj.pay_against) {
          this.getPOIMListByCHPaidToAc(formValues.cheque_to_ref_id, formValues);
          //}//End if condition
          //fv.pay_against_data && this.showPayAgainsField(formValues.cheque_to_ref_id);//Show pay against multi fields
        });

        this.formRef.current.setFieldsValue(formObj);

      } else {
        formValues = { 'tr_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set CH Number Essentials
        let tr_code = res.data.tr_code.tr_code;
        formValues = {
          ...formValues,
          'tr_code_prefix': tr_code.split('-')[0],
          'tr_code': tr_code,
          'tr_code_edit_year': tr_code.split('-')[this.state.bp ? 3 : 2]
        }
      }//End if condition
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({ tr_code: formValues.tr_code, tr_date: SetDatePicker(formValues.tr_date) });
      });
      //console.log(res);
    });
  }//End function

  render() {
    const fp = this.formRef.current;
    const st = this.state;
    const data = this.state.data;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const modalEdit = this.props.modalEdit;


    // const recAgainst = true;
    // const payAgainst = true;
    const chequeNum = this.props.stv.st.dst.form.ch.allowCheckNumber;
    const chequeBank = this.props.stv.st.dst.form.ch.allowCheckBank;
    const allowMultiCheque = this.props.stv.st.dst.form.ch.allowMultiChequeOnSO;

    // const cheResFromColLgMd = 
    return (
      <div className="checkbook-container">
        <ScreenLoader active={st.getLoader}>

          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
            <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
            <Row gutter={window.rowGutter}>
              <Col lg={16} md={16} sm={24} xs={24}>
                <FormRefNumber label="Tr Code" name="tr_code" placeholder="Please type Tr Code"
                  data={st.data.tr_code}
                  onChange={(e) => ocf('tr_code', e)}
                  onYearChange={(e) => ocf('tr_code_edit_year', e)}
                  closeEditTrigger={st.resetFormRefField}
                  disableEdit={modalEdit}
                  formProps={fp}
                  onChangeBranch={(trCode, branchId) => {
                    this.setState({ formValues: { ...st.formValues, tr_code: trCode } });
                    ocf('user_br_ref_id', branchId);
                  }}
                />
              </Col>
              {/* <Col lg={8} md={8} sm={0} xs={24}></Col> */}
              <Col lg={8} md={8} sm={12} xs={24}>
                <AntInput label="Tr Date" type="datepicker" disabledNextDate name="tr_date" placeholder="Please select date" onChange={(e) => ocf('tr_date', e)} />
              </Col>
            </Row>
            <hr className="hr-1 m-t-5 m-b-15" />
            <Row gutter={window.rowGutter}>
              <Col
                md={(!chequeNum && !chequeBank) ? ((st.rf && fv.received_against) ? 16 : ((st.rf && !fv.received_against) ? 24 : 8)) : ((chequeNum && chequeBank && st.rf) ? ((st.rf && fv.received_against) ? 16 : 8) : (((chequeNum && !st.rf) || (chequeBank && !st.rf)) ? (chequeNum && chequeBank ? 16 : 24) : 16))}
                sm={st.rf ? ((chequeNum || chequeBank) ? (fv.received_against ? 12 : ((chequeNum && chequeBank) ? 12 : 24)) : 12) : ((chequeNum || chequeBank) ? ((chequeNum && chequeBank) ? 24 : 12) : 24)} xs={24}>
                <AntInput type="select" label="Cheque Received From" name="cheque_from_ref_id" options={data.cheque_from} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('cheque_from_ref_id', e); this.getSOIMListByCHRecFromAc(e) }} loading={st.getSOIMListLoader} />
              </Col>
              {st.rf &&
                <Col lg={8} md={8} sm={12} xs={24}>
                  <AntInput type="select" label="Received Against" name="received_against" options={data.rec_against_ref_list} filter={true} onChange={(e) => { ocf('received_against', e) }} noRequired={true} />
                </Col>
              }
              {!fv.received_against &&
                <React.Fragment>
                  <Col lg={8} md={8} sm={12} xs={24}>
                    <AntInput label="Cheque Date" type="datepicker" name="cheque_date" placeholder="Please select date" onChange={(e) => ocf('cheque_date', e)} disabled={fv.received_against} noRequired={fv.received_against} />
                  </Col>
                  <Col lg={8} md={8} sm={12} xs={24}>
                    <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" name="amount" placeholder="e.g. 15000" onChange={(e) => ocf('amount', e)} disabled={fv.received_against} noRequired={fv.received_against} />
                  </Col>
                  {chequeNum &&
                    <Col lg={chequeBank ? 8 : (st.rf ? 8 : 8)} md={8} sm={12} xs={24}>
                      <AntInput label="Cheque Number" name="cheque_number" placeholder="Please type cheque number" onChange={(e) => ocf('cheque_number', e)} disabled={fv.received_against} noRequired={true} />
                    </Col>
                  }
                  {chequeBank &&
                    <Col lg={chequeNum ? 8 : (st.rf ? 8 : 8)} md={8} sm={12} xs={24}>
                      <AntInput label="Cheque Bank" type="select" name="cheque_bank_ref_id" options={st.data.general_bank_list} setValueLabel={['id', 'bank_title']} onChange={(e) => ocf('cheque_bank_ref_id', e)} disabled={fv.received_against} noRequired={true} />
                    </Col>
                  }
                </React.Fragment>
              }
            </Row>
            {/* <hr /> */}

            {fv.received_against &&
              <MultipleReceivedAgainst
                data={{
                  label_name: GetObjectFromArr(fv.received_against, 'value', data.rec_against_ref_list).label,
                  so_im_list: (fv.received_against === '38' ? data.so_number_list : data.im_s_number_list),
                  bank_list: st.data.general_bank_list
                }}
                fp={fp} onChange={(e) => this.receivedAgainsOnChange(e)} formValues={fv} multifields={allowMultiCheque} chequeNum={chequeNum} chequeBank={chequeBank}
                allowLedger={this.props.stv.st.dst.form.re.allowSOAmount}
              />
            }

            <Row gutter={window.rowGutter}>
              <Col lg={fv.pay_against ? 16 : 8} md={fv.pay_against ? 16 : 8} sm={st.pt ? 12 : 24} xs={24}>
                <AntInput type="select" label="Cheque Paid To" name="cheque_to_ref_id" options={data.cheque_to} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('cheque_to_ref_id', e); this.getPOIMListByCHPaidToAc(e) }} noRequired={(fv.posted_date || fv.return_date) ? false : true} loading={st.getPOIMListLoader} />
              </Col>
              {st.pt &&
                <Col lg={8} md={8} sm={12} xs={24}>
                  <AntInput type="select" label="Pay Against" name="pay_against" options={data.pay_against_ref_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('pay_against', e) }}
                    // noRequired={(fv.posted_date && !fv.to) ? false : true}
                    noRequired={true}
                  />
                </Col>
              }

              {(st.pt && fv.pay_against) &&
                <Col lg={24} md={24} sm={24} xs={24}>
                  <MultiplePayAgainst
                    data={{ label_name: GetObjectFromArr(fv.pay_against, 'value', data.pay_against_ref_list).label, po_im_list: (fv.pay_against === '11' ? data.po_number_list : data.im_p_number_list), amount_list: (fv.received_against ? st.payAgainsAmountList : [{ label: fv.amount, value: '-', key: 0 }]) }}
                    fp={fp} onChange={(e) => ocf('pay_against_data', e)} formValues={fv}
                    allowLedger={this.props.stv.st.dst.form.py.allowPOAmount}
                  />
                </Col>
              }

              {!modalEdit &&
                <React.Fragment>
                  <Col lg={8} md={8} sm={12} xs={24}>
                    <AntInput label="Posted Date" type="datepicker" disabledNextDate name="posted_date" placeholder="Please select date" onChange={(e) => { ocf('posted_date', e); this.setPostedAndReturnDate('posted') }} noRequired={true} />
                  </Col>
                  <Col lg={8} md={8} sm={12} xs={24}>
                    <AntInput label="Return Date" type="datepicker" disabledNextDate name="return_date" placeholder="Please select date" onChange={(e) => { ocf('return_date', e); this.setPostedAndReturnDate('return') }} noRequired={true} />
                  </Col>
                </React.Fragment>
              }
              <Col md={st.pt ? (!modalEdit ? (fv.pay_against ? 8 : 16) : (fv.pay_against ? 24 : 8)) : ((modalEdit && !st.pt) ? 16 : 24)} sm={24} xs={24}>
                <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={true} />
              </Col>
            </Row>
            <hr className="hr-1" /><br />
            <div className="flex-r-m">
              {/* <button type="button" className="btnToLink link-color" onClick={() => this.setState({ showNarration: !st.showNarration })}>{!st.showNarration ? 'Show' : 'Hide'} Narraction</button> &nbsp;&nbsp;|&nbsp;&nbsp; */}
              <Button size="large" type="primary" htmlType="submit" disabled={st.submitDisabled || st.getSOIMListLoader || st.getPOIMListLoader} loading={st.postLoader}>{this.props.id ? 'Update' : 'Submit'}</Button>
            </div>

          </Form>
        </ScreenLoader>
      </div >
    )//End Return statement
  }//end End Render

  componentDidMount() { this.getData(); }//End componentDidMount
  // componentDidUpdate(prevProps) {
  //   if (prevProps.id !== this.props.id) { this.getData(); }//end if condition
  // }//End componentDidUpdate

}//End class

export default connect(StoreGet)(withRouter(ChequeBookForm));