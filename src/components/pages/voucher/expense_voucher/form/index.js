import React, { Component } from 'react';
import PageTitle from '../../../mutual/pageTitle';
import { Form, Row, Col, Button, Radio } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import FormRefNumber from '../../../mutual/formRefNo';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import { HTTP, GetCurrentDate, LoadArrLocalStorage, setFormStateValues, isJSON, GetObjectFromArr, SetDatePicker, FormatDate } from '../../../../services';
import MultiplePaidTo from './partial/multiplePaidTo';
import GroupExpense from './partial/groupExpense';
import FieldsWithoutMulti from './partial/fieldsWithoutMulti';
import FieldsWithMulti from './partial/fieldsWithMulti';
import EXREcentEntries from './partial/recentEntries';
import MultipleRemarks from './partial/multipleRemarks';

import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';

class ExpenseForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      resetFormRefField: false,
      getPOIMLOTListLoader: false,
      formValues: {},
      data: {},
      submitDisabled: false,
      newData: [],
      showLedgerModal: false,
      refreshElement: false,
      formTransType: false,
      //! Setting variables
      allowRef: this.props.stv.st.dst.form.ex.allowExpenseByPOIMLOTRef,
      multiRemarks: this.props.stv.st.dst.form.ex.allowMultiRemarksWithExpSelect,//Add default setting,
      devEXSetting: this.props.stv.st.dst.form.ex,
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();

  submitForm = (values) => {
    this.setState({ postLoader: true });
    values = { ...this.state.formValues };
    //Set variables for GJ Narration =================//
    let support = {};
    support.paid_to = GetObjectFromArr(values.paid_to_ref_id, 'id', this.state.data.paid_to_list).ac_name;
    support.paid_from = GetObjectFromArr(values.paid_from_ref_id, 'id', this.state.data.paid_from_list).ac_name;
    let listForRefNumber = '';
    if (this.formRef.current.getFieldValue('refBy_ref_id') === '41') { listForRefNumber = GetObjectFromArr(values.ref_number, 'value', this.state.data.po_number_list); }//End if condition
    if (this.formRef.current.getFieldValue('refBy_ref_id') === '42') { listForRefNumber = GetObjectFromArr(values.ref_number, 'value', this.state.data.im_number_list); }//End if condition
    if (this.formRef.current.getFieldValue('refBy_ref_id') === '43') { listForRefNumber = GetObjectFromArr(values.ref_number, 'value', this.state.data.lot_number_list); }//End if condition 
    support.ref_number = listForRefNumber.label;
    values.support = JSON.stringify(support);
    //=================================================//
    if (values.paid_to_multi && !isJSON(values.paid_to_multi)) { values.paid_to_multi = JSON.stringify(values.paid_to_multi) }
    if (values.multi_remarks && !isJSON(values.multi_remarks)) { values.multi_remarks = JSON.stringify(values.multi_remarks) }
    // console.log(values);
    HTTP('post', '/expenseVoucher/post/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      // console.log(values)
      values = { ...values };
      // if (!res) return false;
      this.formRef.current.resetFields();
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/expenseVoucherLog`);
      } else {
        //console.log(res);
        let new_tr_code = res.new_tr_code.tr_code;
        let selectedDate = this.state.formValues.ex_date;
        let formValues = { 'tr_code_prefix': new_tr_code.split('-')[0], 'tr_code': new_tr_code, 'tr_code_edit_year': new_tr_code.split('-')[this.state.bp ? 3 : 2], 'ex_date': this.props.stv.st.formSetting.ex.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate, form_transaction_type: values.form_transaction_type, user_br_ref_id: values.user_br_ref_id };
        this.setState({ formValues: formValues }, () => {
          this.formRef.current.setFieldsValue({ tr_code: res.new_tr_code.tr_code, ex_date: SetDatePicker(this.state.formValues.ex_date), user_br_ref_id: this.state.formValues.user_br_ref_id })
          values.ex_date = this.props.stv.st.formSetting.ex.resetDateOnSubmit ? FormatDate(selectedDate) : FormatDate(this.state.formValues.ex_date);
          //Update side Recent Entry Log
          if (values.refBy_ref_id === '41') { values.ref_no = GetObjectFromArr(values.po_number_list, 'id', this.state.data.po_number_list).label; }
          if (values.refBy_ref_id === '42') { values.ref_no = GetObjectFromArr(values.im_number_list, 'id', this.state.data.im_number_list).label; }
          if (values.refBy_ref_id === '43') { values.ref_no = GetObjectFromArr(values.lot_number_list, 'id', this.state.data.lot_number_list).label; }
          values.amount_decimal = res.amount_decimal;
          values.tr_code = res.tr_code;
          //console.log(values);
          this.setState({ newData: values });
        });
      }//End if condition
      //Reset Multi Paid To Fields
      this.setState({ refreshElement: true }, () => { this.setState({ refreshElement: false }) })
    });
    // });
  }//End function

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      // console.log(this.state.formValues);
    })
  }//End function

  getPOIMLOTListByRef = (refType) => {
    this.setState({ getPOIMLOTListLoader: true });
    HTTP('get', '/expenseVoucher/get/getPOIMLOTListByRef/refType/' + refType).then(res => {
      this.setState({ getPOIMLOTListLoader: false });
      if (!res) return false;
      //console.log(res);
      this.setState({ data: { ...this.state.data, ...res.data } })
    });
  }//End function

  getData = (id) => {
    this.setState({ getLoader: true });
    HTTP('get', '/expenseVoucher/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      if (id && res.formValues) {
        res.data.id = id;
        formValues.paid_to_multi && (formValues.paid_to_multi = JSON.parse(formValues.paid_to_multi));
        formValues.multi_remarks && (formValues.multi_remarks = JSON.parse(formValues.multi_remarks));

        formValues = { ...formValues, 'tr_code_prefix': res.formValues.tr_code.split('-')[0], 'tr_code': res.formValues.tr_code, 'tr_code_edit_year': res.formValues.tr_code.split('-')[this.state.bp ? 3 : 2] }
        // console.log(formValues);
        this.setState({ formTransType: formValues.form_transaction_type, refreshElement: true }, () => {
          this.setState({ refreshElement: false })
          // console.log(formValues);
          let formObj = {
            'form_transaction_type': formValues.form_transaction_type,
            'user_br_ref_id': formValues.user_br_ref_id,
            'group_ref_id': formValues.group_ref_id,
            'paid_to_ref_id': formValues.paid_to_ref_id,
            'refBy_ref_id': formValues.refBy_ref_id ? formValues.refBy_ref_id : '',
            'ref_number': formValues.ref_number,
            'paid_from_ref_id': formValues.paid_from_ref_id,
            'amount': formValues.amount,
            'remarks': formValues.remarks,
            'multi_remarks_extra': formValues.multi_remarks_extra
          };
          this.formRef.current.setFieldsValue(formObj);
        });
      } else {
        formValues = { 'ex_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set EX Number Essentials
        let tr_code = res.data.tr_code.tr_code;
        formValues = {
          ...formValues,
          'tr_code_prefix': tr_code.split('-')[0],
          'tr_code': tr_code,
          'tr_code_edit_year': tr_code.split('-')[this.state.bp ? 3 : 2],
          'form_transaction_type': this.state.formTransType
        }
      }//End if condition
      // console.log(res.data);
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({ tr_code: formValues.tr_code, ex_date: SetDatePicker(formValues.ex_date) });
      });
      //console.log(formValues);
    });
  }//End function

  changeFormTransType = (e) => {
    let trCode = this.formRef.current.getFieldValue('tr_code');
    let trDate = this.formRef.current.getFieldValue('ex_date');
    let fv = this.state.formValues;
    let formValuesTrCode = {
      ex_date: fv.ex_date,
      tr_code_prefix: fv.tr_code_prefix,
      tr_code: fv.tr_code,
      tr_code_edit_year: fv.tr_code_edit_year
    }
    this.formRef.current.resetFields();
    this.formRef.current.setFieldsValue({ 'tr_code': trCode, 'ex_date': SetDatePicker(trDate) });
    this.setState({ formTransType: e.target.value, formValues: formValuesTrCode, refreshElement: true }, () => {
      this.setState({ refreshElement: false })
      this.onChangeField('form_transaction_type', e.target.value);
    });
  }//End function


  render() {
    const fp = this.formRef.current;
    const st = this.state;
    const data = this.state.data;
    const ocf = this.onChangeField;
    const fv = this.state.formValues;
    const refBy_ref_id = fp ? fp.getFieldValue('refBy_ref_id') : '';



    return (
      <div>
        <PageTitle
          titleIcon="las la-caret-square-right"
          titleSpan="Expense Voucher"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-retweet', label: 'Vouchers' },
            { iconLas: 'las la-money-bill', label: 'Expense' },
            { iconLas: 'las la-caret-square-right', label: 'Expense Form' }
          ]}
          render={
            <>
              <div className="m-b-5">
                <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/expenseVoucherLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Expense Log</Button>
              </div>
              {(st.formTransType && !st.refreshElement) &&
                <Radio.Group
                  options={[
                    { label: <span><i className="las la-dice-one fs-17 pos-relative top-2" /> Single</span>, value: 'single' },
                    { label: <span><i className="las la-object-ungroup fs-17 pos-relative top-2" /> Multi</span>, value: 'multi' },
                    { label: <span><i className="las la-object-group fs-17 pos-relative top-2" /> Group</span>, value: 'group' },]}
                  onChange={(e) => this.changeFormTransType(e)}
                  defaultValue={st.formTransType}
                  optionType="button"
                  buttonStyle="solid"
                  disabled={fv.id || st.getLoader}
                />}
            </>
          }
        />
        {/* =={st.formTransType}== */}
        {/* =={JSON.stringify(st.formValues)}== */}
        <Row gutter={window.rowGutter}>
          <Col lg={12} md={24} sm={24} xs={24}>
            <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
              <div className="container">

                <ScreenLoader active={st.getLoader}>
                  <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
                  <Row gutter={window.rowGutter}>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      <FormRefNumber label="Tr Code" name="tr_code" placeholder="Please type Tr Code"
                        data={st.data.tr_code}
                        onChange={(e) => ocf('tr_code', e)}
                        onYearChange={(e) => ocf('tr_code_edit_year', e)}
                        closeEditTrigger={st.resetFormRefField}
                        formProps={fp}
                        //disableEdit={st.data.partialReceived}
                        onChangeBranch={(trCode, branchId) => {
                          this.setState({ formValues: { ...st.formValues, tr_code: trCode } });
                          ocf('user_br_ref_id', branchId);
                        }}
                      />
                    </Col>
                    {/* <Col lg={8} md={12} sm={0} xs={24}></Col> */}
                    <Col lg={8} md={8} sm={12} xs={24}>
                      <AntInput label="Date" type="datepicker" disabledNextDate name="ex_date" placeholder="Please select date" onChange={(e) => ocf('ex_date', e)} />
                    </Col>
                  </Row>
                  <hr className="hr-1 m-t-5 m-b-15" />
                  {((st.formTransType === 'multi') && !st.refreshElement) &&
                    <MultiplePaidTo data={data.paid_to_list} fp={fp} onChange={(e) => ocf('paid_to_multi', e)} formValues={fv} />
                  }
                  {((st.formTransType === 'group') && !st.refreshElement) &&
                    <GroupExpense data={data} fp={fp} onChange={(col, value) => { ocf(col, value); }} formValues={fv} />
                  }
                  {(st.formTransType === 'multi' || st.formTransType === 'group') ?
                    <FieldsWithMulti st={st} refBy_ref_id={refBy_ref_id} allowRef={st.allowRef} data={data} devEXSetting={st.devEXSetting} ocf={(a, b) => ocf(a, b)} fp={fp} getPOIMLOTListByRef={(e) => this.getPOIMLOTListByRef(e)} />
                    :
                    <FieldsWithoutMulti st={st} refBy_ref_id={refBy_ref_id} allowRef={st.allowRef} data={data} devEXSetting={st.devEXSetting} ocf={(a, b) => ocf(a, b)} fp={fp} getPOIMLOTListByRef={(e) => this.getPOIMLOTListByRef(e)} />
                  }
                  {st.multiRemarks && <div className="inner-container">
                    <MultipleRemarks data={data.paid_to_list} fp={fp} onChange={(e, a) => { ocf('multi_remarks', e); ocf('remarks', a) }} formValues={fv} maxAmount={fv.amount} submitDisabled={(e) => this.setState({ submitDisabled: e })} />
                    <AntInput label="Remarks" name="multi_remarks_extra" onChange={(e) => ocf('multi_remarks_extra', e)} noRequired={true} />
                  </div>}
                  <hr className="hr-1" /><br />
                  <div className="flex-r-m">
                    <Button size="large" type="primary" htmlType="submit" disabled={st.submitDisabled || st.getPOIMLOTListLoader}
                      loading={st.postLoader}
                    >{this.props.match.params.id ? 'Update' : 'Submit'}</Button>
                  </div>
                </ScreenLoader>
              </div>
            </Form>
          </Col>
          <Col lg={12} md={24} sm={24} xs={24}>
            <EXREcentEntries newData={st.newData} />
          </Col>
        </Row>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ formTransType: this.props.stv.st.dst.form.ex.formTransactionType }, () => {
      this.getData(this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '');
    })
  }//End componentDidMount
}//End class

export default connect(StoreGet)(ExpenseForm);
