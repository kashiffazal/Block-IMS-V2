import React, { Component } from 'react';
import { Tooltip, Popconfirm } from 'antd';
import DataTable from '../../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, DeleteRowFromList, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../../services';
import ScreenLoader from '../../../../../externalComponents/screen-loader';

class EXListGroupPartial extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      getLoader: false,
      loader: {},
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor

  setGroupAsComplete = (row) => {
    let loader = this.state.loader;
    loader[row.id] = true;
    this.setState({ loader });
    HTTP('get', '/expenseVoucher/post/setGroupStatusAsComplete/' + row.id).then(res => {
      //console.log(res);
      loader[row.id] = true;
      this.setState({ loader });
      if (!res) { return false; }
      this.setState({ listData: DeleteRowFromList(this.state.listData, row.id) });
      this.props.newData(row);
    });
  }//End function

  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.ex : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'ex_date',
        width: '9%',
        sorter: SortableDateInTableData('ex_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ex_date', st.filterIndividualColArr)
      }, {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '11%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_code', st.filterIndividualColArr)
      }, {
        title: 'Ref No.',
        dataIndex: 'ref_no',
        width: '11%',
        sorter: (a, b) => a.ref_no.localeCompare(b.ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ref_no', st.filterIndividualColArr)
      }, {
        title: 'Paid To',
        dataIndex: 'paid_to',
        width: '23%',
        sorter: (a, b) => a.paid_to.localeCompare(b.paid_to),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'paid_to', st.filterIndividualColArr)
      }, {
        title: 'Paid From',
        dataIndex: 'paid_from',
        width: '20%',
        sorter: (a, b) => a.paid_from.localeCompare(b.paid_from),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'paid_from', st.filterIndividualColArr)
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '8%',
        align: 'right',
        // sorter: (a, b) => a.amount.localeCompare(b.amount),
        sorter: (a, b) => a.amount - b.amount,
        ...TableColumnFilter(ust.tableIndividualColFilter, 'amount', st.filterIndividualColArr)
        // render: (text) => FormatNumber(text, true)
      }, {
        title: 'Action',
        align: 'center',
        width: '13%',
        render: (record, row) =>
          <div className="text-center">
            <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() => this.props.viewDetails(row)}><i className="fs-18 las la-table link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='Edit' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() =>
                SaveArrLocalStorage(row.id, 'expenseVoucherForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() => this.props.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
            </Tooltip>
            <span style={{ position: 'relative', top: '-3px' }}>&nbsp;|&nbsp;</span>
            <Tooltip placement="left" title='Set as Complete' mouseEnterDelay={0.5}>
              <Popconfirm placement="topRight" title={'Are you sure to set status as Complete?'} onConfirm={() => this.setGroupAsComplete(row)} okText="Yes" cancelText="No">
                <button className="btnToLink"><i className="fs-18 las la-check-circle success-color" /></button>
              </Popconfirm>
            </Tooltip>
          </div>
      }];
    return (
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
            { label: 'Date', value: 'ex_date' },
            { label: 'Tr Code', value: 'tr_code' },
            { label: 'Ref No', value: 'ref_no' },
            { label: 'Paid To', value: 'paid_to' },
            { label: 'Paid From', value: 'paid_from' },
            { label: 'Amount', value: 'amount' }
          ]}
        />
      </ScreenLoader>
    );//End return
  }//End render
  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/expenseVoucher/get/getList/formTransType/group/groupStatus/partial').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.props.setCount(res.formTypeCountArr);
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End componentDidMount
}//End class

export default EXListGroupPartial;