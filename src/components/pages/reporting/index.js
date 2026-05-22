import React, { useState } from 'react';
import { Row, Col, Button, Empty, Tooltip } from 'antd';
import { ArrowsAltOutlined, TableOutlined, DoubleLeftOutlined, DoubleRightOutlined } from '@ant-design/icons';
import PageTitle from '../mutual/pageTitle';
import DataTable from '../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../externalComponents/screen-loader';
import ReportForm from './partial/reportForm';
import LedgerAccountTable from './partial/ledgerAccountTable';
import LedgerStockTable from './partial/ledgerStockTable';
import LedgerStockTableAllPurchase from './partial/ledgerStockTableAllPurchase';
import LedgerStockTableAllItem from './partial/ledgerStockTableAllItem';
import LedgerStockTableAllVariety from './partial/ledgerStockTableAllVariety';
import LedgerStockTableAllOrigin from './partial/ledgerStockTableAllOrigin';
import LedgerStockTableAllGodown from './partial/ledgerStockTableAllGodown';
import LedgerStockTableAllLot from './partial/ledgerStockTableAllLot';
import LedgerStockTableAllOnAccount from './partial/ledgerStockTableAllOnAccount';
// import LedgerStockTableItem from './partial/ledgerStockTableItem';
import TrialBalanceTable from './partial/trialBalance';
import Export from './partial/export';
import $ from 'jquery';
import './styles.less';

