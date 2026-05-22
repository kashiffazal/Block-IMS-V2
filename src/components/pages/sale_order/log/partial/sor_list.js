import React, { Component } from 'react';
import { withRouter } from "react-router";
import { Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewDetailsSO from '../../viewDetails';
import ViewDetailsSOD from '../../viewDetailsSODelivered';
import ViewGJEntryDetails from '../../viewGJEntryDetails';
import ModalGeneral from '../../../mutual/modalGeneral';
import '../../styles.less';

class SORList extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      getLoader: false,
      visibleGJEntryModal: false,
      getDetailLoader: false,
      getGJLoader: false,
      detailData: {},
      detailSOId: '',
      visibleSODetailModal: false,
      detailSODId: '',
      visibleSODDetailModal: false,
      GJData: {},
      GJOtherData: {},
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor

  viewDetails = (id) => {
    this.setState({ visibleDetailModal: true, getDetailLoader: true });
    HTTP('get', '/saleOrderDelivery/get/getDetails/' + id).then(res => {
      //console.log(res);
      this.setState({ getDetailLoader: false });
      if (!res) { return false; }
      this.setState({ detailData: res.data });
    });
  }//End function

  viewGJEntry = (data) => {
    this.setState({ visibleGJEntryModal: true, getGJLoader: true });
    HTTP('get', '/saleOrderDelivery/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.sor : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '4%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'sor_date',
        width: '9%',
        sorter: SortableDateInTableData('sor_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'sor_date', st.filterIndividualColArr)
      }, {
        title: 'SO Number',
        dataIndex: 'so_number',
        width: '10%',
        sorter: (a, b) => a.so_number.localeCompare(b.so_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'so_number', st.filterIndividualColArr)
      }, {
        title: 'PO Number',
        dataIndex: 'po_number',
        width: '10%',
        sorter: (a, b) => a.po_number.localeCompare(b.po_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'po_number', st.filterIndividualColArr)
      }, {
        title: 'Godown',
        dataIndex: 'godown_name',
        width: '18%',
        sorter: (a, b) => a.godown_name.localeCompare(b.godown_name),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'godown_name', st.filterIndividualColArr)
      }, {
        title: 'Quantity',
        dataIndex: 'lot_quantity',
        width: '8%',
        sorter: (a, b) => a.lot_quantity.localeCompare(b.lot_quantity),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'lot_quantity', st.filterIndividualColArr)
      }, {
        title: 'Truck No.',
        dataIndex: 'truck_number',
        width: '9%',
        sorter: (a, b) => a.truck_number.localeCompare(b.truck_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'truck_number', st.filterIndividualColArr)
      }, {
        title: 'Loader',
        dataIndex: 'loader_name',
        width: '16%',
        sorter: (a, b) => a.loader_name.localeCompare(b.loader_name),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'loader_name', st.filterIndividualColArr)
      }, {
        title: 'Action',
        align: 'center',
        width: '16%',
        render: (record, row) =>
          <div className="menu-icon-container">
            <Tooltip placement="left" title='View SO Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visibleSODetailModal: true, detailSOId: row.so_ref_id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> SO</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='View SOD Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visibleSODDetailModal: true, detailSODId: row.id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> SOD</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='Edit' mouseEnterDelay={0.5}>
              <button onClick={() =>
                SaveArrLocalStorage({ id: row.so_ref_id, sor_id: row.id }, 'saleOrderDeliveryForm')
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
              { label: 'Date', value: 'sor_date' },
              { label: 'SO Number', value: 'so_number' },
              { label: 'PO Number', value: 'po_number' },
              { label: 'Godown', value: 'godown_name' },
              { label: 'Quantity', value: 'lot_quantity' },
              { label: 'Truck No', value: 'truck_number' },
              { label: 'Loader', value: 'loader_name' }
            ]}
          />
        </ScreenLoader>
        <ViewDetailsSO id={st.detailSOId} show={st.visibleSODetailModal} close={() => this.setState({ visibleSODetailModal: false })} detailData={st.detailData} />
        <ViewDetailsSOD id={st.detailSODId} show={st.visibleSODDetailModal} close={() => this.setState({ visibleSODDetailModal: false })} detailData={st.detailData} />

        <ModalGeneral
          show={st.visibleGJEntryModal}
          close={() => this.setState({ visibleGJEntryModal: false })}
          width={window.gjModalWidth}
          title="General Journal Entry"
          subTitle={`${st.GJOtherData.so_number}`}
          headerRightRender={
            <div className="text-right">
              <span className="title-right">Voucher No</span>
              <span className="sub-title-right">{st.GJData.regularEntry && st.GJData.regularEntry.data[0].voucher_no}</span>
            </div>
          }
          hideHeaderHr={true}
          loading={st.getGJLoader}
          render={
            <ViewGJEntryDetails data={st.GJData} otherData={st.GJOtherData} />
          } />

      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/saleOrderDelivery/get/getList').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End componentDidMount
}//End class

export default withRouter(SORList);