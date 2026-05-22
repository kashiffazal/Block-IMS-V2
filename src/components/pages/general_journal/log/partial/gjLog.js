import React, { Component } from 'react';
import { Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, FormatDate, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewGJEntriesModal from './viewGJEntriesModal';
import '../styles.less';

class GJLog extends Component {
  constructor(props) {
    super(props)
    this.state = {
      loaderLog: false,
      listData: [],
      modalVisible: false,
      selectedVoucher: {},
      entryDetailId: '',
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    };
  }//End constructor

  getData = () => {
    this.setState({ loaderLog: true });
    HTTP('get', '/generalJournal/get/get_list/type/GJ').then(res => {
      //console.log(res);
      this.setState({ loaderLog: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End function

  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.gj : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '7%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'gj_date',
        width: '8%',
        sorter: SortableDateInTableData('gj_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_date', st.filterIndividualColArr),
        render: (text) => FormatDate(text)
      }, {
        title: 'Voucher #',
        dataIndex: 'voucher_no',
        width: '9%',
        sorter: (a, b) => a.voucher_no.localeCompare(b.voucher_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'voucher_no', st.filterIndividualColArr)
      }, {
        title: 'GJ No.',
        dataIndex: 'gj_ref_no',
        width: '9%',
        sorter: (a, b) => a.gj_ref_no.localeCompare(b.gj_ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_ref_no', st.filterIndividualColArr)
      }, {
        title: 'Entry Name',
        dataIndex: 'entry_name',
        width: '16%',
        sorter: (a, b) => a.entry_name.localeCompare(b.entry_name),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'entry_name', st.filterIndividualColArr)
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '10%',
        align: 'right',
        // sorter: (a, b) => a.amount.localeCompare(b.amount),
        sorter: (a, b) => a.amount - b.amount,
        ...TableColumnFilter(ust.tableIndividualColFilter, 'amount', st.filterIndividualColArr),
        // render: (text) => FormatNumber(text, true)
      }, {
        title: 'Inserted By',
        dataIndex: 'inserted_by',
        width: '16%',
        sorter: (a, b) => a.inserted_by.localeCompare(b.inserted_by),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'inserted_by', st.filterIndividualColArr)
      }, {
        title: 'Inserted Date Time',
        dataIndex: 'inserted_date',
        width: '16%',
        sorter: (a, b) => a.inserted_date.localeCompare(b.inserted_date),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'inserted_date', st.filterIndividualColArr)
      }, {
        title: 'Action',
        dataIndex: 'status',
        width: '9%',
        align: 'center',
        render: (record, row) =>
          <div className="menu-icon-container">
            <Tooltip placement="top" title='Edit GJ' mouseEnterDelay={0.5}>
              <button onClick={() => SaveArrLocalStorage(row.gj_ref_id, 'generalJournalForm')}><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='View GJ Entry' mouseEnterDelay={0.5}>
              <button onClick={() => this.setState({ selectedVoucher: row, entryDetailId: row.id, modalVisible: true })}><i className="fs-18 las la-book link-color" /></button>
            </Tooltip>
          </div>
      }];
    return (
      <ScreenLoader active={st.loaderLog}>
        <DataTable
          columns={columns}
          styleType={2}
          dataSource={st.listData}
          showSizeChanger={true}
          pagination={{ itemDetails: true, showOnSinglePage: true }}
          customFilter="true"
          customFilterLabel="Filter by"
          customFilterCol={[
            { label: 'Date', value: 'gj_date' },
            { label: 'Voucher No', value: 'voucher_no' },
            { label: 'GJ No', value: 'gj_ref_no' },
            { label: 'Entry Name', value: 'entry_name' },
            { label: 'Amount', value: 'amount' },
            { label: 'Inserted By', value: 'inserted_by' },
            { label: 'Inserted Date Time', value: 'inserted_date' }
          ]}
          label={<span><span className="fw-400">Journal</span> <strong>Entries</strong> <i className="las la-book-open pos-relative top-1"></i></span>}
          desc={'All Journal Entries are listed below'}
        />
        <ViewGJEntriesModal
          show={st.modalVisible}
          close={() => this.setState({ modalVisible: false })}
          id={st.entryDetailId}
          selectedVoucher={st.selectedVoucher}
          title="General Journal Entry"
        />
      </ScreenLoader>
    );//End return
  }//End render
  componentDidMount() { this.getData(); }//End componentDidMount
}//End class

export default GJLog;