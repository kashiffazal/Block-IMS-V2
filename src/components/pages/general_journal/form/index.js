import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Form, Row, Col, Button, notification } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import FormRefNumber from '../../mutual/formRefNo';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP, GetCurrentDate, LoadArrLocalStorage, setFormStateValues, isJSON, SetDatePicker, arrayUnique, arraySum } from '../../../services';
import MultipleGJRows from './partial/multiple_gj_row';

import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import './styles.less';

class GJForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      resetFormRefField: false,
      formValues: {},
      data: {},
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  Tbody = React.createRef();//Create ref of child Tbody component

  submitForm = (values) => {
    //@ Check Debit and Credit are exists or Equal or not 
    let total = this.Tbody.current.state.total;
    if (total.debit.length === 0 && total.credit.length === 0) {
      notification['error']({ message: 'Invalid Input', description: 'Please add data', duration: 5 });
      return false;
    }//End if condition
    if (arraySum(total.debit) !== arraySum(total.credit)) {
      notification['error']({ message: 'Invalid Input', description: 'Debit and Credit are not equal', duration: 5 });
      return false;
    }//End if condition

    this.setState({ postLoader: true });
    values = this.state.formValues;
    // console.log(values.support);
    if (values.gj_entry_data && !isJSON(values.gj_entry_data)) { values.gj_entry_data = JSON.stringify(values.gj_entry_data) }
    HTTP('post', '/generalJournal/post/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      values = { ...values };
      this.formRef.current.resetFields();
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/generalJournalLog`);
      } else {
        //console.log(res);
        let new_tr_code = res.new_tr_code.tr_code;
        let selectedDate = this.state.formValues.gj_date;
        let formValues = { 'tr_code_prefix': new_tr_code.split('-')[0], 'tr_code': new_tr_code, 'tr_code_edit_year': new_tr_code.split('-')[this.state.bp ? 3 : 2], 'gj_date': this.props.stv.st.formSetting.gj.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate }
        this.setState({ formValues: formValues }, () => {
          this.formRef.current.setFieldsValue({
            voucher_no: res.new_voucher_no,
            tr_code: res.new_tr_code.tr_code,
            gj_date: SetDatePicker(this.state.formValues.gj_date)
          })
        });
        this.Tbody.current.unSelectRow();
        this.Tbody.current.resetShowTotal();
      }//End if condition
    });
    // });
  }//End function

  validate = (e) => {
    let k = Object.keys(e.errorFields);
    k.forEach((i, a) => {
      var rowCount = '';
      var name = '';
      var f = e.errorFields[i].name[0].split('account_title');
      if (f[1]) { rowCount = parseInt(f[1].replace('%', '')); name = 'Account Title'; }
      f = e.errorFields[i].name[0].split('debit');
      if (f[1]) { rowCount = parseInt(f[1].replace('%', '')); name = 'Debit/Credit'; }
      f = e.errorFields[i].name[0].split('credit');
      if (f[1]) { rowCount = parseInt(f[1].replace('%', '')); name = 'Debit/Credit'; }
      f = e.errorFields[i].name[0].split('description');
      if (f[1]) { rowCount = parseInt(f[1].replace('%', '')); name = 'Description'; }
      k[a] = name + ' from Row # ' + rowCount + ' is required.';
    });
    k = arrayUnique(k);
    notification['error']({ message: 'Invalid Input', description: <span>{k.map((i, a) => <span key={a}>{i}<br /></span>)}</span>, duration: 10 });
    return false;
  }//End if condition

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    })
  }//End function

  getData = (id) => {
    this.setState({ getLoader: true });
    HTTP('get', '/generalJournal/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      if (id && res.formValues) {
        // console.log(res.formValues);
        let fv = res.formValues;
        res.data.id = id;//For Update in DB
        fv.gj_entry_data && (fv.gj_entry_data = JSON.parse(fv.gj_entry_data));
        formValues = { ...formValues, 'tr_code_prefix': res.formValues.tr_code.split('-')[0], 'tr_code': res.formValues.tr_code, 'tr_code_edit_year': res.formValues.tr_code.split('-')[this.state.bp ? 3 : 2] }
      } else {
        formValues = { 'gj_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set SO Number Essentials
        let tr_code = res.data.tr_code.tr_code;
        let voucher_no = res.data.voucher_no;
        formValues = {
          ...formValues,
          'voucher_no': voucher_no,
          'tr_code_prefix': tr_code.split('-')[0],
          'tr_code': tr_code,
          'tr_code_edit_year': tr_code.split('-')[this.state.bp ? 3 : 2]
        }//End formValues
      }//End if condition
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({
          voucher_no: formValues.voucher_no,
          tr_code: formValues.tr_code,
          gj_date: SetDatePicker(formValues.gj_date),
          company_ref_id : formValues.company_ref_id,
          entry_name: formValues.entry_name,
        });
      });
      //console.log(formValues);
    });
  }//End function

  render() {
    const fp = this.formRef.current;
    const st = this.state;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const singleCompany = ((st.data.company_list && st.data.company_list.length) > 1 ? false : true);
    const isSingleCompany = (st.data.company_list && !singleCompany);
    return (
      <div>
        <PageTitle
          titleIcon="las la-file-signature"
          titleSpan=" General Journal"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-book-open', label: 'GJ Entries' },
            { iconLas: 'las la-file-signature', label: 'General Journal Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/generalJournalLog')}><i className="fs-18 las la-th-list pos-relative top-1" /> &nbsp;Go to All GJ Logs</Button>
            </div>
          }
        />
        <div className="container form-rows-container">
          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} onFinishFailed={this.validate} autoComplete="off">
            <ScreenLoader active={st.getLoader}>
              <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
              <Row gutter={10} onClick={() => this.Tbody.current.unSelectRow()}>
                <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                  <AntInput label="Voucher No" name="voucher_no" feedback={st.getLoader ? "validating" : false} disabled={true} />
                </Col>
                <Col lg={8} md={6} sm={12} xs={24} className="p-b-10">
                  <FormRefNumber label="GJ Ref No" name="tr_code" placeholder="GJ Ref No"
                    data={st.data.tr_code}
                    onChange={(e) => ocf('tr_code', e)}
                    onYearChange={(e) => ocf('tr_code_edit_year', e)}
                    closeEditTrigger={st.resetFormRefField}
                    formProps={fp}
                    //disableEdit={st.data.partialReceived}
                    onChangeBranch={(GJRefNo, branchId) => {
                      this.setState({ formValues: { ...st.formValues, tr_code: GJRefNo } });
                      ocf('user_br_ref_id', branchId);
                    }}
                  />
                </Col>
                <Col lg={isSingleCompany ? 0 : 4} md={0} sm={0} xs={0}></Col>
                <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                  <AntInput label="Date" type="datepicker" disabledNextDate name="gj_date" disabled={st.getUpdateLoader} onChange={(e) => ocf('gj_date', e)} />
                </Col>
                {isSingleCompany &&
                  <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                    <AntInput type="select" label="Select Company" name="company_ref_id" options={st.data.company_list} setValueLabel={['id', 'company_name']} filter={true} noRequired={true} onChange={(e) => ocf('company_ref_id', e)} />
                  </Col>
                }
                <Col lg={4} md={6} sm={12} xs={24}>
                  <AntInput label={<span>Entry Name <span className="fs-11">(Optional)</span></span>} name="entry_name" placeholder="Enter Text" onKeyDown={(e) => this.Tbody.current.selectRowNext(e.code, false, 0, true)} noRequired={true} disabled={st.getUpdateLoader} onChange={(e) => ocf('entry_name', e)} />
                </Col>
              </Row>
              <hr className="hr-1 m-t-5 m-b-15" />

              <MultipleGJRows ref={this.Tbody} fp={fp} formValues={fv} coaList={st.data.coa_list} onChange={(e) => ocf('gj_entry_data', e)} />

              <hr className="hr-1 m-t-20 m-b-20" />
              <div className="text-right" onClick={() => this.Tbody.current.unSelectRow()}>
                <Button size="large" type="primary" htmlType="submit" loading={st.postLoader}>
                  {this.props.match.params.id ? 'Update Entry' : 'Add Entry'}
                </Button>
              </div>


            </ScreenLoader>
          </Form>
        </div>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.getData(this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '');
  }//End componentDidMount
}//End class

export default connect(StoreGet)(GJForm);
