import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Tabs, Tooltip, Button } from 'antd';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../services';
import DataTable from '../../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../../externalComponents/screen-loader';
import ViewCHDetails from './viewCHDetails';
import ViewGJEntryDetails from '../viewGJEntryDetails';
import ModalGeneral from '../../mutual/modalGeneral';
import PendingList from './pendingList';
import ListServices from '../../create_accounts_list/itemService';
import '../styles.less';

const { TabPane } = Tabs;

class ChequeBookLog extends Component {
  constructor(props) {
    super(props);
    this.state = {
      getLoader: false,
      visiblePendingListModal: false,
      detailId: '',
      visibleDetailModal: false,
      visibleGJEntryModal: false,
      getDetailLoader: false,
      detailData: {},
      getGJLoader: false,
      GJData: {},
      GJOtherData: {},
      selectedTab: 'pending',
      listData: [],
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor

  viewDetails = (row) => {
    this.setState({ visibleDetailModal: true, detailId: row.id, detailData: row })
  }//End function

  viewGJEntry = (data) => {
    //console.log(data);
    this.setState({ visibleGJEntryModal: true, getGJLoader: true, detailData: data });
    HTTP('get', '/chequeBook/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  onChangeTabOrSetTableColumn = (e) => {
    this.setState({ selectedTab: e, filterIndividualColArr: TableColumnListForSelectFilter(this.state.listData[e].data) });
  }//End function


  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.ch : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'tr_date',
        width: '9%',
        sorter: SortableDateInTableData('tr_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_date', st.filterIndividualColArr)
      }, {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '10%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_code', st.filterIndividualColArr)
      }, {
        title: 'Cheque From',
        dataIndex: 'ch_from',
        width: '22%',
        sorter: (a, b) => a.ch_from.localeCompare(b.ch_from),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ch_from', st.filterIndividualColArr)
      }, {
        title: 'Cheque To',
        dataIndex: 'ch_to',
        width: '22%',
        sorter: (a, b) => a.ch_to.localeCompare(b.ch_to),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ch_to', st.filterIndividualColArr)
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        align: 'right',
        width: '12%',
        sorter: (a, b) => a.amount - b.amount,
        // sorter: (a, b) => a.amount_decimal.localeCompare(b.amount_decimal),
        render: (record, row) => <span>{row.amount_decimal} {(row.received_against && row.ram && row.ram.split('+').length > 1) && <span className="fs-10"> = {row.ram}</span>}</span>,
        ...TableColumnFilter(ust.tableIndividualColFilter, 'amount', st.filterIndividualColArr)
      }];

    const columnExact = {
      'pending': [{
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
                SaveArrLocalStorage(row.id, 'checkBookForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
          </div>
      }],
      'posted': [{
        title: 'Posted Date',
        dataIndex: 'posted_date',
        width: '10%',
        sorter: (a, b) => a.posted_date.localeCompare(b.posted_date)
      }, {
        title: 'Action',
        align: 'center',
        width: '10%',
        render: (record, row) =>
          <div className="text-center">
            <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() => this.viewDetails(row)}><i className="fs-18 las la-table link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='Edit' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() =>
                SaveArrLocalStorage(row.id, 'checkBookForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() => this.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
            </Tooltip>
          </div>
      }],
      'returned': [{
        title: 'Returned Date',
        dataIndex: 'return_date',
        width: '10%',
        sorter: (a, b) => a.return_date.localeCompare(b.return_date)
      }, {
        title: 'Action',
        align: 'center',
        width: '10%',
        render: (record, row) =>
          <div className="text-center">
            <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() => this.viewDetails(row)}><i className="fs-18 las la-table link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='Edit' mouseEnterDelay={0.5}>
              <button className="btnToLink" onClick={() =>
                SaveArrLocalStorage(row.id, 'checkBookForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
          </div>
      }]
    }//End



    return (
      <div>
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Cheque Book"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-book', label: 'Cheque Book' },
            { iconLas: 'las la-th-list', label: 'Cheque Book Log' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/checkBookForm')}><i className="fs-18 las la-money-check pos-relative top-2" /> &nbsp;Add New Cheque(s)</Button>
            </div>
          }
        />
        <div className="container checkbook-container">
          <ScreenLoader active={st.getLoader}>
            {st.getLoader && <div className="h-200"></div>}
            <Tabs type="card" defaultActiveKey="1" className="tabExtraBarMobileWebView"
              onChange={e => this.onChangeTabOrSetTableColumn(e)}
              tabBarExtraContent={{
                right:
                  !st.getLoader && this.state.selectedTab === 'pending' &&
                  <Button type="primary" size="large" className="pendingReturnListBtn" onClick={() => this.setState({ visiblePendingListModal: true })}>Post Cheque(s)</Button>
              }}>
              {st.listData && Object.keys(st.listData).map((item, index) => {
                return (
                  <TabPane tab={<span><i className={st.listData[item]['icon']} /> {st.listData[item]['name']} {'(' + st.listData[item]['data'].length + ')'}</span>} key={item}>
                    <DataTable
                      columns={[...columns, ...columnExact[item]]}
                      styleType={2}
                      dataSource={st.listData[item]['data']}
                      showSizeChanger={true}
                      pagination={{ itemDetails: true, showOnSinglePage: true }}
                      customFilter="true"
                      customFilterLabel="Filter by"
                      customFilterCol={[
                        { label: 'Date', value: 'ch_date' },
                        { label: 'Tr Code', value: 'tr_code' },
                        { label: 'Cheque From', value: 'ch_from' },
                        { label: 'Cheque To', value: 'ch_to' },
                        { label: 'Amount', value: 'amount' }
                      ]}
                    />
                  </TabPane>
                )
              })}

            </Tabs>
          </ScreenLoader>
        </div>
        <ModalGeneral
          width={1200}
          show={st.visiblePendingListModal}
          close={() => this.setState({ visiblePendingListModal: false })}
          title="Pending Cheque List"
          subTitle={"List of all pending cheques for post or return"}
          allowEscKey={false}//Esc button will not work
          // loading={st.getGJLoader}
          // allowEscKey={true}//Esc button will not work
          render={
            <PendingList data={st.listData} updateRow={(e) => {
              let listData = st.listData;
              listData.pending.data = ListServices.resetRow(e, listData.pending.data);
              this.setState({ listData: listData });
            }} onSetList={(e) => this.setState({ listData: e })} onClose={() => this.setState({ visiblePendingListModal: false })}
              ust={ust}
              filterIndividualColArr={this.state.listData.pending ? TableColumnListForSelectFilter(this.state.listData.pending.data) : []}
            />
          } />

        <ViewCHDetails id={st.detailId} show={st.visibleDetailModal} close={() => this.setState({ visibleDetailModal: false })} detailData={st.detailData} />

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
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/chequeBook/get/getList').then(res => {
      // console.log(res.data.pending.data);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.onChangeTabOrSetTableColumn(this.state.selectedTab);
        // this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data.pending.data) })
      });
    });
  }//End componentDidMount
}//End class

export default ChequeBookLog;
