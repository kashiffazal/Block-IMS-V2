import React, { Component } from 'react';
import { Tabs, Button, Tooltip } from 'antd';
import PageTitle from '../../../mutual/pageTitle';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
// import EXListAll from './partial/exListAll';
import EXListSingle from './partial/exListSingle';
import EXListMulti from './partial/exListMulti';
import EXListGroup from './partial/exListGroup';
import ViewEXDetails from './viewEXDetails';
import ViewGJEntryDetails from '../viewGJEntryDetails';
import ModalGeneral from '../../../mutual/modalGeneral';

const { TabPane } = Tabs;

class ExpenseLog extends Component {
  state = {
    getLoader: false,
    visibleDetailModal: false,
    visibleGJEntryModal: false,
    getDetailLoader: false,
    getGJLoader: false,
    detailData: {},
    GJData: {},
    GJOtherData: {},
    formTypeCountArr: {
      allCount: 0,
      singleCount: 0,
      multiCount: 0,
      groupCount: 0,
      groupCompleteCount: 0,
      groupPartialCount: 0
    },
    allowTabs: false,
    appSettings: {},//! App Default Settings,
    filterIndividualColArr: {},
  }//End state

  viewDetails = (row) => {
    this.setState({ visibleDetailModal: true, detailId: row.id, detailData: row })
  }//End function

  viewGJEntry = (data) => {
    this.setState({ visibleGJEntryModal: true, getGJLoader: true, detailData: data });
    HTTP('get', '/expenseVoucher/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  getExAll = (columns) => {
    return <ScreenLoader active={this.state.getLoader}>
      <DataTable
        columns={columns}
        styleType={2}
        dataSource={this.state.listData}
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
          { label: 'Amount', value: 'amount' },
          { label: 'Type', value: 'form_transaction_type' }
        ]}
      />
    </ScreenLoader>
  }//End function

  // //Detect form types (if all entries have 1 type then show one table but on multiple type show Tabs )
  // allowTabs = () => {
  //   const ftc = this.state.formTypeCountArr;
  //   let statusArr = [
  //     (ftc.singleCount > 0 ? true : false),
  //     (ftc.multiCount > 0 ? true : false),
  //     (ftc.groupCount > 0 ? true : false)
  //   ];
  //   const count = {};
  //   statusArr.forEach(element => { count[element] = (count[element] || 0) + 1; });
  //   console.log(count);
  //   if (count.true > 1) {
  //     return true;
  //   } else {
  //     return false;
  //   }//End if condition
  // }//End function

  render() {
    const st = this.state;
    const ftc = st.formTypeCountArr;
    // console.log(ftc);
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
        width: '9%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_code', st.filterIndividualColArr)
      }, {
        title: 'Ref No.',
        dataIndex: 'ref_no',
        width: '9%',
        sorter: (a, b) => a.ref_no.localeCompare(b.ref_no),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ref_no', st.filterIndividualColArr)
      }, {
        title: 'Paid To',
        dataIndex: 'paid_to',
        width: '30%',
        sorter: (a, b) => a.paid_to.localeCompare(b.paid_to),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'paid_to', st.filterIndividualColArr)
      }, {
        title: 'Paid From',
        dataIndex: 'paid_from',
        width: '13%',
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
      }];

    st.allowTabs && columns.push({
      title: 'Type',
      dataIndex: 'form_transaction_type',
      width: '7%',
      align: 'center',
      className:'center-col',
      sorter: (a, b) => a.form_transaction_type.localeCompare(b.form_transaction_type),
      ...TableColumnFilter(ust.tableIndividualColFilter, 'po_date', st.filterIndividualColArr)
    });

    columns.push({
      title: 'Action',
      align: 'center',
      width: '10%',
      render: (record, row) =>
        <div className="menu-icon-container">
          <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
            <button onClick={() => this.viewDetails(row)}><i className="fs-18 las la-table link-color" /></button>
          </Tooltip>
          <i className="list_view_icon_sap las la-redo" />
          <Tooltip placement="left" title='Edit' mouseEnterDelay={0.5}>
            <button onClick={() =>
              SaveArrLocalStorage(row.id, 'expenseVoucherForm')
            }><i className="fs-18 las la-edit link-color" /></button>
          </Tooltip>
          <i className="list_view_icon_sap las la-redo" />
          <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
            <button onClick={() => this.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
          </Tooltip>
        </div>
    })

    return (
      <div>
        {/* {this.allowTabs()} */}
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Expense Voucher"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-retweet', label: 'Vouchers' },
            { iconLas: 'las la-money-bill', label: 'Expense' },
            { iconLas: 'las la-th-list', label: 'Expense Log' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/expenseVoucherForm')}><i className="fs-18 las las la-wallet pos-relative top-2" /> &nbsp;Add New Expense</Button>
            </div>
          }
        />
        <div className="container">




          {st.allowTabs ?
            <Tabs type="card" defaultActiveKey="1">
              <TabPane tab={<span><i className="las la-table" /> All ({(ftc.singleCount + ftc.multiCount + ftc.groupCount)})</span>} key="1">
                {this.getExAll(columns)}
              </TabPane>
              {ftc.singleCount > 0 &&
                <TabPane tab={<span><i className="las la-dice-one" /> Single ({ftc.singleCount})</span>} key="2">
                  <EXListSingle
                    viewDetails={(row) => this.viewDetails(row)}
                    viewGJEntry={(row) => this.viewGJEntry(row)}
                    setCount={(e) => this.setState({ formTypeCountArr: { ...st.formTypeCountArr, singleCount: e.singleCount } })}
                  />
                </TabPane>
              }
              {ftc.multiCount > 0 &&
                <TabPane tab={<span><i className="las la-object-ungroup" /> Multi ({ftc.multiCount})</span>} key="3">
                  <EXListMulti
                    viewDetails={(row) => this.viewDetails(row)}
                    viewGJEntry={(row) => this.viewGJEntry(row)}
                    setCount={(e) => this.setState({ formTypeCountArr: { ...st.formTypeCountArr, multiCount: e.multiCount } })}
                  />
                </TabPane>
              }
              {ftc.groupCount > 0 &&
                <TabPane tab={
                  <span>
                    <i className="las la-object-group" /> Group ({ftc.groupCount})
                    {(ftc.groupPartialCount > 0) && <Tooltip title={`${ftc.groupPartialCount} Partial Remain`}><i className="pending-color las la-exclamation-triangle" /></Tooltip>}
                  </span>
                } key="4">
                  <EXListGroup
                    viewDetails={(row) => this.viewDetails(row)}
                    viewGJEntry={(row) => this.viewGJEntry(row)}
                    setCount={(e) => this.setState({ formTypeCountArr: e })}
                    count={ftc}
                  />
                </TabPane>
              }
            </Tabs>
            : this.getExAll(columns)
          }

        </div>
        <ViewEXDetails id={st.detailId} show={st.visibleDetailModal} close={() => this.setState({ visibleDetailModal: false })} detailData={st.detailData} />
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

      </div>
    )//End return
  }//End render
  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/expenseVoucher/get/getList/formTransType/all').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        // this.props.setCount(res.formTypeCountArr);
        this.setState({
          filterIndividualColArr: TableColumnListForSelectFilter(res.data),
          formTypeCountArr: res.formTypeCountArr, allowTabs: res.allowTabs
        })
      });
    });
  }//End componentDidMount
}//End class
export default ExpenseLog;