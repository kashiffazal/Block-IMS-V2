import React, { Component } from 'react';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { Input, InputNumber } from 'antd';
import { GetUserData } from '../../../services';

class TrialBalanceTable extends Component {
  state = {
    data: {},
    holdFilterData: [],
    holdFilteredCol: {},
    debitCreditOrInOut: '1'
  }//End state

  filterColumn = (col, keyword, arr) => {
    keyword = keyword ? keyword.toString().toUpperCase() : '';
    // console.log(col, keyword, arr);
    let holdFilteredCol = this.state.holdFilteredCol;
    let stData = { ...this.state.data };
    //Set all columns in state array
    Object.keys(arr[0]).forEach(item => { if (!holdFilteredCol[item]) { holdFilteredCol[item] = ''; } })
    holdFilteredCol[col] = keyword;//Set selected column
    //Filter data
    let data = arr.filter((item) => {
      if (item[col].toString().toUpperCase().indexOf(keyword) > -1) {
        return (item['ac_name'].toUpperCase().indexOf(holdFilteredCol['ac_name']) > -1)
          && (item['type'] && item['type'].toUpperCase().indexOf(holdFilteredCol['type']) > -1)
          && (item['debit_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['debit_notFormat']) > -1)
          && (item['credit_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['credit_notFormat']) > -1)
          && (item['balance_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['balance_notFormat']) > -1)
          && (item['out_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['out_notFormat']) > -1)
          && (item['in_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['in_notFormat']) > -1);
      } else { return false; }//End if condition
    });
    // .map((item) => (item));
    stData.data = data;
    this.setState({ data: stData, holdFilteredCol });
  }//End function

  numberFieldFormatter = (value) => { return `${value}`.replace(/\B(?=(\d{3})+(?!\d))/g, ','); }//End function
  render() {
    const st = this.state;
    const data = this.state.data;
    const tableCol = data.tableCol;
    return <div>
      {data && <div className="trial-balance-container">
        <div className="flex-sb">
          <div>
            <span className="fs-16 fw-500">{data.label}</span><br />
            <span className="fs-12"><strong>From </strong> {data.from_date} <strong> To </strong> {data.to_date}</span>
          </div>
          {data.amounts &&
            <div className="flex-m">
              <div className="header-highlight"><div className="fs-12">Total Debit</div><div className="fs-16 fw-600">Rs.{data.amounts[0]}</div></div>
              <div className="header-highlight"><div className="fs-12">Total Credit</div><div className="fs-16 fw-600">Rs.{data.amounts[1]}</div></div>
              <div className="header-highlight">
                {data.amounts[3] === 0 ?
                  <i className="las la-check-circle fs-41 success-color m-l--10" />
                  :
                  <React.Fragment><div className="fs-12">Difference</div><div className="fs-16 fw-600 danger-color">Rs.{data.amounts[2]}</div></React.Fragment>
                }
              </div>
            </div>
          }
        </div>
        <hr className="hr-1" />
        {tableCol &&
          <table width="100%" className="text-center">
            <tbody>
              <tr>
                <td width={tableCol[0]['filterFieldWidth']}><Input placeholder={tableCol[0]['filterPlaceholder']} onChange={(e) => this.filterColumn(tableCol[0]['dataIndex'], e.target.value, st.holdFilterData)} /></td>
                {tableCol[1] && <td width={tableCol[1]['filterFieldWidth']}><Input placeholder={tableCol[1]['filterPlaceholder']} onChange={(e) => this.filterColumn(tableCol[1]['dataIndex'], e.target.value, st.holdFilterData)} /></td>}
                {st.debitCreditOrInOut === '1' ?
                  <React.Fragment>
                    {tableCol[2] && <td width={tableCol[2]['filterFieldWidth']}><InputNumber placeholder={tableCol[2]['filterPlaceholder']} formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(tableCol[2]['dataIndex'], e, st.holdFilterData)} /></td>}
                    {tableCol[3] && <td width={tableCol[3]['filterFieldWidth']}><InputNumber placeholder={tableCol[3]['filterPlaceholder']} formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(tableCol[3]['dataIndex'], e, st.holdFilterData)} /></td>}
                  </React.Fragment>
                  :
                  <React.Fragment>
                    {tableCol[2] && <td width={tableCol[2]['filterFieldWidth']}><InputNumber placeholder={tableCol[2]['filterPlaceholder']} formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(tableCol[2]['dataIndex'], e, st.holdFilterData)} /></td>}
                    {tableCol[3] && <td width={tableCol[3]['filterFieldWidth']}><InputNumber placeholder={tableCol[3]['filterPlaceholder']} formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(tableCol[3]['dataIndex'], e, st.holdFilterData)} /></td>}
                  </React.Fragment>
                }
                {tableCol[4] && <td width={tableCol[4]['filterFieldWidth']}><InputNumber placeholder={tableCol[4]['filterPlaceholder']} formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(tableCol[4]['dataIndex'], e, st.holdFilterData)} /></td>}
                {tableCol[5] && <td width={tableCol[5]['filterFieldWidth']}><Input placeholder={tableCol[5]['filterPlaceholder']} onChange={(e) => this.filterColumn(tableCol[5]['dataIndex'], e.target.value, st.holdFilterData)} /></td>}
              </tr>
            </tbody>
          </table>
        }
        <DataTable columns={data.tableCol} dataSource={data.data} pagination={false} scroll={{ y: 464 }} />
        {/* <div className="gjEntryTable" dangerouslySetInnerHTML={{ __html: st.htmlData.html }} /> */}
      </div>
      }
    </div>;
  }//End render
  componentDidMount() {
    this.props.data && this.setState({ data: this.props.data, holdFilterData: this.props.data.data, debitCreditOrInOut: GetUserData().st.dst.reporting.debitCreditOrInOut });
  }//End componentDidMount
  componentDidUpdate(prevData) { if (prevData.data !== this.props.data) { this.setState({ data: this.props.data, holdFilterData: this.props.data.data, debitCreditOrInOut: GetUserData().st.dst.reporting.debitCreditOrInOut }); } }//End componentDidUpdate
}//End class
export default TrialBalanceTable;