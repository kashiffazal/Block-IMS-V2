import React, { useState, useEffect } from 'react';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { Input, InputNumber } from 'antd';
// import { GetObjectFromArr } from '../../../services';

function LedgerStockTableAllOnAccount(pr) {
  const [data, setData] = useState({});
  const [holdFilterData, setHoldFilterData] = useState([]);
  const [holdFilteredCol, setHoldFilteredCol] = useState({});

  // Function to filter data in the table based on column and keyword
  const filterColumn = (col, keyword, arr) => {
    keyword = keyword ? keyword.toString().toUpperCase() : '';
    let updatedHoldFilteredCol = { ...holdFilteredCol };
    let stData = { ...data };

    // Set all columns in state array
    Object.keys(arr[0]).forEach(item => {
      if (!updatedHoldFilteredCol[item]) {
        updatedHoldFilteredCol[item] = '';
      }
    });

    updatedHoldFilteredCol[col] = keyword; // Set selected column

    // Filter data
    let filteredData = arr.filter((item) => {
      // console.log(item);
      if (item[col].toString().toUpperCase().indexOf(keyword) > -1) {
        return (
          item['onAccount_ac_name'].toUpperCase().indexOf(updatedHoldFilteredCol['onAccount_ac_name']) > -1 &&
          item['item_name'].toUpperCase().indexOf(updatedHoldFilteredCol['item_name']) > -1 &&
          item['variety_title'].toUpperCase().indexOf(updatedHoldFilteredCol['variety_title']) > -1 &&
          item['origin'].toUpperCase().indexOf(updatedHoldFilteredCol['origin']) > -1 &&
          item['godown_name'].toUpperCase().indexOf(updatedHoldFilteredCol['godown_name']) > -1 &&
          item['ac_name'].toUpperCase().indexOf(updatedHoldFilteredCol['ac_name']) > -1 &&
          item['total_quantity_in'].toString().toUpperCase().indexOf(updatedHoldFilteredCol['total_quantity_in']) > -1 &&
          item['total_quantity_out'].toString().toUpperCase().indexOf(updatedHoldFilteredCol['total_quantity_out']) > -1 &&
          item['balance'].toString().toUpperCase().indexOf(updatedHoldFilteredCol['balance']) > -1
        );
      } else {
        return false;
      }
    });

    stData.data = filteredData;
    setData(stData);
    setHoldFilteredCol(updatedHoldFilteredCol);
  };

  useEffect(() => {
    if (pr.data) {
      setData(pr.data);
      setHoldFilterData(pr.data.data);
    }//End if condition
  }, [pr.data]);

  return (
    <div>
      {data && (
        <div className="ledger-container">
          <div className="flex-sb">
            {data.header && (
              <div>                
                <span className="fs-15 fw-500">Stock Balance of</span>
                {/* <br/> */}
                <span className="fs-15"> {data.header.stock_balance_of}</span>
                <br />
                <span className="fs-12">
                  <strong>Till Date </strong> {data.header.to_date}
                </span>
              </div>
            )}
            {data.balance && (
              <div className="flex-m">
                <div className="header-highlight">
                  <div className="fs-12">Total In</div>
                  <div className="fs-16 fw-600">{data.balance[0]}</div>
                </div>
                <div className="header-highlight">
                  <div className="fs-12">Total Out</div>
                  <div className="fs-16 fw-600">{data.balance[1]}</div>
                </div>
                <div className="header-highlight">
                  <div className="fs-12">Balance</div>
                  <div className="fs-16 fw-600">{data.balance[2]}</div>
                </div>
              </div>
            )}
          </div>
          <hr className="hr-1" />
          {data.tableCol && (
            <table width="100%" className="text-center">
              <tbody>
                <tr>
                  {data.tableCol.map((item) => {
                    return (
                      <td width={item['filterFieldWidth']} key={item['dataIndex']}>
                        {item['type'] === 'string' ? (
                          <Input
                            placeholder={item['filterTitle']}
                            onChange={(e) => filterColumn(item['dataIndex'], e.target.value, holdFilterData)}
                          />
                        ) : (
                          <InputNumber
                            placeholder={item['filterTitle']}
                            step={0}
                            className="hide-arrow w-full-imp"
                            onChange={(e) => filterColumn(item['dataIndex'], e, holdFilterData)}
                          />
                        )}
                      </td>
                    );
                  })}
                </tr>
              </tbody>
            </table>
          )}
          <DataTable columns={data.tableCol} dataSource={data.data} pagination={false} scroll={{ y: 464 }} />
        </div>
      )}
    </div>
  );//End return
}//End function

export default LedgerStockTableAllOnAccount;
