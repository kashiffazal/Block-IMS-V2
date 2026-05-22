import React, { Component } from 'react';
import { Row, Col, Form, Button, notification, Spin } from 'antd';
// import moment from "moment";
import PageTitle from '../../mutual/pageTitle';
import { AntInput } from '../../../externalComponents/antd-fields';
import { HTTP, LoadArrLocalStorage, GetCurrentDate, GetObjectFromArr, SetDatePicker } from '../../../services';
import Tbody from './partials/tbody';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import FormRefNumber from '../../mutual/formRefNo';
import './styles.less';

class GJForm extends Component {
  constructor(props) {
    super(props)
    this.state = { data: {}, editId: false, loader: false, getLoader: false, getUpdateLoader: false, gjRefData: {} }
    this.Tbody = React.createRef();//Create ref of child Tbody component
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // console.log(values);
    let total = this.Tbody.current.state.showTotal;
    if (total.debit === '0.00' && total.credit === '0.00') {
      notification['error']({ message: 'Invalid Input', description: 'Please add data', duration: 5 });
      return false;
    }//End if condition
    if (total.debit !== total.credit) {
      notification['error']({ message: 'Invalid Input', description: 'Debit and Credit are not equal', duration: 5 });
      return false;
    }//End if condition
    //Avoid empty fields
    let row = this.Tbody.current.state.row;
    let debitName = [];
    let creditName = [];
    for (var i = 0; i < row.length; i++) {
      if (!values['account_title' + row[i]]) {
        delete values['account_title' + row[i]];
        delete values['debit' + row[i]];
        delete values['credit' + row[i]];
        delete values['description' + row[i]];
        delete values['id' + row[i]];
      } else {
        //Make variables for narration
        if (values['debit' + row[i]]) {
          debitName.push(GetObjectFromArr(values['account_title' + row[i]], 'id', this.state.data.coa_list).ac_name);
        } else {
          creditName.push(GetObjectFromArr(values['account_title' + row[i]], 'id', this.state.data.coa_list).ac_name);
        }//End if condition
        // values['account_title_name' + row[i]] = GetObjectFromArr(values['account_title' + row[i]], 'id', this.state.coaList).ac_name;
      }//End if condition
    }//End if condition
    values.debit_name = debitName.join(',');
    values.credit_name = creditName.join(',');

    values.amount = total.debit;//Set amount in DB
    values.rowNames = row.join();//For get field name at server logic
    values.deletedRowIds = this.Tbody.current.state.storeDeletedRowsId.join();//Delete records from DB by ids
    values.data = JSON.stringify(this.state.gjRefData);
    this.setState({ loader: true });
    // console.log(values);
    HTTP('post', '/generalJournal/post/post_entry', values).then(res => {
      // console.log(res);
      this.setState({ loader: false });
      if (!res) return false;
      if (res.update) {
        this.props.history.push(`/${window.urlpk}/generalJournalLog`);
      } else {
        this.formRef.current.resetFields();
        // this.setState({ edit_gj_ref_no: res.data.gj_ref_no }, () => {
        this.formRef.current.setFieldsValue({
          voucher_no: res.data.voucher_no,
          gj_ref_no: res.data.gj_ref_no.gj_ref_no,
          gj_date: this.props.stv.st.formSetting.gj.resetDateOnSubmit ? SetDatePicker(GetCurrentDate('DD-MM-YYYY')) : SetDatePicker(values.gj_date)
        });
        this.setState({
          gjRefData: {
            'gj_ref_no_prifix': res.data.gj_ref_no.gj_ref_no.split('-')[0],
            'gj_ref_no': res.data.gj_ref_no.gj_ref_no,
            'gj_ref_no_edit_year': res.data.gj_ref_no.gj_ref_no.split('-')[2]
          }
        });
        this.Tbody.current.unSelectRow();
        this.Tbody.current.resetShowTotal();
      }//End if condition
      //console.log(res);
    });
  }//End function

