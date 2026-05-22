import React, { Component } from 'react';
import { Button, Tooltip, Modal } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage } from '../../../services';
import ScreenLoader from '../../../externalComponents/screen-loader';
import ViewDetails from './viewDetails';
import ViewGJEntryDetails from './viewGJEntryDetails';

import '../styles.less';

class PurchaseOrderLog extends Component {
  constructor(props) {
    super(props);
  this.state = {
    listData: [],
    getLoader: false,
    visibleDetailModal: false,
    getDetailLoader: false,
    detailData: {},
    holdDetailData: {},
    visibleGJEntryModal: false,
    GJOtherData: {},
    getGJLoader: false,
    GJData: {},
  }//End state
  }//End constructor

  viewDetails = (id) => {
    this.setState({ visibleDetailModal: true, getDetailLoader: true, detailData: {} });
    HTTP('get', '/purchaseOrderMobile/get/getDetails/' + id).then(res => {
      if (!res) { this.setState({ visibleDetailModal: false }); return false; }
      //console.log(res);
      this.setState({ getDetailLoader: false });
      if (!res) { return false; }
      let holdDetailData = { ...this.state.holdDetailData };
      holdDetailData[id] = res.data;
      this.setState({ detailData: res.data, holdDetailData });
    });
  }//End function

  viewGJEntry = (data) => {
    this.setState({ visibleGJEntryModal: true, getGJLoader: true });
    HTTP('get', '/purchaseOrderMobile/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  render() {
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'po_date',
        width: '12%',
        sorter: (a, b) => a.po_date.localeCompare(b.po_date),
      }, {
        title: 'PO Number',
        dataIndex: 'po_number',
        width: '14%',
        sorter: (a, b) => a.po_number.localeCompare(b.po_number),
      }, {
        title: 'Account Title',
        dataIndex: 'ac_name',
        width: '37%',
        sorter: (a, b) => a.ac_name.localeCompare(b.ac_name),
      }, {
        title: 'Seller',
        dataIndex: 'seller',
        width: '20%',
        sorter: (a, b) => a.seller.localeCompare(b.seller),
      }, {
        title: 'Action',
        align: 'center',
        width: '11%',
        render: (record, row) =>
          <React.Fragment>
            <div className="text-center">
              <Tooltip placement="left" title='View Details' mouseEnterDelay={0.5}>
                <button className="btnToLink" onClick={() => this.viewDetails(row.id)}><i className="fs-18 las la-table link-color" /></button>
              </Tooltip>
              <i className="list_view_icon_sap las la-redo" />
              <Tooltip placement="top" title='Edit' mouseEnterDelay={0.5}>
                <button className="btnToLink" onClick={() =>
                  SaveArrLocalStorage(row.id , 'purchaseOrderFormM')
                }><i className="fs-18 las la-edit link-color" /></button>
              </Tooltip>
              <i className="list_view_icon_sap las la-redo" />
              <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
                <button className="btnToLink" onClick={() => this.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
              </Tooltip>
            </div>
          </React.Fragment>
      }];
    const st = this.state;
    return (
      <div>
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Purchase Order"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
            { iconLas: 'las la-th-list', label: 'Purchase Order Log' }
          ]}
        />
        <div className="container mob-po-log-container">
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
                { label: 'Date', value: 'po_date' },
                { label: 'PO Number', value: 'po_number' },
                { label: 'Account Title', value: 'ac_name' },
                { label: 'Seller', value: 'seller' },
                { label: 'Quantity', value: 'quantity' },
                { label: 'Status', value: 'status' }
              ]}
            />
          </ScreenLoader>

          <Modal
            width={740}
            maskClosable={false}
            className="hide-footer"
            centered={true}
            title={"PO Details"}
            visible={st.visibleDetailModal}
            onOk={() => this.setState({ visibleDetailModal: false })}
            onCancel={() => this.setState({ visibleDetailModal: false })}
            footer={[
              <Button key={1} onClick={() => this.setState({ visibleDetailModal: false })}>Close</Button>,
            ]}
          >
            <ScreenLoader active={st.getDetailLoader}>
              {st.getDetailLoader ? <div className="h-200"></div> : <ViewDetails data={st.detailData} />}{/*End Screen Loader condition*/}
            </ScreenLoader>
          </Modal>

          <Modal
            width={window.gjModalWidth}
            maskClosable={false}
            className="hide-footer"
            centered={true}
            title={"General Journal Entry"}
            visible={st.visibleGJEntryModal}
            onOk={() => this.setState({ visibleGJEntryModal: false })}
            onCancel={() => this.setState({ visibleGJEntryModal: false })}
            footer={[
              <Button key={1} onClick={() => this.setState({ visibleGJEntryModal: false })}>Close</Button>,
            ]}
          >
            <ScreenLoader active={st.getGJLoader}>
              {st.getGJLoader ? <div className="h-200"></div> : <ViewGJEntryDetails data={st.GJData} otherData={st.GJOtherData} />}{/*End Screen Loader condition*/}
            </ScreenLoader>
          </Modal>

        </div>
      </div>
    );//End return
  }//End render

  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/purchaseOrderMobile/get/getList').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data });
    });
  }//End componentDidMount
}//End class

export default PurchaseOrderLog;