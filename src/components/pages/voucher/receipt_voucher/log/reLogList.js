import React, { Component } from 'react';
import { withRouter } from "react-router";
import { Button, Modal, Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewREDetails from './viewREDetails';
import ViewGJEntryDetails from '../viewGJEntryDetails';
import ModalGeneral from '../../../mutual/modalGeneral';

class RELogList extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      getLoader: false,
      visibleDetailModal: false,
      detailId: '',
      visibleGJEntryModal: false,
      getDetailLoader: false,
      getGJLoader: false,
      detailData: {},
      GJData: {},
      GJOtherData: {},
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor


  viewGJEntry = (data) => {
    this.setState({ visibleGJEntryModal: true, getGJLoader: true, detailData: data });
    HTTP('get', '/receiptVoucher/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.re : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      }, {
        title: 'Date',
        dataIndex: 're_date',
        width: '10%',
        sorter: SortableDateInTableData('re_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 're_date', st.filterIndividualColArr)
      }, {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '10%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_code', st.filterIndividualColArr)
      }, {
        title: 'Received In',
        dataIndex: 'received_in',
        width: '15%',
        sorter: (a, b) => a.received_in.localeCompare(b.received_in),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'received_in', st.filterIndividualColArr)
      }, {
        title: 'Received From',
        dataIndex: 'received_from',
        width: '15%',
        sorter: (a, b) => a.received_from.localeCompare(b.received_from),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'received_from', st.filterIndividualColArr)
      }, {
        title: 'SO Number',
        dataIndex: 'so_number',
        width: '15%',
        sorter: (a, b) => a.so_number.localeCompare(b.so_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'so_number', st.filterIndividualColArr)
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
        title: 'Action',
        align: 'center',
        width: '10%',
        render: (record, row) =>
          <div className="menu-icon-container">
            <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
              <button onClick={() => this.setState({ visibleDetailModal: true, detailId: row.id, detailData: row })}><i className="fs-18 las la-table link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='Edit' mouseEnterDelay={0.5}>
              <button onClick={() =>
                SaveArrLocalStorage(row.id, 'receiptVoucherForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
              <button onClick={() => this.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
            </Tooltip>
          </div>
      }];
    // const st = this.state;
    return (
      <React.Fragment>
        <ScreenLoader active={st.getLoader}>
          <DataTable
            columns={columns}
            styleType={2}
            dataSource={st.listData}
            showSizeChanger={true}
            pagination={{ itemDetails: true, showOnSinglePage: true }}
            customFilter="true"
            customFilterLabel="Filter by"
            customFilterCol={[
              { label: 'Date', value: 'py_date' },
              { label: 'Tr Code', value: 'tr_code' },
              { label: 'Ref No', value: 'ref_no' },
              { label: 'Paid To', value: 'paid_to' },
              { label: 'Paid From', value: 'paid_from' },
              { label: 'SO Number', value: 'so_number' },
              { label: 'Amount', value: 'amount' }
            ]}
          />
        </ScreenLoader>

        <ViewREDetails id={st.detailId} title="Receipt Details" show={st.visibleDetailModal} close={() => this.setState({ visibleDetailModal: false })} detailData={st.detailData} />
        <ModalGeneral
          width={window.gjModalWidthSmall}
          show={st.visibleGJEntryModal}
          close={() => this.setState({ visibleGJEntryModal: false })}
          title="General Journal Entry"
          subTitle={st.detailData.tr_code}
          headerRightRender={
            <div className="text-right">
              <span className="title-right">Voucher No</span>
              <span className="sub-title-right">{st.GJData.data && st.GJData.data[0].voucher_no}</span>
            </div>
          }
          hideHeaderHr={true}
          loading={st.getGJLoader}
          render={<ViewGJEntryDetails data={st.GJData} otherData={st.GJOtherData} />} />

      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/receiptVoucher/get/getList').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End componentDidMount
}//End class

export default withRouter(RELogList);