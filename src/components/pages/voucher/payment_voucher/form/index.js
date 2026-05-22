import React, { Component } from 'react';
import PageTitle from '../../../mutual/pageTitle';
import { Form, Row, Col, Button } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import FormRefNumber from '../../../mutual/formRefNo';
import MultipleRemarks from './multiple_remarks';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import { HTTP, GetCurrentDate, LoadArrLocalStorage, setFormStateValues, isJSON, GetObjectFromArr, SetDatePicker, FormatDate } from '../../../../services';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import ListServices from '../../../create_accounts_list/itemService';
import ModalPOSOAmountLedger from '../../../mutual/modalPOSOAmountLedger';

import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';

class PaymentForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      resetFormRefField: false,
      getPOIMListLoader: false,
      formValues: {},
      data: {},
      submitDisabled: false,
      getRecentDataLoader: false,
      getRecentData: [],
      pte: false,//Paid to field selected,
      showLedgerModal: false,
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    // if (err) { return false }//End if condition
    this.setState({ postLoader: true });
    values = this.state.formValues;
    let support = {};
    support.paid_to = GetObjectFromArr(values.paid_to_ref_id, 'id', this.state.data.paid_to_list).ac_name;
    support.paid_from = GetObjectFromArr(values.paid_from_ref_id, 'id', this.state.data.paid_from_list).ac_name;
    // support.ref_by = GetObjectFromArr(values.refBy_ref_id, 'value', this.state.data.ref_list).label;
    let listForRefNumber = '';
    if (this.formRef.current.getFieldValue('refBy_ref_id') === '11') {
      listForRefNumber = GetObjectFromArr(values.ref_number, 'value', this.state.data.po_number_list);
    } else {
      listForRefNumber = GetObjectFromArr(values.ref_number, 'value', this.state.data.im_number_list);
    }//End if condition 
    support.ref_number = listForRefNumber.label;
    support.item = listForRefNumber.item_name;
    // console.log(support);
    values.support = JSON.stringify(support);
    // console.log(values.support);
    if (values.multi_remarks && !isJSON(values.multi_remarks)) { values.multi_remarks = JSON.stringify(values.multi_remarks) }
    HTTP('post', '/paymentVoucher/post/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      values = { ...values };
      this.formRef.current.resetFields();
      this.setState({ pte: false });
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/paymentVoucherLog`);
      } else {
        //console.log(res);
        let new_tr_code = res.new_tr_code.tr_code;
        let selectedDate = this.state.formValues.py_date;
        let formValues = { 'tr_code_prefix': new_tr_code.split('-')[0], 'tr_code': new_tr_code, 'tr_code_edit_year': new_tr_code.split('-')[this.state.bp ? 3 : 2], 'py_date': this.props.stv.st.formSetting.py.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate }
        this.setState({ formValues: formValues }, () => {
          this.formRef.current.setFieldsValue({ tr_code: res.new_tr_code.tr_code, py_date: SetDatePicker(this.state.formValues.py_date) })
          values.py_date = this.props.stv.st.formSetting.py.resetDateOnSubmit ? FormatDate(selectedDate) : FormatDate(this.state.formValues.py_date);
          //Update side Recent Entry Log
          if (values.refBy_ref_id === '11') { values.ref_no = GetObjectFromArr(values.po_number_list, 'id', this.state.data.po_number_list).label; }
          values.amount_decimal = res.amount_decimal;
          this.setState({ getRecentData: ListServices.resetList(values, this.state.getRecentData) });
        });
      }//End if condition
    });
    // });
  }//End function

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    })
  }//End function

  getPOIMListByPaidToAc = (paidToId, formDataForEditForm = false) => {
    //If this is Off from setting then skip this function
    if (!this.props.stv.st.dst.form.py.allowPaymentByRef) { return false; }
    this.setState({ pte: false })
    //If there is no any value just reset 'refBy_ref_id' field if it has previous value
    this.onChangeField('refBy_ref_id', '');
    this.formRef.current.getFieldValue('refBy_ref_id') && this.formRef.current.setFieldsValue({ 'refBy_ref_id': '' });

    let k = GetObjectFromArr(paidToId, 'id', this.state.data.paid_to_list).ac_category_ref_id;
    //If there is expense account is selected then avoid api call
    if (!paidToId || k === '7') { return false; }//End if condition
    this.setState({ getPOIMListLoader: true });
    HTTP('get', '/paymentVoucher/get/getPOIMListByPaidTo/sellerId/' + paidToId + '/pyaId/' + (formDataForEditForm ? formDataForEditForm.pya_id : '')).then(res => {
      this.setState({ getPOIMListLoader: false });
      if (!res) return false;
      //console.log(res);
      this.setState({ data: { ...this.state.data, ...res.data } }, () => {
        let d = this.state.data;
        //If there is any PO / IM available then show fields
        if ((d.po_number_list.length > 0) || (d.im_number_list.length > 0)) {
          this.setState({ pte: true });
        }//End if condition

        //If form open in Edit mod then set field values
        if (formDataForEditForm) {
          let fv = formDataForEditForm;
          //console.log(fv);
          this.formRef.current.setFieldsValue({ 'refBy_ref_id': fv.refBy_ref_id, 'ref_number': fv.ref_number })
          // this.formRef.current.setFieldsValue({ 'ref_number': fv.ref_number })
          this.onChangeField('refBy_ref_id', fv.refBy_ref_id);
          this.onChangeField('ref_number', fv.ref_number);
          // })
        }//End if condition

      })
    });
  }//End function

  getData = (id) => {
    this.setState({ getLoader: true });
    HTTP('get', '/paymentVoucher/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      if (id && res.formValues) {
        // console.log(res.formValues);
        let fv = res.formValues;
        res.data.id = id;
        fv.multi_remarks && (fv.multi_remarks = JSON.parse(fv.multi_remarks));
        formValues = { ...formValues, 'tr_code_prefix': res.formValues.tr_code.split('-')[0], 'tr_code': res.formValues.tr_code, 'tr_code_edit_year': res.formValues.tr_code.split('-')[this.state.bp ? 3 : 2] }

        let formObj = {
          'user_br_ref_id': formValues.user_br_ref_id,
          'paid_to_ref_id': formValues.paid_to_ref_id,
          'paid_from_ref_id': formValues.paid_from_ref_id,
          'amount': formValues.amount,
          'remarks': formValues.remarks
        };
        // if (!formValues.refBy_ref_id) { formObj = { ...formObj, remarks: formValues.remarks } }
        // console.log(formObj);
        this.formRef.current.setFieldsValue(formObj);
        formValues.refBy_ref_id && this.getPOIMListByPaidToAc(formValues.paid_to_ref_id, { ...formValues });

      } else {
        formValues = { 'py_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set SO Number Essentials
        let tr_code = res.data.tr_code.tr_code;
        formValues = {
          ...formValues,
          'tr_code_prefix': tr_code.split('-')[0],
          'tr_code': tr_code,
          'tr_code_edit_year': tr_code.split('-')[this.state.bp ? 3 : 2]
        }
      }//End if condition
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({ tr_code: formValues.tr_code, py_date: SetDatePicker(formValues.py_date) });
      });
      //console.log(formValues);
    });
  }//End function

  getRecentEntries = () => {
    this.setState({ getRecentDataLoader: false });
    HTTP('get', '/paymentVoucher/get/recentEntries').then(res => {
      this.setState({ getRecentDataLoader: false });
      if (!res) return false;
      this.setState({ getRecentData: res.data });
    });
  }//End function

  render() {
    const fp = this.formRef.current;
    const st = this.state;
    const data = this.state.data;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const pte = this.state.pte;
    const devPYSetting = this.props.stv.st.dst.form.py;//Add default setting
    const refBy_ref_id = fp ? fp.getFieldValue('refBy_ref_id') : '';
    const paid_to_ref_id = fp ? fp.getFieldValue('paid_to_ref_id') : '';
    //console.log(devPYSetting);
    const columns = [
      {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '25%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
      },
      {
        title: 'Date',
        dataIndex: 'py_date',
        width: '25%',
        sorter: (a, b) => a.py_date.localeCompare(b.py_date),
      }, {
        title: 'Ref No.',
        dataIndex: 'ref_no',
        width: '25%',
        sorter: (a, b) => a.ref_no.localeCompare(b.ref_no),
        render: (text) => text ? text : '-'
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '25%',
        align: 'right',
        sorter: (a, b) => a.amount - b.amount
        // render: (text) => FormatNumber(text, true)
      }];
    return (
      <div>
        <PageTitle
          titleIcon="las la-caret-square-right"
          titleSpan="Payment Voucher"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-retweet', label: 'Vouchers' },
            { iconLas: 'las la-money-bill', label: 'Payment' },
            { iconLas: 'las la-caret-square-right', label: 'Payment Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/paymentVoucherLog')}><i className="fs-18 las la-th-list pos-relative top-1" /> &nbsp;Payment Log</Button>
            </div>
          }
        />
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
                    <Col lg={8} md={6} sm={12} xs={24}>
                      <AntInput label="Date" type="datepicker" disabledNextDate name="py_date" placeholder="Please select date" onChange={(e) => ocf('py_date', e)} />
                    </Col>
                  </Row>
                  <hr className="hr-1 m-t-5 m-b-15" />
                  <Row gutter={window.rowGutter}>
                    <Col lg={pte ? 8 : 16} md={refBy_ref_id ? 8 : 12} sm={12} xs={24}>
                      <AntInput type="select" label="Paid To" name="paid_to_ref_id" options={data.paid_to_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('paid_to_ref_id', e); this.getPOIMListByPaidToAc(e); }} loading={st.getPOIMListLoader} />
                    </Col>
                    {(pte && paid_to_ref_id) &&
                      <React.Fragment>
                        <Col lg={8} md={pte ? (refBy_ref_id ? 8 : 12) : 24} sm={12} xs={24}>
                          <AntInput type="select" label="Ref By" name="refBy_ref_id" options={data.ref_list} setValueLabel={['id', 'name']} filter={true} onChange={(e) => { ocf('refBy_ref_id', e); fp.setFieldsValue({ ref_number: '' }) }} noRequired={true} />
                        </Col>
                        {refBy_ref_id === '11' &&
                          <Col lg={8} md={pte ? (refBy_ref_id ? 8 : 12) : 24} sm={12} xs={24}>

                            {devPYSetting.allowPOAmount && <span className="field-side-label">
                              <React.Fragment>
                                <button type="button" className="btnToLink" onClick={() => this.setState({ showLedgerModal: !st.showLedgerModal })}>
                                  {GetObjectFromArr(fv['ref_number'], 'value', data.po_number_list).amount}
                                </button>
                                <ModalPOSOAmountLedger onClose={() => this.setState({ showLedgerModal: false })} visible={st.showLedgerModal} type="po" soRefId={fv['ref_number']} />
                              </React.Fragment>
                            </span>}

                            <AntInput type="select" label="PO Ref No " name="ref_number" options={data.po_number_list} filter={true} onChange={(e) => ocf('ref_number', e)} noRequired={!refBy_ref_id} />
                          </Col>
                        }
                        {refBy_ref_id === '12' &&
                          <Col lg={8} md={pte ? (refBy_ref_id ? 8 : 12) : 24} sm={12} xs={24}>
                            <AntInput type="select" label="IM Ref No " name="ref_number" options={data.im_number_list} filter={true} onChange={(e) => ocf('ref_number', e)} noRequired={!refBy_ref_id} />
                          </Col>
                        }
                        {!refBy_ref_id &&
                          <Col lg={8} md={pte ? (refBy_ref_id ? 8 : 12) : 24} sm={12} xs={24}>
                            <AntInput type="select" label="PO/IM Ref No" name="ref_number" disabled={true} noRequired={true} />
                          </Col>
                        }
                      </React.Fragment>
                    }
                    <Col lg={refBy_ref_id ? (devPYSetting.allowMultiRemarksOnPOIMSelect ? 16 : 8) : 8} md={12} sm={12} xs={24}>
                      <AntInput type="select" label="Paid From" name="paid_from_ref_id" options={data.paid_from_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('paid_from_ref_id', e) }} />
                    </Col>
                    <Col lg={8} md={12} sm={12} xs={24}>
                      <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" name="amount" placeholder="e.g. 15000" onChange={(e) => ocf('amount', e)} />
                    </Col>
                    <Col lg={pte ? 8 : 16} md={refBy_ref_id ? 24 : 12} sm={12} xs={24}>
                      {
                        (!st.formValues.refBy_ref_id || !devPYSetting.allowMultiRemarksOnPOIMSelect) &&
                        <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={!devPYSetting.singleRemarksRequired} />
                      }
                    </Col>
                  </Row>

                  {(st.formValues.refBy_ref_id && devPYSetting.allowMultiRemarksOnPOIMSelect) && <div className="inner-container"><MultipleRemarks data={data.expenses_list} fp={fp} onChange={(e, a) => { ocf('multi_remarks', e); ocf('remarks', a) }} formValues={fv} multifields={true} maxAmount={fv.amount} submitDisabled={(e) => this.setState({ submitDisabled: e })} /></div>}

                  <hr className="hr-1" /><br />
                  <div className="flex-r-m">
                    <Button size="large" type="primary" htmlType="submit" disabled={st.submitDisabled || st.getPOIMListLoader} loading={st.postLoader}>{this.props.match.params.id ? 'Update' : 'Submit'}</Button>
                  </div>

                </ScreenLoader>

              </div>
            </Form>
          </Col>
          <Col lg={12} md={24} sm={24} xs={24}>
            {!window.webviewMobile &&
              <div className="container m-t-mv-10">
                <b>Recent Entries</b>
                <hr className="hr-2" />
                <ScreenLoader active={st.getLoader}>
                  <DataTable
                    columns={columns}
                    styleType={2}
                    dataSource={st.getRecentData}
                    pagination={false}
                  />
                </ScreenLoader>
              </div>
            }
          </Col>
        </Row>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.getData(this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '');
    !window.webviewMobile && this.getRecentEntries();
  }//End componentDidMount
}//End class

export default connect(StoreGet)(PaymentForm);
