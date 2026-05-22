import React, { Component } from 'react';
import { Form, Button, Row, Col } from 'antd';
// import Fade from 'react-reveal/Fade';
import { AntInput } from '../../../externalComponents/antd-fields';
import { HTTP, GetObjectFromArr, setFormStateValues, SetDatePicker, GetCurrentDate, SortableDateInTableData } from '../../../services';
// import FormFilterModal from './formFilterModal';
import Export from './export';

import GeneralJournalReportingForm from './formPartials/general-journal';
import DataListReportingForm from './formPartials/data-list';
import AccountsLedgerReportingForm from './formPartials/accounts-ledger';
import TrialBalanceReportingForm from './formPartials/trial-balance';
import StockLedgerReportingForm from './formPartials/stock-ledger';

class Fields extends Component {
  constructor(props) {
    super(props);
    this.state = {
      postLoader: false,
      getLoader: false,
      dataOptions: [],
      entriesFrom: [],
      statusListDL: [],
      formValues: {},
      allData: {},
      fileName: false,
      reportResponseType: false,
      filePath: false,
      isDateRangeAllow: true,
    }//End state
  }//End constructor
  formRef = React.createRef();

  onChangeField = (fieldName, fieldValue) => {
    let newVal = setFormStateValues(this.state.formValues, fieldName, fieldValue);
    this.props.formData(newVal);
    this.setState({ formValues: newVal }, () => {
      //console.log(this.state.formValues);
    })
  }//End function

