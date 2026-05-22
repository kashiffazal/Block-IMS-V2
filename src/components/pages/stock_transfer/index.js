import { useState, useEffect } from 'react';
import { HTTP, SortableDateInTableData, TableColumnFilter, InsertRowInList } from '../../services';
import DataTable from '../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../externalComponents/screen-loader';
import PageTitle from '../mutual/pageTitle';
import StockTransferForm from './formModal';
import ViewDetails from './viewDetails';

import { Button } from 'antd';

const StockTransfer = () => {
  const [ShowFormModal, setShowFormModal] = useState(false);
  const [AppSettings, setAppSettings] = useState({});
  const [FilterIndividualColArr, setFilterIndividualColArr] = useState({});
  const [ListData, setListData] = useState([]);
  const [GetLoader, setGetLoader] = useState(false);
  const [ShowViewModal, setShowViewModal] = useState(false);
  const [ViewDetailId, setViewDetailId] = useState(false);

  const getData = () => {
    setGetLoader(true);
    HTTP('get', '/stockTransfer/get/getList').then(res => {
      setGetLoader(false);
      if (!res) { return false; }
      setListData(res.data);
    });
  }//End function

  useEffect(() => { getData(); }, []);

  const ust = AppSettings.ust ? AppSettings.ust.logSetting.ex : {};
  const columns = [{
    title: 'Sr',
    dataIndex: 'key',
    width: '5%',
    sorter: (a, b) => a.key - b.key,
  }, {
    title: 'Date',
    dataIndex: 'date',
    width: '8%',
    sorter: SortableDateInTableData('date'),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'date', FilterIndividualColArr)
  }, {
    title: 'Account Title',
    dataIndex: 'ac_name',
    width: '23%',
    sorter: (a, b) => a.ac_name.localeCompare(b.ac_name),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'ac_name', FilterIndividualColArr)
  }, {
    title: 'From Godown',
    dataIndex: 'from_godown',
    width: '14%',
    sorter: (a, b) => a.from_godown.localeCompare(b.from_godown),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'from_godown', FilterIndividualColArr)
  }, {
    title: 'From Lot',
    dataIndex: 'from_lot',
    width: '10%',
    sorter: (a, b) => a.from_lot.localeCompare(b.from_lot),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'from_lot', FilterIndividualColArr)
  }, {
    title: 'To Godown',
    dataIndex: 'to_godown',
    width: '14%',
    sorter: (a, b) => a.to_godown.localeCompare(b.to_godown),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'to_godown', FilterIndividualColArr)
  }, {
    title: 'To Lot',
    dataIndex: 'to_lot',
    width: '10%',
    sorter: (a, b) => a.to_lot.localeCompare(b.to_lot),
    ...TableColumnFilter(ust.tableIndividualColFilter, 'to_lot', FilterIndividualColArr)
  }, {
    title: 'Stock Transfer',
    dataIndex: 'stock_transfer',
    width: '11%',
    sorter: (a, b) => a.stock_transfer - b.stock_transfer,
    ...TableColumnFilter(ust.tableIndividualColFilter, 'stock_transfer', FilterIndividualColArr)
  }, {
    title: 'View',
    width: '5%',
    align: 'center',
    render: (a, b) => <div>
      <button className="btnToLink" onClick={() => {
        setViewDetailId(b.id);
        setShowViewModal(true);
      }}>
        <i className="fs-18 las la-table link-color" />
      </button>
    </div>,
  }];

  return (
    <>
      <PageTitle
        titleIcon="las la-exchange-alt"
        titleSpan="Stock"
        titleHeading="Transfer"
        titleDesc="Transfer stock from one warehouse or lot to another. Please ensure accuracy before proceeding."
        breadcrumb={[
          { iconLas: 'las la-boxes', label: 'Others' },
          { iconLas: 'las la-cubes', label: 'Stock Transfer' }
        ]}
        render={
          <Button type="primary" size="large" onClick={() => setShowFormModal(true)} >
            <i className="las la-exchange-alt pos-relative top-2 fs-18" />
            {/* <i className="las la-arrow-down pos-relative top-2 fs-18" /> */}
            &nbsp; New Transfer
          </Button>
        }
      />
      <div className="container">
        <StockTransferForm show={ShowFormModal} close={() => setShowFormModal(false)} onAdd={(newData) => setListData(InsertRowInList(newData, ListData))} />
        <ViewDetails show={ShowViewModal} close={() => setShowViewModal(false)} id={ViewDetailId} />
        <ScreenLoader active={GetLoader}>
          <DataTable
            columns={columns}
            styleType={2}
            dataSource={ListData}
            showSizeChanger={true}
            pagination={{ itemDetails: true, showOnSinglePage: true }}
            customFilter="true"
            customFilterLabel="Filter by"
            customFilterCol={[
              { label: 'Date', value: 'ex_date' },
              { label: 'From Godown', value: 'tr_code' },
              { label: 'From Lot', value: 'ref_no' },
              { label: 'To Godown', value: 'paid_to' },
              { label: 'To Lot', value: 'paid_from' },
              { label: 'Stock Transfer', value: 'amount' }
            ]}
          />
        </ScreenLoader>

      </div>
    </>
  )//End return
}//End function

export default StockTransfer;