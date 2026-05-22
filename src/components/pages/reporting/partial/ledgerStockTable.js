import React, { Component } from 'react';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { Input, InputNumber } from 'antd';
import { trim } from 'jquery';
// import { GetUserData } from '../../../services';

class LedgerStockTable extends Component {
  state = {
    data: {},
    holdFilterData: [],
    holdFilteredCol: {},
  }//End state

  filterColumn = (col, keyword, arr) => {
    keyword = keyword ? keyword.toString().toUpperCase() : '';
    let holdFilteredCol = this.state.holdFilteredCol;
    let stData = { ...this.state.data };
    //Set all columns in state array
    Object.keys(arr[0]).forEach(item => { if (!holdFilteredCol[item]) { holdFilteredCol[item] = ''; } })
    holdFilteredCol[col] = keyword;//Set selected column
    //Filter data
    let data = arr.filter((item) => {
      // console.log(item);
      if (item[col].toString().toUpperCase().indexOf(keyword) > -1) {
        return (item['tr_date'].toUpperCase().indexOf(holdFilteredCol['tr_date']) > -1)
          && (item['tr_code'].toUpperCase().indexOf(holdFilteredCol['tr_code']) > -1)
          && (item['ac_name'].toUpperCase().indexOf(holdFilteredCol['ac_name']) > -1)
          && (item['godown_name'].toUpperCase().indexOf(holdFilteredCol['godown_name']) > -1)
          // && (item['lot_number'].toUpperCase().indexOf(holdFilteredCol['lot_number']) > -1)
          && (item['company_name'].toString().toUpperCase().indexOf(holdFilteredCol['company_name']) > -1)
          && (item['item_abbr'].toString().toUpperCase().indexOf(holdFilteredCol['item_abbr']) > -1)
          && (item['variety_abbr'].toString().toUpperCase().indexOf(holdFilteredCol['variety_abbr']) > -1)
          && (item['origin_abbr'].toString().toUpperCase().indexOf(holdFilteredCol['origin_abbr']) > -1)
          && (item['quantity_in'].toString().toUpperCase().indexOf(holdFilteredCol['quantity_in']) > -1)
          && (item['quantity_out'].toString().toUpperCase().indexOf(holdFilteredCol['quantity_out']) > -1)
          && (item['balance'].toString().toUpperCase().indexOf(holdFilteredCol['balance']) > -1);
      } else { return false; }//End if condition
    });
    // .map((item) => (item));
    stData.data = data;
    this.setState({ data: stData, holdFilteredCol });
  }//End function

  // numberFieldFormatter = (value) => { return `${value}`.replace(/\B(?=(\d{3})+(?!\d))/g, ','); }//End function
  render() {
    const st = this.state;
    const data = this.state.data;
    const tableCol = data.tableCol;
    return <div>
      {data && <div className="ledger-container">
        <div className="flex-sb">
          {/* {console.log(data.header)} */}
          {data.header &&
            <div>
              <span className="fs-15 fw-500">{data.header.label}</span>
              <span className="fs-15"> {data.header.stock_for}</span>
              <span className="fs-11"> ({data.header.sub_label === 'OnAccounts' ? 'On Accounts' : data.header.sub_label})</span><br />
              <span className="fs-12"><em><strong>Company: </strong>{data.header.company_name}</em> | </span>
              {data.header.sub_label === 'OnAccounts' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em></span><br/>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em> | </span>
                  {/* <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em></span> */}
                </>}
              {data.header.sub_label === 'Contracts' &&
                <>
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em></span><br/>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em> | </span>
                  <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em> | </span>
                </>}
              {data.header.sub_label === 'Item' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em> | </span>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em> | </span>
                  <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em></span><br/>
                </>}
              {data.header.sub_label === 'Variety' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em> | </span>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em> | </span>
                  <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em></span><br/>
                </>}
              {data.header.sub_label === 'Origin' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em> | </span>
                  <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em></span><br/>
                </>}
              {data.header.sub_label === 'Godown' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em> | </span>
                  <span className="fs-12"><em><strong>Lot Number: </strong>{data.header.lot_number}</em></span><br/>
                </>}
                {data.header.sub_label === 'Lot' &&
                <>
                  <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em></span><br />
                  <span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em> | </span>
                  <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
                  <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em> | </span>
                  <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em></span><br/>
                </>}
              <span className="fs-12"><strong>From </strong> {data.header.from_date} <strong> To </strong> {data.header.to_date}</span>
            </div>
          }

          {/* {data.header &&
            <div>
              {data.header.sub_label !== 'Contracts' && <span className="fs-12"><em><strong>Purchase Ac: </strong>{data.header.ac_name}</em> | </span>}
              <span className="fs-12"><em><strong>Company: </strong>{data.header.company_name}</em> | </span>
              {data.header.sub_label !== 'Item' && <span><span className="fs-12"><em><strong>Item: </strong>{data.header.item}</em>{data.header.item === 'All' && ' | '}</span>{data.header.item !== 'All' && <br />} </span>}
              <span className="fs-12"><em><strong>Variety: </strong>{data.header.variety}</em> | </span>
              <span className="fs-12"><em><strong>Origin: </strong>{data.header.origin}</em> | </span>
              <span className="fs-12"><em><strong>Godown: </strong>{data.header.godown_name}</em></span>
              {data.header.lot_number && <span className="fs-12"><em> | <strong>Lot Number: </strong>{data.header.lot_number}</em></span>}<br />
              <span className="fs-12"><strong>From </strong> {data.header.from_date} <strong> To </strong> {data.header.to_date}</span>
            </div>
          } */}

          {data.balance &&
            <div className="flex-m">
              <div className="header-highlight"><div className="fs-12">Total In</div><div className="fs-16 fw-600">{data.balance[0]}</div></div>
              <div className="header-highlight"><div className="fs-12">Total Out</div><div className="fs-16 fw-600">{data.balance[1]}</div></div>
              <div className="header-highlight"><div className="fs-12">Balance</div><div className="fs-16 fw-600">{data.balance[2]}</div></div>
            </div>
          }
        </div>
        <hr className="hr-1" />
        {tableCol &&
          <table width="100%" className="text-center" >
            <tbody>
              <tr>
                {tableCol.map(item => {
                  return (
                    <td width={item['filterFieldWidth']} key={item['dataIndex']}>
                      {item['type'] === 'string' ?
                        <Input placeholder={item['filterTitle']} onChange={(e) => this.filterColumn(item['dataIndex'], e.target.value, st.holdFilterData)} />
                        :
                        <InputNumber placeholder={item['filterTitle']} step={0} className="hide-arrow w-full-imp" onChange={(e) => this.filterColumn(item['dataIndex'], e, st.holdFilterData)} />
                      }
                    </td>
                  )
                })}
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
    this.props.data && this.setState({ data: this.props.data, holdFilterData: this.props.data.data });
  }//End componentDidMount
  componentDidUpdate(prevData) { if (prevData.data !== this.props.data) { this.setState({ data: this.props.data, holdFilterData: this.props.data.data }); } }//End componentDidUpdate
}//End class
export default LedgerStockTable;