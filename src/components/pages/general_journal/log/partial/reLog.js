import React, { Component } from 'react';
import { Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, FormatDate, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewREDetails from '../../../voucher/receipt_voucher/log/viewREDetails';
import ViewGJEntriesModal from './viewGJEntriesModal';
import '../styles.less';

class PYLog extends Component {
  constructor(props) {
    super(props)
    this.state = {
      loaderLog: false,
      listData: [],
      modalVisible: false,
      selectedVoucher: {},
      entryDetailId: '',
      //@ View Details
      visibleDetailModal: false,
      detailId: '',
      detailData: {},
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    };
  }//End constructor

  getData = () => {
    this.setState({ loaderLog: true });
    HTTP('get', '/generalJournal/get/get_list/type/RE').then(res => {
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
        width: '10%',
        sorter: SortableDateInTableData('gj_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_date', st.filterIndividualColArr),
        render: (text) => FormatDate(text)
      }, {
        title: 'Voucher #',
        dataIndex: 'voucher_no',
        width: '10%',
        sorter: (a, b) => a.voucher_no.localeCompare(b.voucher_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'voucher_no', st.filterIndividualColArr)
      }, {
        title: 'RE Number',
        dataIndex: 'gj_ref_no',
        width: '10%',
        sorter: (a, b) => a.gj_ref_no.localeCompare(b.gj_ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_ref_no', st.filterIndividualColArr)
      }, {
        title: 'REP Number',
        dataIndex: 'gj_cross_ref_no',
        width: '10%',
        sorter: (a, b) => a.gj_cross_ref_no.localeCompare(b.gj_cross_ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_cross_ref_no', st.filterIndividualColArr)
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '9%',
        align: 'right',
        // sorter: (a, b) => a.amount.localeCompare(b.amount),
        sorter: (a, b) => a.amount - b.amount,
        ...TableColumnFilter(ust.tableIndividualColFilter, 'amount', st.filterIndividualColArr),
        // render: (text) => FormatNumber(text, true)
      }, {
        title: 'Inserted By',
        dataIndex: 'inserted_by',
        width: '17%',
        sorter: (a, b) => a.inserted_by.localeCompare(b.inserted_by),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'inserted_by', st.filterIndividualColArr)
      }, {
        title: 'Insert Date Time',
        dataIndex: 'inserted_date',
        width: '17%',
        sorter: (a, b) => a.inserted_date.localeCompare(b.inserted_date),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'inserted_date', st.filterIndividualColArr)
      }, {
        title: 'Action',
        dataIndex: 'status',
        width: '10%',
        align: 'center',
        render: (record, row) =>
          <div className="menu-icon-container">
            <Tooltip placement="top" title='View RE/REP Details' mouseEnterDelay={0.5}>
              <button onClick={() => this.setState({ visibleDetailModal: true, detailId: row.re_ref_id, detailData: row })}><i className="fs-18 las la-table link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='Edit RE/REP' mouseEnterDelay={0.5}>
              <button onClick={() => SaveArrLocalStorage(row.re_ref_id, 'receiptVoucherForm')}><i className="fs-18 las la-edit link-color" /></button>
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
            { label: 'RE No', value: 'gj_ref_no' },
            { label: 'Entry Name', value: 'entry_name' },
            { label: 'Amount', value: 'amount' },
            { label: 'Insert By', value: 'inserted_by' },
            { label: 'Insert Date Time', value: 'inserted_date' }
          ]}
          label={<span><span className="fw-400">Receipt</span> <strong>Entries</strong> <i className="las la-money-bill-alt pos-relative top-2"></i></span>}
          desc={'All RE Entries are listed below'}
        />
        <ViewREDetails id={st.detailId} title="Receipt Details" show={st.visibleDetailModal} close={() => this.setState({ visibleDetailModal: false })} detailData={st.detailData} />
        <ViewGJEntriesModal
          show={st.modalVisible}
          close={() => this.setState({ modalVisible: false })}
          id={st.entryDetailId}
          selectedVoucher={st.selectedVoucher}
          title="Receipt Voucher Entry"
        />
      </ScreenLoader>
    );//End return
  }//End render
  componentDidMount() { this.getData(); }//End componentDidMount
}//End class

export default PYLog;