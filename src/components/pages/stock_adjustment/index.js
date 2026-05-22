import React, { Component } from 'react';
import PageTitle from '../mutual/pageTitle';
import { Button } from 'antd';
import { HTTP, TableColumnFilter, InsertRowInList } from '../../services';
import StockAdjustmentForm from './formModal';
import ViewAdjustmentDetails from './viewDetails';
import DataTable from '../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../externalComponents/screen-loader';


class StockAdjustmentLog extends Component {
  state = {
    showFormModal: false,
    showViewModal: false,
    viewDetailId: '',
    getLoader: false,
    data: []
  }//End state

  render() {
    const st = this.state;
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      }, {
        title: 'Lot Number',
        dataIndex: 'lot_number',
        width: '14%',
        sorter: (a, b) => a.lot_number.localeCompare(b.lot_number),
        ...TableColumnFilter('lot_number')
      }, {
        title: 'Godown',
        dataIndex: 'godown_name',
        width: '14%',
        sorter: (a, b) => a.godown_name.localeCompare(b.godown_name),
        ...TableColumnFilter('godown_name')
      }, {
        title: 'Item',
        dataIndex: 'item_name',
        width: '16%',
        sorter: (a, b) => a.item_name.localeCompare(b.item_name),
        ...TableColumnFilter('item_name')
      }, {
        title: 'Variety',
        dataIndex: 'variety_name',
        width: '11%',
        sorter: (a, b) => a.variety_name.localeCompare(b.variety_name),
        ...TableColumnFilter('dbSize')
      }, {
        title: 'Origin',
        dataIndex: 'origin_name',
        width: '11%',
        sorter: (a, b) => a.origin_name.localeCompare(b.origin_name),
        ...TableColumnFilter('origin_name')
      }, {
        title: 'Increment (+)',
        dataIndex: 'quantity_in',
        width: '12%',
        align: 'center',
        className: 'center-col',
        ...TableColumnFilter('quantity_in'),
        sorter: (a, b) => a.quantity_in.localeCompare(b.quantity_in),
        render: (a, b) => <div className={(a !== '-') ? 'success-bg-color' : ''} style={(a !== '-') ? {
          margin: '-6px -8px',
          padding: '7px 8px',
          color: '#fff'
        } : {}}>{a}</div>,
      }, {
        title: 'Decrement (-)',
        dataIndex: 'quantity_out',
        width: '12%',
        align: 'center',
        className: 'center-col',
        ...TableColumnFilter('quantity_out'),
        sorter: (a, b) => a.quantity_out.localeCompare(b.quantity_out),
        render: (a, b) => <div className={(a !== '-') ? 'pending-bg-color' : ''} style={(a !== '-') ? {
          margin: '-6px -8px',
          padding: '7px 8px',
          color: '#fff'
        } : {}}>{a}</div>,
      }, {
        title: 'View',
        width: '5%',
        align: 'center',
        render: (a, b) => <div>
          <button className="btnToLink" onClick={() => this.setState({ viewDetailId: b.id, showViewModal: true })}>
            <i className="fs-18 las la-table link-color" />
          </button>
        </div>,
      }
    ];
    return (
      <div>
        <PageTitle
          titleIcon="las la-cubes"
          titleSpan="Stock"
          titleHeading="Adjustment"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-boxes', label: 'Others' },
            { iconLas: 'las la-cubes', label: 'Stock Adjustment' }
          ]}
          render={
            <Button type="primary" size="large" onClick={() => this.setState({ showFormModal: true })} >
              <i className="las la-arrow-up pos-relative top-2 fs-18 m-r--8" />
              <i className="las la-arrow-down pos-relative top-2 fs-18" />
              &nbsp; Make Adjustment
            </Button>
          }
        />
        <div className="container">
          <StockAdjustmentForm show={st.showFormModal} close={() => this.setState({ showFormModal: false })} onAdd={(newData) =>
            this.setState({ data: InsertRowInList(newData, this.state.data) })
          } />
          <ViewAdjustmentDetails show={st.showViewModal} close={() => this.setState({ showViewModal: false })} id={st.viewDetailId} />
          <ScreenLoader active={st.loader}>
            <DataTable
              columns={columns}
              styleType={2}
              dataSource={st.data}
              showSizeChanger={true}
              pagination={{ itemDetails: true, showOnSinglePage: true }}
              customFilter="true"
              customFilterLabel="Filter by"
              customFilterCol={[
                { label: 'Lot Number', value: 'lot_number' },
                { label: 'Godown', value: 'godown_name' },
                { label: 'Item', value: 'item_name' },
                { label: 'Variety', value: 'variety_name' },
                { label: 'Origin', value: 'origin_name' },
                { label: 'Increment (+)', value: 'quantity_in' },
                { label: 'Decrement (-)', value: 'quantity_out' }
              ]}
            />
          </ScreenLoader>
        </div>
      </div>
    )//End Return statement
  }//End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    HTTP('get', '/stockAdjustment/get/getList/').then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ data: res.data });
    });
  }//End componentDidMount
}//End class

export default StockAdjustmentLog;
