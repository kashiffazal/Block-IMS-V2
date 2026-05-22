import React, { Component } from 'react';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { Input, InputNumber } from 'antd';
import { GetUserData } from '../../../services';

class LedgerAccountTable extends Component {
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
    // console.log(holdFilteredCol);
    //Filter data
    let data = arr.filter((item) => {
      if (item[col].toString().toUpperCase().indexOf(keyword) > -1) {
        return (item['tr_date'].toUpperCase().indexOf(holdFilteredCol['tr_date']) > -1)
          && (item['tr_code'].toUpperCase().indexOf(holdFilteredCol['tr_code']) > -1)
          && (item['debit_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['debit_notFormat']) > -1)
          && (item['credit_notFormat'].toString().toUpperCase().indexOf(holdFilteredCol['credit_notFormat']) > -1)
          && (item['description'].toUpperCase().indexOf(holdFilteredCol['description']) > -1)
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
    // console.log(data);
    return <div>
      {data && <div className="ledger-container">
        <div className="flex-sb">
          <div>
            <span className="fs-15 fw-500">{data.label}</span>
            <span className="fs-15"> {data.ac_name}</span>
            <span className="fs-11"> ({data.sub_label})</span><br />
            <span className="fs-12"><strong>AC Type: </strong>{data.ac_type}</span>
            <span className="fs-12"> | <em><strong>Current Mode: </strong>{data.current_mod}</em></span>
            <span className="fs-12"> | <strong>From </strong> {data.from_date} <strong> To </strong> {data.to_date}</span>
          </div>
          {data.amounts &&
            <div className="flex-m">
              <div className="header-highlight"><div className="fs-12">Total Debit</div><div className="fs-16 fw-600">Rs.{data.amounts[0]}</div></div>
              <div className="header-highlight"><div className="fs-12">Total Credit</div><div className="fs-16 fw-600">Rs.{data.amounts[1]}</div></div>
              <div className="header-highlight"><div className="fs-12">Balance</div><div className="fs-16 fw-600">Rs.{data.amounts[2]}</div></div>
            </div>
          }
        </div>
        <hr className="hr-1" />
        {tableCol &&
          <table width="100%" className="text-center">
            <tbody>
              <tr>
                <td width={tableCol[0]['filterFieldWidth']}><Input placeholder="Filter Date" onChange={(e) => this.filterColumn('tr_date', e.target.value, st.holdFilterData)} /></td>
                <td width={tableCol[1]['filterFieldWidth']}><Input placeholder="Filter Ref No" onChange={(e) => this.filterColumn('tr_code', e.target.value, st.holdFilterData)} /></td>
                <td width={tableCol[2]['filterFieldWidth']}><Input placeholder="Filter Description" onChange={(e) => this.filterColumn('description', e.target.value, st.holdFilterData)} /></td>
                {st.debitCreditOrInOut === '1' ?
                  <React.Fragment>
                    <td width={tableCol[3]['filterFieldWidth']}><InputNumber placeholder="Filter Debit" formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn('debit_notFormat', e, st.holdFilterData)} /></td>
                    <td width={tableCol[4]['filterFieldWidth']}><InputNumber placeholder="Filter Credit" formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn('credit_notFormat', e, st.holdFilterData)} /></td>
                  </React.Fragment>
                  :
                  <React.Fragment>
                    <td width={tableCol[3]['filterFieldWidth']}><InputNumber placeholder="Filter Amount In" formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn('in_notFormat', e, st.holdFilterData)} /></td>
                    <td width={tableCol[4]['filterFieldWidth']}><InputNumber placeholder="Filter Amount Out" formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn('out_notFormat', e, st.holdFilterData)} /></td>
                  </React.Fragment>
                }
                <td width={tableCol[5]['filterFieldWidth']}><InputNumber placeholder="Filter Balance" formatter={(e) => this.numberFieldFormatter(e)} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn('balance_notFormat', e, st.holdFilterData)} /></td>
              </tr>
            </tbody>
          </table>
        }
        <DataTable columns={data.tableCol} dataSource={data.data} pagination={false} scroll={{ y: 464 }} />
        {/* <div className="gjEntryTable" dangerouslySetInnerHTML={{ __html: data.html }} /> */}
      </div>
      }
    </div>;
  }//End render
  componentDidMount() {
    this.props.data && this.setState({ data: this.props.data, holdFilterData: this.props.data.data, debitCreditOrInOut: GetUserData().st.dst.reporting.debitCreditOrInOut });
  }//End componentDidMount
  componentDidUpdate(prevData) { if (prevData.data !== this.props.data) { this.setState({ data: this.props.data, holdFilterData: this.props.data.data, debitCreditOrInOut: GetUserData().st.dst.reporting.debitCreditOrInOut }); } }//End componentDidUpdate
}//End class
export default LedgerAccountTable;