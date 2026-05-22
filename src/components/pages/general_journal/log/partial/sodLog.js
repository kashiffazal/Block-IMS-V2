import React, { Component } from 'react';
import { Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, FormatDate, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewDetailsSO from '../../../sale_order/viewDetails';
import ViewDetailsSOD from '../../../sale_order/viewDetailsSODelivered';
import InvoiceModal from '../../../sale_order/invoiceModal';
import ViewGJEntriesModal from './viewGJEntriesModal';
import '../styles.less';

class SORLog extends Component {
  constructor(props) {
    super(props)
    this.state = {
      loaderLog: false,
      listData: [],
      modalVisible: false,
      selectedVoucher: {},
      entryDetailId: '',
      //@ View Details
      detailData: {},
      detailSOId: '',
      visibleSODetailModal: false,
      detailSODId: '',
      visibleSODDetailModal: false,
      //@ Invoice State
      viewBillModal: false,
      idForInvoice: '',
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    };
  }//End constructor

  getData = () => {
    this.setState({ loaderLog: true });
    HTTP('get', '/generalJournal/get/get_list/type/SO').then(res => {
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
        title: 'SO Number',
        dataIndex: 'gj_ref_no',
        width: '9%',
        sorter: (a, b) => a.gj_ref_no.localeCompare(b.gj_ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'gj_ref_no', st.filterIndividualColArr)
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
        title: 'Insert Date Time',
        dataIndex: 'inserted_date',
        width: '16%',
        sorter: (a, b) => a.inserted_date.localeCompare(b.inserted_date),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'inserted_date', st.filterIndividualColArr)
      }, {
        title: 'Action',
        dataIndex: 'status',
        width: '24%',
        align: 'center',
        render: (record, row) =>
          <div className="menu-icon-container">
            <Tooltip placement="top" title='View SO Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visibleSODetailModal: true, detailSOId: row.so_ref_id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> SO</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='View SOD Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visibleSODDetailModal: true, detailSODId: row.sor_ref_id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> SOD</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='View SO Invoice' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ viewBillModal: true, idForInvoice: row.so_ref_id, detailData: row })}><span><i className="las la-file-invoice" /> Invoice</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='Edit SOD' mouseEnterDelay={0.5}>
              <button onClick={() => SaveArrLocalStorage({ id: row.so_ref_id, sor_id: row.sor_ref_id }, 'saleOrderDeliveryForm')}><i className="fs-18 las la-edit link-color" /></button>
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
            { label: 'SO No', value: 'gj_ref_no' },
            { label: 'Entry Name', value: 'entry_name' },
            { label: 'Amount', value: 'amount' },
            { label: 'Insert By', value: 'inserted_by' },
            { label: 'Insert Date Time', value: 'inserted_date' }
          ]}
          label={<span><span className="fw-400">SOD</span> <strong>Entries</strong> <i className="las la-truck pos-relative top-1"></i></span>}
          desc={'All SOD Entries are listed below'}
        />

        <ViewDetailsSO id={st.detailSOId} show={st.visibleSODetailModal} close={() => this.setState({ visibleSODetailModal: false })} detailData={st.detailData} />
        <ViewDetailsSOD id={st.detailSODId} show={st.visibleSODDetailModal} close={() => this.setState({ visibleSODDetailModal: false })} detailData={st.detailData} />
        <InvoiceModal id={st.idForInvoice} show={st.viewBillModal} close={() => this.setState({ viewBillModal: false })} soNumber={st.detailData.gj_ref_no} />

        <ViewGJEntriesModal
          show={st.modalVisible}
          close={() => this.setState({ modalVisible: false })}
          id={st.entryDetailId}
          selectedVoucher={st.selectedVoucher}
          title="Sale Delivery Entry"
        />
      </ScreenLoader>
    );//End return
  }//End render
  componentDidMount() { this.getData(); }//End componentDidMount
}//End class

export default SORLog;