function Reporting(props) {
  // Define state variables using the useState hook
  const [postLoader, setPostLoader] = useState(false);
  const [tableOverFlow, setTableOverFlow] = useState(false);
  const [collapseIcon, setCollapseIcon] = useState('left');
  const [tableOverFlowIcon, setTableOverFlowIcon] = useState('arrows');
  const [sortedCol, setSortedCol] = useState(null);
  const [reportResponseType, setReportResponseType] = useState('');
  const [reportTypeByForm, setReportTypeByForm] = useState('');
  const [formData, setFromData] = useState('');
  const [filePath, setFilePath] = useState('');
  const [fileName, setFileName] = useState('');
  const [data, setData] = useState('');
  const [tableData, setTableData] = useState('');

  // Function to handle the collapse button click
  const collapse = () => {
    // You may need to replace the jQuery code with a proper React way to manipulate the DOM
    $('.report-container').toggleClass('colhide');
    if (collapseIcon === 'left') {
      setCollapseIcon('right');
    } else {
      setCollapseIcon('left');
    }
  };

  // Function to handle the table overflow button click
  const tableOverFlowToggle = () => {
    setTableOverFlow(!tableOverFlow);
    if (tableOverFlowIcon === 'arrows') {
      setTableOverFlowIcon('table');
    } else {
      setTableOverFlowIcon('arrows');
    }
  };

  // Function to handle sorting of data
  const getSortData = (data) => {
    if (data.order) {
      data.order = (data.order.charAt(0).toUpperCase() + data.order.slice(1));
      setSortedCol({ title: data.column.title, column: data.column.dataIndex, order: data.order });
    } else {
      setSortedCol(null);
    }
  };

  // Calculate 'otherDetails' based on state variables
  const otherDetails = tableData && tableData.otherDetails + (sortedCol ? ' | Order by: ' + sortedCol.title + ' (' + sortedCol.order + ')' : '');
  const lgsAllPurchaseCondition = (formData.account === 'all=>44' || formData.account === 'all=>45' || formData.account === 'all=>all');
  const lgsAllPurchaseAcCondition = (reportTypeByForm === 'LGS' && lgsAllPurchaseCondition);
  // console.log(formData);
  //@ Double Column for Item or Stock Ledger Report
  const doubleCol = reportTypeByForm === 'LGS' &&
    (
      (formData.entries_from === 'contracts' && formData.account && !lgsAllPurchaseCondition) ||
      (formData.entries_from === 'item' && (formData.item_ref_id && formData.item_ref_id !== 'all=>all')) ||
      (formData.entries_from === 'variety' && (formData.variety_ref_id && formData.variety_ref_id !== 'all=>all')) || 
      (formData.entries_from === 'origin' && (formData.origin_ref_id && formData.origin_ref_id !== 'all=>all')) ||
      (formData.entries_from === 'godown' && (formData.godown_ref_id && formData.godown_ref_id !== 'all=>all')) ||
      (formData.entries_from === 'lot' && (formData.lot_ref_id && formData.lot_ref_id !== 'all=>all')) ||
      (formData.entries_from === 'onAccounts' && (formData.on_account_ref_id && formData.on_account_ref_id !== 'all=>all'))
    )
    ? true : false;

  return (
    <div>
      <PageTitle
        titleIcon="las la-file-invoice"
        titleSpan="Create"
        titleHeading="Reports"
        titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
        breadcrumb={[
          { iconLas: 'las la-folder-open', label: 'Report' },
          { iconLas: 'las la-file-pdf', label: 'Reporting' }
        ]}
        breadcrumbWithRender={
          <div className="formNumber">
            <Button size="small" ghost type="primary" className="rightButton" onClick={() => props.history.push(process.env.PUBLIC_URL + '/e/reportingColumnPresets')}><i className="fs-18 las la-columns pos-relative top-2" /> &nbsp;Create Column Presets</Button>
          </div>
        }
      />
      <div className="report-container">
        <Row gutter={window.rowGutter} className="rowCollapse">
          <Col lg={doubleCol ? 6 : 4} md={doubleCol ? 12 : 6} sm={doubleCol ? 8 : 8} xs={24} className="col1">
            <ReportForm
              sortedCol={sortedCol}
              postLoader={(e) => setPostLoader(e)}
              reportResponseType={(e) => setReportResponseType(e)}
              filePath={(e) => setFilePath(e)}
              fileName={(e) => setFileName(e)}
              data={(e) => setData(e)}
              tableData={(e) => setTableData(e)}
              reportTypeByForm={(e) => setReportTypeByForm(e)}
              formData={(e) => setFromData(e)}
              lgsAllPurchaseAcCondition={lgsAllPurchaseAcCondition}
              doubleCol={doubleCol}
            />
          </Col>
          <Col lg={doubleCol ? 18 : 20} md={doubleCol ? 12 : 18} sm={doubleCol ? 16 : 16} xs={24} className="col2 bg-side-line">
            <Tooltip placement="top" title={"Collapse Form"} className="table-top-icon-btn-1">
              <Button shape="circle" size="small" icon={(collapseIcon === 'left') ? <DoubleLeftOutlined /> : <DoubleRightOutlined />} onClick={() => collapse()} />
            </Tooltip>
            <Tooltip placement="top" title={"Table Overflow"} className="table-top-icon-btn-2">
              <Button shape="circle" size="small" disabled={((reportResponseType === 'table' && tableData && tableData.data) ? false : true)} icon={(tableOverFlowIcon === 'arrows') ? <ArrowsAltOutlined /> : <TableOutlined />} onClick={() => tableOverFlowToggle()} />
            </Tooltip>
            <ScreenLoader active={postLoader} loaderType={'jellyBox'} jellyBoxColor={'#98acc5'} tip="Generating Report, Please wait...">

              {!reportResponseType && <div className="emptyReportContainer">{!postLoader && <Empty description={<span className="generateRelortLabel"><strong>Generate</strong> Report</span>} />}</div>}
              {reportResponseType === 'pdf' && <iframe title="Report" src={filePath} className="pdfIframe" />}
              {reportResponseType === 'ledger' && <LedgerAccountTable data={data} />}
              {reportResponseType === 'stock_ledger' && <LedgerStockTable data={data} />}
              {reportResponseType === 'stock_ledger_all_purchase' && <LedgerStockTableAllPurchase data={data} />}
              {reportResponseType === 'stock_ledger_all_item' && <LedgerStockTableAllItem data={data} />}
              {reportResponseType === 'stock_ledger_all_variety' && <LedgerStockTableAllVariety data={data} />}
              {reportResponseType === 'stock_ledger_all_origin' && <LedgerStockTableAllOrigin data={data} />}
              {reportResponseType === 'stock_ledger_all_godown' && <LedgerStockTableAllGodown data={data} />}
              {reportResponseType === 'stock_ledger_all_lot' && <LedgerStockTableAllLot data={data} />}
              {reportResponseType === 'stock_ledger_all_on_account' && <LedgerStockTableAllOnAccount data={data} />}
              {/* {reportResponseType === 'stock_ledger_item' && <LedgerStockTableAllItem data={data} />} */}
              {reportResponseType === 'trial_balance' && <TrialBalanceTable data={data} />}

              {(reportResponseType === 'table' && tableData && tableData.data) &&
                <div className="table-container">
                  <DataTable
                    label={tableData.label}
                    desc={<span>Preset Name: {tableData.desc} {tableData.fromToDate && ' | ' + tableData.fromToDate} <br /> {otherDetails}</span>}
                    columns={tableData.column}
                    dataSource={tableData.data}
                    overFlow={tableOverFlow}
                    showSizeChanger={true}
                    filter="true"
                    pagination={{ itemDetails: true, showOnSinglePage: true }}
                    customFilter="true"
                    customFilterCol={tableData.customFilterCol}
                    onChange={(a, b, c) => getSortData(c)}
                  />
                  {tableData.data.length > 0 && <div className="table-export-btn-container">
                    Export To: <Export reportResponseType={reportResponseType} fileName={fileName} icon={true} sortedCol={sortedCol} tableData={{
                      label: tableData.label,
                      desc: tableData.desc,
                      fromToDate: tableData.fromToDate,
                      otherDetails: otherDetails,
                      totalRecord: tableData.data.length
                    }} />
                  </div>}
                </div>}

            </ScreenLoader>
          </Col>
        </Row>
      </div>
    </div>
  );
}

export default Reporting;
