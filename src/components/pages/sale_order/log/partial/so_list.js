import React, { Component } from 'react';
import { withRouter } from "react-router";
import { Button, Tooltip, Modal } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, UpdateRowInList, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewDetails from '../../viewDetails';
import InvoiceModal from '../../invoiceModal';
import '../../styles.less';

const { confirm } = Modal;

class SOList extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      getLoader: false,
      visibleDetailModal: false,
      detailId: '',
      // getDetailLoader: false,
      detailData: {},
      // holdDetailData: {},
      closeLoader: {},
      //@ Invoice State
      viewBillModal: false,
      idForInvoice: '',
      provisionalInvoice: false,
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor

  soReceive = (id) => {
    let sendObj = { id };
    // if (this.state.holdDetailData[id]) { sendObj = { ...sendObj, details: this.state.holdDetailData[id] } }
    SaveArrLocalStorage(sendObj, "saleOrderDeliveryForm");
  }//End function

  changeStatusSO(row, status) {
    let th = this;
    confirm({
      title: 'Do you want to ' + status + ' this ' + row.so_number + '?',
      content: 'By clicking Yes button, SO will be ' + status + '.',
      okText: 'Yes',
      cancelText: 'NO',
      width: '430px',
      onOk() {
        th.changeStatusSOFunction(row, status);
      }
      //onCancel() {console.log('Cancel');},
    });
  }//End function

  changeStatusSOFunction = (row, status) => {
    var closeLoader = this.state.closeLoader;
    closeLoader[row.id] = true;
    this.setState({ closeLoader: closeLoader });
    HTTP('get', '/saleOrder/post/changeStatusSO/id/' + row.id + '/status/' + row.status + '/oldStatus/' + (row.oldStatus ? row.oldStatus : 'undefined') + '/newStatus/' + status).then(res => {
      closeLoader[row.id] = false;
      this.setState({ closeLoader: closeLoader });
      //console.log(res);
      if (!res) { return false; }
      let data = this.state.listData;
      row.status = res.status;
      row.oldStatus = res.oldStatus;
      data = UpdateRowInList(row, data);
      this.setState({ listData: data });
    });
  }//End function

  render() {
    const st = this.state;
    // const sofs = st.appSettings.ust ? st.appSettings.ust.formSetting.so.separateDelivery : false;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.so : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'so_date',
        width: '10%',
        sorter: SortableDateInTableData('so_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'so_date', st.filterIndividualColArr)
      }, {
        title: 'SO Number',
        dataIndex: 'so_number',
        width: '12%',
        sorter: (a, b) => a.so_number.localeCompare(b.so_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'so_number', st.filterIndividualColArr)
      }, {
        title: 'Account Title',
        dataIndex: 'ac_name',
        width: '28%',
        sorter: (a, b) => a.ac_name.localeCompare(b.ac_name),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ac_name', st.filterIndividualColArr),
        render: (record) => <span className="single-line-text" title={record}>{record}</span>
      }, {
        title: 'Seller',
        dataIndex: 'seller',
        width: '16%',
        sorter: (a, b) => a.seller.localeCompare(b.seller),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'seller', st.filterIndividualColArr),
        render: (record) => <span className="single-line-text" title={record}>{record}</span>
      }, {
        title: 'Quantity',
        dataIndex: 'quantity',
        width: '8%',
        sorter: (a, b) => a.quantity.localeCompare(b.quantity),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'quantity', st.filterIndividualColArr)
      }, {
        title: 'Status',
        dataIndex: 'status',
        align: 'center',
        className: 'center-col',
        width: '7%',
        sorter: (a, b) => a.status.localeCompare(b.status),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'status', st.filterIndividualColArr),
        render: (record) => <div className="status">
          {record === 'pending' && <Tooltip placement="left" title={'Pending'}><i className="pending-color las la-exclamation-circle" /></Tooltip>}
          {record === 'partial' && <Tooltip placement="left" title={'Partial'}><i className="info-color las la-minus-circle" /></Tooltip>}
          {record === 'delivered' && <Tooltip placement="left" title={'Delivered'}><i className="success-color las la-check-circle" /></Tooltip>}
          {record === 'deleted' && <Tooltip placement="left" title={'Deleted'}><i className="danger-color las la-times-circle" /></Tooltip>}
        </div>
      }, {
        title: 'Action',
        align: 'center',
        width: '14%',
        render: (record, row) => {
          let viewDetails =
            <Tooltip placement="top" title='View Details' mouseEnterDelay={0.5}>
              <button onClick={() => this.setState({ visibleDetailModal: true, detailData: row, detailId: row.id })}><i className="las la-table" /></button>
            </Tooltip>;
          return (
            <div className="menu-icon-container">
              {(row.status !== 'delivered' && row.status !== 'deleted') ?
                this.state.closeLoader[row.id] ? <ScreenLoader active={true} inline={true} tip=" " /> :
                  <>
                    {viewDetails}
                    <i className="las la-redo" />
                    <Tooltip placement="top" title='Edit' mouseEnterDelay={0.5}>
                      <button onClick={() => SaveArrLocalStorage(row.id, "saleOrderForm")}><i className="las la-edit" /></button>
                    </Tooltip>
                    <i className="las la-redo" />
                    {/* {sofs && <>
                      <Tooltip placement="top" title='Edit' mouseEnterDelay={0.5}>
                        <button onClick={() => SaveArrLocalStorage(row.id, "saleOrderForm")}><i className="las la-edit" /></button>
                      </Tooltip>
                      <i className="las la-redo" />
                    </>
                    } */}

                    {row.status !== 'partial' &&
                      <>
                        <Tooltip placement="topLeft" title='Change Status as Delete' mouseEnterDelay={0.5}>
                          <button onClick={() => this.changeStatusSO(row, 'deleted')}><i className="danger-color-imp las la-times-circle" /></button>
                        </Tooltip>
                        <i className="las la-redo" />
                        <Tooltip placement="topLeft" title='Provisional Invoice' mouseEnterDelay={0.5}>
                          <button onClick={() => this.setState({ viewBillModal: true, idForInvoice: row.id, detailData: row, provisionalInvoice: true })}><i className="las la-file-invoice" /></button>
                        </Tooltip>
                        <i className="las la-redo" />
                      </>
                    }
                    {row.status !== 'pending' &&
                      <>
                        <Tooltip placement="topLeft" title='Change Status as Delivered' mouseEnterDelay={0.5}>
                          <button onClick={() => this.changeStatusSO(row, 'delivered')}><i className="success-color-imp las la-check-circle" /></button>
                        </Tooltip>
                        <i className="las la-redo" />
                        <Tooltip placement="topLeft" title='Provisional Invoice' mouseEnterDelay={0.5}>
                          <button onClick={() => this.setState({ viewBillModal: true, idForInvoice: row.id, detailData: row, provisionalInvoice: true })}><i className="las la-file-invoice" /></button>
                        </Tooltip>
                        <i className="las la-redo" />
                      </>
                    }
                    {row.status !== 'delivered' &&
                      <>
                        <Tooltip placement="topLeft" title='Delivered SO' mouseEnterDelay={0.5}>
                          <button onClick={() => this.soReceive(row.id)}><i className="las la-truck" /></button>
                        </Tooltip>
                      </>
                    }
                  </>
                :
                row.status === 'deleted' ?
                  this.state.closeLoader[row.id] ? <ScreenLoader active={true} inline={true} tip=" " /> :
                    <>
                      {viewDetails}
                      <i className="las la-redo" />
                      <Tooltip placement="topLeft" title='Change Status as Active' mouseEnterDelay={0.5}>
                        <button className="just-btn success-border-imp success-color" onClick={() => this.changeStatusSO(row, 'active')}><span><i className="las la-check-square success-color-imp" /> Active</span></button>
                      </Tooltip>
                    </>
                  :
                  viewDetails
              }
              {row.status === 'delivered' &&
                <>
                  <i className="las la-redo" />
                  <button className="just-btn" onClick={() => this.setState({ viewBillModal: true, idForInvoice: row.id, detailData: row, provisionalInvoice: false })}><span><i className="las la-file-invoice" /> Invoice</span></button>
                </>
              }
            </div>
          )
        }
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
              { label: 'Date', value: 'so_date' },
              { label: 'SO Number', value: 'so_number' },
              { label: 'Account Title', value: 'ac_name' },
              { label: 'Seller', value: 'seller' },
              { label: 'Quantity', value: 'quantity' },
              { label: 'Status', value: 'status' }
            ]}
          />
        </ScreenLoader>
        <ViewDetails id={st.detailId} show={st.visibleDetailModal} close={() => this.setState({ visibleDetailModal: false })} detailData={st.detailData} />
        <InvoiceModal id={st.idForInvoice} show={st.viewBillModal} close={() => this.setState({ viewBillModal: false })} soNumber={st.detailData.so_number} provisionalInvoice={st.provisionalInvoice} />
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/saleOrder/get/getList').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End componentDidMount
}//End class

// export default connect(StoreGet)(withRouter(SOList));
export default withRouter(SOList);