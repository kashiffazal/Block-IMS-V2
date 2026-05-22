import React, { Component } from 'react';
import { withRouter } from "react-router";
import { Tooltip } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, SaveArrLocalStorage, SortableDateInTableData, TableColumnFilter, TableColumnListForSelectFilter } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';
import ViewDetailsPO from '../../viewDetails';
import ViewDetailsPOR from '../../viewDetailsPOReceived';
import ViewGJEntryDetails from '../../viewGJEntryDetails';
import ModalGeneral from '../../../mutual/modalGeneral';
import '../../styles.less';

class PORList extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      getLoader: false,
      visibleGJEntryModal: false,
      getDetailLoader: false,
      getGJLoader: false,
      detailData: {},

      detailPOId: '',
      visiblePODetailModal: false,
      detailPORId: '',
      visiblePORDetailModal: false,

      GJData: {},
      GJOtherData: {},
      appSettings: {},//! App Default Settings,
      filterIndividualColArr: {},
    }//End state
  }//End constructor


  viewGJEntry = (data) => {
    this.setState({ visibleGJEntryModal: true, getGJLoader: true });
    HTTP('get', '/purchaseOrderReceive/get/getGJEntry/' + data.id).then(res => {
      //console.log(res);
      this.setState({ getGJLoader: false });
      if (!res) { return false; }
      this.setState({ GJData: res.data, GJOtherData: data });
    });
  }//End function

  render() {
    const st = this.state;
    const ust = st.appSettings.ust ? st.appSettings.ust.logSetting.por : {};
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '4%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'por_date',
        width: '9%',
        sorter: SortableDateInTableData('por_date'),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'por_date', st.filterIndividualColArr)
      }, {
        title: 'PO Number',
        dataIndex: 'po_number',
        width: '10%',
        sorter: (a, b) => a.po_number.localeCompare(b.po_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'po_number', st.filterIndividualColArr)
      }, {
        title: 'SO Number',
        dataIndex: 'so_number',
        width: '10%',
        sorter: (a, b) => a.so_number.localeCompare(b.so_number),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'so_number', st.filterIndividualColArr)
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
            <Tooltip placement="left" title='View PO Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visiblePODetailModal: true, detailPOId: row.po_ref_id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> PO</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="left" title='View POR Details' mouseEnterDelay={0.5}>
              <button className="just-btn" onClick={() => this.setState({ visiblePORDetailModal: true, detailPORId: row.id, detailData: row })}><span><i className="fs-18 las la-table link-color" /> POR</span></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='Edit' mouseEnterDelay={0.5}>
              <button onClick={() =>
                SaveArrLocalStorage({ id: row.po_ref_id, por_id: row.id }, 'purchaseOrderReceiveForm')
              }><i className="fs-18 las la-edit link-color" /></button>
            </Tooltip>
            <i className="list_view_icon_sap las la-redo" />
            <Tooltip placement="top" title='GJ Entry' mouseEnterDelay={0.5}>
              <button onClick={() => this.viewGJEntry(row)}><i className="fs-18 las la-book link-color" /></button>
            </Tooltip>
          </div>
      }];
    // const st = this.state;
    //const data = this.state.detailData;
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
              { label: 'Date', value: 'por_date' },
              { label: 'PO Number', value: 'po_number' },
              { label: 'SO Number', value: 'so_number' },
              { label: 'Godown', value: 'godown_name' },
              { label: 'Quantity', value: 'lot_quantity' },
              { label: 'Truck No', value: 'truck_number' },
              { label: 'Loader', value: 'loader_name' }
            ]}
          />
        </ScreenLoader>

        <ViewDetailsPO id={st.detailPOId} show={st.visiblePODetailModal} close={() => this.setState({ visiblePODetailModal: false })} detailData={st.detailData} />
        <ViewDetailsPOR id={st.detailPORId} show={st.visiblePORDetailModal} close={() => this.setState({ visiblePORDetailModal: false })} detailData={st.detailData} />


        <ModalGeneral
          show={st.visibleGJEntryModal}
          close={() => this.setState({ visibleGJEntryModal: false })}
          width={window.gjModalWidth}
          title="General Journal Entry"
          subTitle={`${st.GJOtherData.po_number}`}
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
    HTTP('get', '/purchaseOrderReceive/get/getList').then(res => {
      //console.log(res);
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data, appSettings: res.appDefaultAndUserSetting }, () => {
        this.setState({ filterIndividualColArr: TableColumnListForSelectFilter(res.data) })
      });
    });
  }//End componentDidMount
}//End class

export default withRouter(PORList);