  validate = (e) => {
    let k = Object.keys(e.errorFields);
    k.forEach((i, a) => {
      var rowCount = '';
      var name = '';
      var f = e.errorFields[i].name[0].split('account_title');
      if (f[1]) { rowCount = parseInt(f[1]) + 1; name = 'Account Title'; }
      // f = e.errorFields[i].name[0].split('debit');
      // if (f[1]) { rowCount = parseInt(f[1]) + 1; name = 'Debit'; }
      // f = e.errorFields[i].name[0].split('credit');
      // if (f[1]) { rowCount = parseInt(f[1]) + 1; name = 'Credit'; }
      f = e.errorFields[i].name[0].split('description');
      if (f[1]) { rowCount = parseInt(f[1]) + 1; name = 'Description'; }
      k[a] = name + ' from Row # ' + rowCount + ' is required.';
    });
    notification['error']({ message: 'Invalid Input', description: <span>{k.map((i, a) => <span key={a}>{i}<br /></span>)}</span>, duration: 10 });
    return false;
  }//End if condition

  // edit_ref = (closeEdit = false) => {
  //   this.setState({ edit_ref_no: (closeEdit ? false : !this.state.edit_ref_no) }, () => {
  //     if (this.state.edit_ref_no) {
  //       let edit_gj_ref_no = this.state.edit_gj_ref_no.split('-')[1];
  //       this.formRef.current.setFieldsValue({ gj_ref_no_edit: edit_gj_ref_no, gj_ref_no_edit_year: this.state.edit_ref_no_years[0].value });
  //     } else {
  //       this.formRef.current.setFieldsValue({ gj_ref_no: this.state.edit_gj_ref_no });
  //     }//End if condition
  //   });
  // }//End function

  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const singleCompany = ((st.data.company_list && st.data.company_list.length) > 1 ? false : true);
    return (
      <div>
        <PageTitle
          titleIcon="las la-file-signature"
          titleSpan="General Journal"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-book-open', label: 'GJ Entries' },
            { iconLas: 'las la-file-signature', label: 'General Journal Form' }
          ]}
        />
        <div className="container">

          <div className="form-rows-container">
            <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} onFinishFailed={this.validate}>
              <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
              <Row gutter={10} onClick={() => this.Tbody.current.unSelectRow()}>
                <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                  <AntInput label="Voucher No" name="voucher_no" feedback={st.getLoader ? "validating" : false} disabled={true} />
                </Col>
                <Col lg={8} md={6} sm={12} xs={24} className="p-b-10">

                  <FormRefNumber label="GJ Ref No" name="gj_ref_no" placeholder="Please type GJ Ref No"
                    data={st.data.gj_ref_no}
                    onChange={(e) => this.setState({ gjRefData: { ...st.gjRefData, 'gj_ref_no': `${st.gjRefData.gj_ref_no_prifix}-${e}-${st.gjRefData.gj_ref_no_edit_year}` } }, () => {
                      this.formRef.current.setFieldsValue({ gj_ref_no: st.gjRefData.gj_ref_no })
                    })}
                    onYearChange={(e) => this.setState({ gjRefData: { ...st.gjRefData, 'gj_ref_no_edit_year': e } })}
                    closeEditTrigger={st.loader}
                    formProps={fp}
                  //disableEdit={st.data.partialReceived}
                  />

                  {/* -{JSON.stringify(st.gjRefData)}- */}
                  {/* <hr /> */}
                  {/* -{JSON.stringify(st.data.gj_ref_no)}- */}


                  {/* <button className="btnToLink editRefBtn link" type="button" onClick={() => this.edit_ref()} disabled={st.getLoader || st.getUpdateLoader}><i className={`las la-${st.edit_ref_no ? 'check-square' : 'pen'}`} /> Edit Ref No</button>
                  {st.edit_ref_no ?
                    <AntInput className="joint_field" label="GJ Ref No" addonBefore="GJ" addonAfter={
                      <AntInput name="gj_ref_no_edit_year" type="select"  style={{ width: '70px', paddingTop: '5px' }} options={st.edit_ref_no_years} mode={true} />
                    } name="gj_ref_no_edit"  />
                    :
                    <AntInput label="GJ Ref No" name="gj_ref_no"  placeholder="Journal Reference Number" feedback={st.getLoader ? "validating" : false} disabled={!st.edit_ref_no} />
                  } */}
                </Col>
                {/* <Col lg={(st.data.company_list && !singleCompany) ? 4 : 8} md={0} sm={0} xs={0}></Col> */}
                <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                  <AntInput label="Date" type="datepicker" disabledNextDate name="gj_date" disabled={st.getUpdateLoader} />
                </Col>
                {(st.data.company_list && !singleCompany) &&
                  <Col lg={4} md={6} sm={12} xs={24} className="p-b-10">
                    <AntInput type="select" label="Select Company" name="company_ref_id" options={st.data.company_list} setValueLabel={['id', 'company_name']} filter={true} noRequired={true} />
                  </Col>
                }
                <Col lg={4} md={6} sm={12} xs={24}>
                  <AntInput label={<span>Entry Name <span className="fs-11">(Optional)</span></span>} name="entry_name" placeholder="Enter Text" onKeyDown={(e) => this.Tbody.current.selectRowNext((e.which || e.keyCode), false, 0, true)} noRequired={true} disabled={st.getUpdateLoader} />
                </Col>
              </Row>
              <hr className="hr p-b-10" />
              <Spin spinning={st.getUpdateLoader} tip="Loading data, Please wait...">
                <table border="0">
                  <thead onClick={() => this.Tbody.current.unSelectRow()}>
                    <tr>
                      <th className="text-right">#</th>
                      <th>Account</th>
                      <th className="text-right">Debit</th>
                      <th className="text-right">Credit</th>
                      <th >Description</th>
                      <th>-</th>
                    </tr>
                  </thead>
                  <Tbody fp={fp} ref={this.Tbody} coaList={st.data.coa_list} />
                </table>
              </Spin>
              <hr className="hr-1 m-t-20 m-b-20" />
              <div className="text-right" onClick={() => this.Tbody.current.unSelectRow()}>
                <Button size="large" type="primary" htmlType="submit" loading={st.loader} disabled={st.getLoader || st.getUpdateLoader}>
                  {st.editId ? 'Update Entry' : 'Add Entry'}
                </Button>
              </div>

            </Form>
          </div>
        </div>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    if (this.props.match.params.id) {
      let id = LoadArrLocalStorage(this.props.match.params.id);
      this.setState({ getUpdateLoader: true, editId: id });
      HTTP('get', '/generalJournal/get/get_data_for_update/id/' + id).then(res => {
        this.setState({ getLoader: false, getUpdateLoader: false });
        if (!res) return false;
        // console.log({ ...res.data, gj_ref_no : res.gj_ref_no });
        let data = res.data;
        // let gj_ref_no = res.data.gj_ref_no.gj_ref_no;
        this.setState({
          data: { ...res.data, gj_ref_no: res.gj_ref_no },
          gjRefData: {
            'gj_ref_no_prifix': res.gj_ref_no_prifix,
            'gj_ref_no': data.gj_ref_no,
            'gj_ref_no_edit_year': res.gj_ref_no_edit_year
          }
        }, () => {
          // console.log(data);
          this.Tbody.current.fillFieldsForEdit(res.entries_length, { ...data, gj_date: SetDatePicker(data.gj_date) });
        });
      });
    } else {
      HTTP('get', '/generalJournal/get/get_last_journal_number').then(res => {
        this.setState({ getLoader: false });
        if (!res) return false;
        let gj_ref_no = res.data.gj_ref_no.gj_ref_no;
        this.setState({
          data: res.data,
          gjRefData: {
            'gj_ref_no_prifix': gj_ref_no.split('-')[0],
            'gj_ref_no': gj_ref_no,
            'gj_ref_no_edit_year': gj_ref_no.split('-')[2]
          }
        }, () => {
          let gj_ref_no = res.data.gj_ref_no.gj_ref_no;
          this.formRef.current.setFieldsValue({ voucher_no: res.data.voucher_no, gj_ref_no: gj_ref_no, gj_date: SetDatePicker(GetCurrentDate('DD-MM-YYYY')) });
        });
      });
    }//End if condition
  }//End componentDidMount
}//End class

export default connect(StoreGet)(GJForm);