  submitForm = (values) => {
    this.props.postLoader(true);
    this.props.reportResponseType(false);
    this.props.data(false);
    this.setState({ postLoader: true });
    this.setState({ fileName: false, reportResponseType: false });
    if (this.state.formValues.filters) { values.filters = JSON.stringify(this.state.formValues.filters); }
    HTTP('post', '/reporting/post/', values).then(res => {
      // console.log(res);
      this.setState({ postLoader: false });
      this.props.postLoader(false);
      if (!res) { return false; }
      // console.log(res.data);
      this.setState({ fileName: res.fileName, reportResponseType: res.resType, filePath: res.filePath, allData: { ...res } });
      this.props.reportResponseType(res.resType);
      if (res.resType === 'pdf') {
        this.props.filePath(res.filePath);
      } else if (res.resType === 'ledger') {
        this.props.fileName(res.fileName);
        res.data.tableCol.forEach((item, key) => {
          if (item['dataIndex'] === 'debit_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.debit}</span> }
          if (item['dataIndex'] === 'credit_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.credit}</span> }
          if (item['dataIndex'] === 'in_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.in}</span> }
          if (item['dataIndex'] === 'out_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.out}</span> }
          if (item['dataIndex'] === 'balance_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.balance}</span> }
        });
        this.props.data(res.data);
      } else if (res.resType === 'stock_ledger' || res.resType === 'stock_ledger_all_purchase' || res.resType === 'stock_ledger_all_item' || res.resType === 'stock_ledger_all_variety' || res.resType === 'stock_ledger_all_origin' || res.resType === 'stock_ledger_all_godown' || res.resType === 'stock_ledger_all_lot' || res.resType === 'stock_ledger_all_on_account') {
        this.props.fileName(res.fileName);
        this.props.data(res.data);
      } else if (res.resType === 'trial_balance') {
        this.props.fileName(res.fileName);
        res.data.tableCol.forEach((item, key) => {
          if (item.sorter === 'string') { res.data.tableCol[key].sorter = (a, b) => a[item['dataIndex']].localeCompare(b[item['dataIndex']]); }
          if (item.sorter === 'number') {
            res.data.tableCol[key].sorter = (a, b) => a[item['dataIndex']] - b[item['dataIndex']];
            if (item['dataIndex'] === 'debit_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.debit}</span> }
            if (item['dataIndex'] === 'credit_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.credit}</span> }
            if (item['dataIndex'] === 'in_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.in}</span> }
            if (item['dataIndex'] === 'out_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.out}</span> }
            if (item['dataIndex'] === 'balance_notFormat') { res.data.tableCol[key].render = (record, row) => <span>{row.balance}</span> }
          }
        });
        this.props.data(res.data);
      } else {
        this.props.fileName(res.fileName);
        // console.log(res.tableData.column);
        res.tableData.column.forEach((item, key) => {
          if (item.sorter === 'string') { res.tableData.column[key].sorter = (a, b) => a[item['dataIndex']].localeCompare(b[item['dataIndex']]); }
          if (item.sorter === 'number') { res.tableData.column[key].sorter = (a, b) => a[item['dataIndex']] - b[item['dataIndex']]; }
          if (item.sorter === 'date') { res.tableData.column[key].sorter = SortableDateInTableData(item['dataIndex']); }
          if (item.sorter === 'amount') {
            res.tableData.column[key].sorter = res.tableData.column[key].sorter = (a, b) => a[item['dataIndex']] - b[item['dataIndex']];
            res.tableData.column[key].render = (text, row) => <span>{row[res.tableData.column[key].dataIndex + '_mod']}</span>
          }
        });

        res.tableData.otherDetails =
          'Type: ' + GetObjectFromArr(values.report_type, 'value', this.state.dataOptions.report_type).label +
          ((values.entries_from === '1' || values.entries_from === '3') ?
            (' | Status: ' + (values.status ? GetObjectFromArr(values.status, 'value', this.state.statusListDL).label : 'All'))
            : ''
          );
        // console.log(otherDetails);
        this.props.tableData(res.tableData);
      }//End if condition
    });
  }//End function

  setEntriesFrom = (e) => {
    this.formRef.current.setFieldsValue({ entries_from: '' });
    this.onChangeField('entries_from', '');
    this.setState({ entriesFrom: GetObjectFromArr(e, 'value', this.state.dataOptions.report_type).data })
  }//End function

  render() {
    // const fp = this.formRef.current;
    const st = this.state;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const dateLabelFrom = (fv.report_type === 'DL' && (fv.entries_from === '5')) ? "Inserted From" : "From Date";
    const dateLabelTo = (fv.report_type === 'DL' && (fv.entries_from === '5')) ? "Inserted To" : ((fv.report_type === 'TB' || (fv.report_type === 'LGS' && this.props.lgsAllPurchaseAcCondition)) ? "Till Date" : "To Date");
    // const doubleCol = (fv.report_type === 'LGS' && !fv.entries_from) ? true : false;
    const formCol = (this.props.doubleCol ? 12 : 24)
    // console.log(formCol);
    return (
      <div>
        <Form layout="vertical" ref={this.formRef} onFinish={this.submitForm} className="reportFormContainer form-style-1" autoComplete="off">
          <b className="rep_fr_heading"><i className="las la-chart-bar" />Report Customization</b>

          <AntInput type="select" label="Type" name="report_type" onChange={(e) => {

            this.setState({ formValues: {} }, () => {
              this.formRef.current.resetFields();
              this.formRef.current.setFieldsValue({ report_type: e });
              ocf('report_type', e);
              this.setEntriesFrom(e);
              (this.props.reportTypeByForm && this.props.reportTypeByForm(e));
              (e === 'TB') && this.formRef.current.setFieldsValue({ to_date: SetDatePicker(GetCurrentDate('DD-MM-YYYY')) });
            })
          }} options={st.dataOptions.report_type} filter={true} loading={st.getLoader} />

          {fv.report_type === 'GJ' && <GeneralJournalReportingForm ocf={ocf} entriesFrom={st.entriesFrom} />}
          {fv.report_type === 'DL' && <DataListReportingForm ocf={ocf} entriesFrom={st.entriesFrom} fv={fv} formRef={this.formRef} setStatusListDL={(e) => this.setState({ statusListDL: e })} />}
          {fv.report_type === 'LGA' && <AccountsLedgerReportingForm ocf={ocf} entriesFrom={st.entriesFrom} fv={fv} formRef={this.formRef} />}
          {fv.report_type === 'TB' && <TrialBalanceReportingForm ocf={ocf} />}
          {fv.report_type === 'LGS' && <StockLedgerReportingForm ocf={ocf} fv={fv} entriesFrom={st.entriesFrom} formRef={this.formRef} lgsAllPurchaseAcCondition={this.props.lgsAllPurchaseAcCondition} formData={this.props.formData} />}

          {st.isDateRangeAllow &&
            <Row gutter={window.rowGutterSmall}>
              {(fv.report_type !== 'TB' && !(fv.report_type === 'LGS' && this.props.lgsAllPurchaseAcCondition)) &&
                <Col lg={formCol} md={formCol} sm={formCol} xs={24}>
                  <AntInput label={dateLabelFrom} type="datepicker" disabledNextDate name="from_date" onChange={(e) => ocf('from_date', e)} placeholder="Please select date" noRequired={true} />
                </Col>
              }
              <Col lg={formCol} md={formCol} sm={formCol} xs={24}>
                <AntInput label={dateLabelTo} type="datepicker" disabledNextDate name="to_date" onChange={(e) => ocf('to_date', e)} placeholder="Please select date" noRequired={true} />
              </Col>
            </Row>
          }
          <Button className="w-full" htmlType="submit" type="primary" loading={st.postLoader}>Generate Report</Button>
        </Form>
        {
          (st.reportResponseType === 'pdf' || st.reportResponseType === 'ledger' || st.reportResponseType === 'stock_ledger' || st.reportResponseType === 'stock_ledger_all_purchase' || st.reportResponseType === 'stock_ledger_all_item' || st.reportResponseType === 'stock_ledger_all_variety' || st.reportResponseType === 'stock_ledger_all_origin' || st.reportResponseType === 'stock_ledger_all_godown' || st.reportResponseType === 'stock_ledger_all_lot' || st.reportResponseType === 'stock_ledger_all_on_account' || st.reportResponseType === 'trial_balance') &&
          <div className="reportFormContainer">
            <b className="rep_fr_heading"><i className="las la-file-alt" />Export {st.reportResponseType === 'ledger' ? 'Ledger' : 'Report'}</b>
            <Export
              reportResponseType={st.reportResponseType}
              fileName={st.fileName}
              filePath={st.filePath}
              otherData={st.allData}
            />
          </div>
        }

      </div>
    )//End return
  }//End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/reporting/get/reportDataOptions').then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      // console.log(res.data);
      this.setState({ dataOptions: res.data })
      this.formRef.current.setFieldsValue({ from_date: SetDatePicker(GetCurrentDate('DD-MM-YYYY')) });
    });
  }//End componentDidMount
}//End class
export default Fields;