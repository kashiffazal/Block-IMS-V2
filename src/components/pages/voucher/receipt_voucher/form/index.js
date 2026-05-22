import React, { Component } from 'react';
import PageTitle from '../../../mutual/pageTitle';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import { Form, Row, Col, Button, Modal } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import FormRefNumber from '../../../mutual/formRefNo';
import { HTTP, GetCurrentDate, LoadArrLocalStorage, setFormStateValues, isJSON, GetObjectFromArr, singleObjSum, SetDatePicker, FormatDate } from '../../../../services';
import ListServices from '../../../create_accounts_list/itemService';
import MultipleReceivedAgainst from './multiple_received_against';
import MultiplePayAgainst from './multiple_pay_against';
import DataTable from '../../../../externalComponents/andt-data-table-component';

import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';


class ReceiptForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      resetFormRefField: false,
      getPOIMListLoader: false,
      getSOIMListLoader: false,
      formValues: {},
      data: {},
      rf: false,
      pt: false,
      soTotalAmount: 0,
      poTotalAmount: 0,
      confirmPost: false,
      getRecentDataLoader: false,
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  postConfirm(values) {
    let stThis = this;
    Modal.confirm({
      title: 'Please Note',
      content: <span> Your pay against amount is less than received amount, remaining amount will be added in <strong>Cash</strong> account.</span>,
      okText: 'Submit',
      cancelText: 'Cancel',
      onOk() {
        stThis.setState({ confirmPost: true }, () => {
          stThis.submitForm(values);
          //alert('submit');
        })
      }
    });
  }

  submitForm = (values) => {
    // e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    // if (err) { return false }//End if condition

    //e.g. SO received as 2000 and PO payment is 1500 then 
    //This is confirmation modal than remaining 500 will be addin in Cash account in GJ
    if (
      (!this.state.confirmPost) &&
      (this.state.formValues.received_against && this.state.formValues.pay_against) &&
      (this.state.soTotalAmount > this.state.poTotalAmount)
    ) {
      this.postConfirm(values);
      this.setState({ confirmPost: false });
      return false;
    }//End if condition

    values = { ...this.state.formValues };
    var rec_against_data = values.rec_against_data;//For support variable to make narration
    var pay_against_data = values.pay_against_data;//For support variable to make narration
    if (values.rec_against_data && !isJSON(values.rec_against_data)) { values.rec_against_data = JSON.stringify(values.rec_against_data) }
    if (values.pay_against_data && !isJSON(values.pay_against_data)) { values.pay_against_data = JSON.stringify(values.pay_against_data) }

    let support = {};
    support.received_from = GetObjectFromArr(values.received_from_ref_id, 'id', this.state.data.received_from).ac_name;
    support.received_in = GetObjectFromArr(values.received_in_ref_id, 'id', this.state.data.received_in).ac_name;

    // console.log(rec_against_data);
    // console.log(pay_against_data);

    //SO / IM Number and Amount variables for Narrations
    if (rec_against_data) {
      let so_im_list = this.state.formValues.received_against === '38' ? this.state.data.so_number_list : this.state.data.im_s_number_list;
      support.ref_number_so_im = [];
      support.ref_number_so_im_with_amount = [];
      support.so_item = [];
      Object.keys(rec_against_data.so_im_number).map(i => {
        var getObjData = GetObjectFromArr(rec_against_data.so_im_number[i], 'value', so_im_list);
        support.ref_number_so_im.push(getObjData.label);
        support.ref_number_so_im_with_amount.push(getObjData.label + ' ' + rec_against_data.amount_re[i]);
        support.so_item.push(getObjData.item_name);
        return true
      })
      support.ref_number_so_im = support.ref_number_so_im.join(',');
      support.ref_number_so_im_with_amount = support.ref_number_so_im_with_amount.join(',');
      support.so_item = support.so_item.join(',');
    }//End if condition

    //PO / IM Number and Amount variables for Narrations
    if (pay_against_data) {
      let po_im_list = this.state.formValues.pay_against === '11' ? this.state.data.po_number_list : this.state.data.im_s_number_list;
      support.ref_number_po_im = [];
      support.ref_number_po_im_with_amount = [];
      support.po_item = [];
      Object.keys(pay_against_data.po_im_number).map(i => {
        var getObjData = GetObjectFromArr(pay_against_data.po_im_number[i], 'value', po_im_list);
        support.ref_number_po_im.push(getObjData.label);
        support.ref_number_po_im_with_amount.push(getObjData.label + ' ' + pay_against_data.amount_py[i]);
        support.po_item.push(getObjData.item_name);
        return true;
      })
      support.ref_number_po_im = support.ref_number_po_im.join(',');
      support.ref_number_po_im_with_amount = support.ref_number_po_im_with_amount.join(',');
      support.po_item = support.po_item.join(',');
    }//End if condition

    // console.log(rec_against_data);
    // console.log(pay_against_data);
    // console.log(support);
    values.support = JSON.stringify(support);

    // console.log(values);
    // return false;
    this.setState({ postLoader: true });
    HTTP('post', '/receiptVoucher/post/', values).then(res => {
      this.setState({ postLoader: false, confirmPost: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      this.formRef.current.resetFields();
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/receiptVoucherLog`);
      } else {
        //console.log(res);
        let new_tr_code = res.new_tr_code.tr_code;
        let selectedDate = this.state.formValues.re_date;
        let formValues = { 'tr_code_prefix': new_tr_code.split('-')[0], 'tr_code': new_tr_code, 'tr_code_edit_year': new_tr_code.split('-')[this.state.bp ? 3 : 2], 're_date': this.props.stv.st.formSetting.re.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate }

        this.setState({ formValues: formValues }, () => {
          this.formRef.current.setFieldsValue({ tr_code: new_tr_code, re_date: SetDatePicker(this.state.formValues.re_date) });
          values.re_date = this.props.stv.st.formSetting.re.resetDateOnSubmit ? FormatDate(selectedDate) : FormatDate(this.state.formValues.re_date);
          //Update side Recent Entry Log
          values.received_from = GetObjectFromArr(values.received_from_ref_id, 'id', this.state.data.received_from).ac_name;
          values.amount = res.amount;
          values.amount_decimal = res.amount_decimal;
          if (res.rep_code) { values.tr_code = res.rep_code; }//If's it's cross entry
          this.setState({ getRecentData: ListServices.resetList(values, this.state.getRecentData) });
        });
      }//End if condition
    });
    // });
  }//End function


  getSOIMListByRERecFromAc = (recFromId, formDataForEditForm = false) => {
    //If this is Off from setting then skip this function
    if (!this.props.stv.st.dst.form.re.allowReceiptByRef) { return false; }
    this.setState({ rf: false })
    //If there is no any value just reset 'refBy_ref_id' field if it has previous value
    this.onChangeField('received_against', '');
    this.formRef.current.getFieldValue('received_against') && this.formRef.current.setFieldsValue({ 'received_against': '' });
    this.setState({ getSOIMListLoader: true });
    HTTP('get', '/receiptVoucher/get/getSOIMListByRERecFrom/buyerId/' + recFromId + '/recIds/' + (formDataForEditForm ? formDataForEditForm.rec_ids : '')).then(res => {
      this.setState({ getSOIMListLoader: false });
      if (!res) return false;
      //console.log(res);
      this.setState({ data: { ...this.state.data, ...res.data } }, () => {
        let d = this.state.data;
        //If there is any PO / IM available then show fields
        if ((d.so_number_list.length > 0) || (d.im_s_number_list.length > 0)) {
          this.setState({ rf: true }, () => {
            //If form open in Edit mod then set field values
            if (formDataForEditForm) {
              let fv = formDataForEditForm;
              //console.log(fv);
              this.formRef.current.setFieldsValue({ 'received_against': fv.received_against });
              this.onChangeField('received_against', fv.received_against);
            }//End if condition
          });
        }//End if condition

      })
    });
  }//End function

  getPOIMListByRERecInAc = (paidToId, formDataForEditForm = false) => {
    //If this is Off from setting then skip this function
    if (!this.props.stv.st.dst.form.py.allowPaymentByRef) { return false; }
    this.setState({ pt: false })
    //If there is no any value just reset 'refBy_ref_id' field if it has previous value
    this.onChangeField('pay_against', '');
    this.formRef.current.getFieldValue('pay_against') && this.formRef.current.setFieldsValue({ 'pay_against': '' });
    //If there is bank account is selected then avoid api call
    let k = GetObjectFromArr(paidToId, 'id', this.state.data.received_in).ac_category_ref_id;
    if (!paidToId || !k || k === '5') { return false; }//End if condition
    this.setState({ getPOIMListLoader: true });
    HTTP('get', '/receiptVoucher/get/getPOIMListByRERecIn/sellerId/' + paidToId + '/payIds/' + (formDataForEditForm ? formDataForEditForm.pay_ids : '')).then(res => {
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

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    })
  }//End function

  getRecentEntries = () => {
    this.setState({ getRecentDataLoader: false });
    HTTP('get', '/receiptVoucher/get/recentEntries').then(res => {
      this.setState({ getRecentDataLoader: false });
      if (!res) return false;
      this.setState({ getRecentData: res.data });
    });
  }//End function

  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const fv = this.state.formValues;
    const data = this.state.data;
    const ocf = this.onChangeField;
    const columns = [
      {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '22%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        render: (text, row) => row.rep_code ? row.rep_code : row.tr_code
      },
      {
        title: 'Date',
        dataIndex: 're_date',
        width: '20%',
        sorter: (a, b) => a.re_date.localeCompare(b.re_date),
      }, {
        title: 'Received From',
        dataIndex: 'received_from',
        width: '40%',
        sorter: (a, b) => a.received_from.localeCompare(b.received_from),
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '18%',
        align: 'right',
        sorter: (a, b) => a.amount - b.amount
        // render: (text) => FormatNumber(text, true)

      }];
    return (
      <div>
        <PageTitle
          titleIcon="las la-caret-square-left"
          titleSpan="Receipt Voucher"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-retweet', label: 'Vouchers' },
            { iconLas: 'las la-money-bill-alt', label: 'Receipt' },
            { iconLas: 'las la-caret-square-left', label: 'Receipt Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/receiptVoucherLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Receipt Log</Button>
            </div>
          }
        />
        <Row gutter={window.rowGutter}>
          <Col lg={12} md={24} sm={24} xs={24}>
            <div className="container">
              <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">

                <ScreenLoader active={st.getLoader}>

                  <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
                  <Row gutter={window.rowGutter}>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      <FormRefNumber label="Tr Code" name="tr_code" placeholder="Please type Tr Code" value={fv.tr_code}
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
                    {/* <Col lg={8} md={8} sm={0} xs={24}></Col> */}
                    <Col lg={8} md={8} sm={12} xs={24}>
                      <AntInput label="Date" type="datepicker" disabledNextDate name="re_date" placeholder="Please select date" value={fv.re_date} onChange={(e) => ocf('re_date', e)} />
                    </Col>
                  </Row>
                  <hr className="hr-1 m-t-5 m-b-15" />

                  <Row gutter={window.rowGutter}>
                    <Col lg={8} md={8} sm={12} xs={24}>
                      <AntInput type="select" label="Received From" name="received_from_ref_id" options={data.received_from} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('received_from_ref_id', e); this.getSOIMListByRERecFromAc(e); }} loading={st.getSOIMListLoader} />
                    </Col>
                    {st.rf &&
                      <Col lg={8} md={8} sm={12} xs={24}>
                        <AntInput type="select" label="Received Against" name="received_against" options={data.rec_against_ref_list} filter={true} onChange={(e) => { ocf('received_against', e) }} noRequired={true} />
                      </Col>
                    }

                    {(fv.received_against && st.rf) &&
                      <Col lg={24} md={24} sm={24} xs={24}>
                        <div className="inner-multi-container">
                          <MultipleReceivedAgainst
                            data={{ label_name: GetObjectFromArr(fv.received_against, 'value', data.rec_against_ref_list).label, so_im_list: (fv.received_against === '38' ? data.so_number_list : data.im_s_number_list) }}
                            fp={fp} onChange={(e) => ocf('rec_against_data', e)} totalAmount={(e) => this.setState({ soTotalAmount: e })} formValues={fv} multifields={true}
                            allowLedger={this.props.stv.st.dst.form.re.allowSOAmount}
                          />
                        </div>
                      </Col>
                    }

                    <Col lg={8} md={8} sm={12} xs={24}>
                      <AntInput type="select" label="Received In / Paid To" name="received_in_ref_id" options={data.received_in} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('received_in_ref_id', e); this.getPOIMListByRERecInAc(e) }} loading={st.getPOIMListLoader} />
                    </Col>

                    {st.pt &&
                      <Col lg={8} md={8} sm={12} xs={24}>
                        <AntInput type="select" label="Pay Against" name="pay_against" options={data.pay_against_ref_list} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { ocf('pay_against', e) }} noRequired={(fv.posted_date && !fv.to) ? false : true} />
                      </Col>
                    }

                    {(fv.pay_against && st.pt) &&
                      <Col lg={24} md={24} sm={24} xs={24}>
                        <div className="inner-multi-container">
                          <MultiplePayAgainst
                            data={{ label_name: GetObjectFromArr(fv.pay_against, 'value', data.pay_against_ref_list).label, po_im_list: (fv.pay_against === '11' ? data.po_number_list : data.im_s_number_list) }}
                            fp={fp} onChange={(e) => ocf('pay_against_data', e)} totalAmount={(e) => this.setState({ poTotalAmount: e })} formValues={fv} multifields={true}
                            allowLedger={this.props.stv.st.dst.form.py.allowPOAmount}
                          />
                        </div>
                      </Col>
                    }

                    {(!fv.received_against && !fv.pay_against) &&
                      <Col lg={8} md={8} sm={12} xs={24}>
                        <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" name="amount" placeholder="e.g. 15000" onChange={(e) => ocf('amount', e)} disabled={fv.received_against} noRequired={fv.received_against} />
                      </Col>
                    }

                    <Col lg={(st.rf || st.pt) ? (fv.pay_against ? 24 : ((fv.received_against && !fv.pay_against) ? (st.pt ? 8 : 16) : (st.rf && st.pt ? 8 : 16))) : 24} md={st.rf ? (st.pt ? (fv.pay_against ? 24 : 8) : 16) : (st.pt ? (fv.pay_against ? 24 : 16) : 24)} sm={12} xs={24}>
                      <AntInput label="Remarks" name="remarks" onChange={(e) => ocf('remarks', e)} noRequired={true} />
                    </Col>
                  </Row>

                  <hr className="hr-1" /><br />
                  <div className="flex-r-m">
                    {/* {fv.received_against} - {fv.pay_against} | {st.poTotalAmount} - {st.soTotalAmount} */}
                    {((fv.received_against && fv.pay_against) && (st.poTotalAmount > st.soTotalAmount)) && <em className="fs-12 danger-color">Paying more then received amount &nbsp;</em>}
                    <Button size="large" type="primary" htmlType="submit" disabled={
                      st.getSOIMListLoader || st.getPOIMListLoader ||
                      ((fv.received_against && fv.pay_against) && (st.poTotalAmount > st.soTotalAmount))
                    } loading={st.postLoader}>{this.props.match.params.id ? 'Update' : 'Submit'}</Button>
                  </div>
                </ScreenLoader>
              </Form>

            </div>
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
    this.setState({ getLoader: true });
    let id = this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '';
    HTTP('get', '/receiptVoucher/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      //console.log(id, res.formValues);
      if (id && res.formValues) {
        let fv = res.formValues;
        res.data.id = id;
        fv.rec_against_data && (fv.rec_against_data = JSON.parse(fv.rec_against_data));
        fv.pay_against_data && (fv.pay_against_data = JSON.parse(fv.pay_against_data));
        formValues = { ...formValues, 'tr_code_prefix': res.formValues.tr_code.split('-')[0], 'tr_code': res.formValues.tr_code, 'tr_code_edit_year': res.formValues.tr_code.split('-')[this.state.bp ? 3 : 2] }

        let formObj = {
          'user_br_ref_id': formValues.user_br_ref_id,
          'received_from_ref_id': formValues.received_from_ref_id,
          'received_in_ref_id': formValues.received_in_ref_id,
          'amount': formValues.amount,
          'remarks': formValues.remarks
        };

        this.setState({ data: res.data }, () => {
          this.getSOIMListByRERecFromAc(formValues.received_from_ref_id, formValues);
          this.getPOIMListByRERecInAc(formValues.received_in_ref_id, formValues);
        });


        if (formValues.received_against) {
          this.setState({ soTotalAmount: singleObjSum(formValues.rec_against_data.amount_re) })
        }//End if condtion
        if (formValues.pay_against) {
          this.setState({ poTotalAmount: singleObjSum(formValues.pay_against_data.amount_py) })
        }//End if condtion


        this.formRef.current.setFieldsValue(formObj);

      } else {
        formValues = { 're_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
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
        this.formRef.current.setFieldsValue({ tr_code: formValues.tr_code, re_date: SetDatePicker(formValues.re_date) });
      });
      //console.log(res);
    });
    !window.webviewMobile && this.getRecentEntries();
  }//End componentDidMount

}//End class

export default connect(StoreGet)(ReceiptForm);