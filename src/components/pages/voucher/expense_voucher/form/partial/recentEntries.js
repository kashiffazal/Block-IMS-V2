import React, { Component } from 'react';
import DataTable from '../../../../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../../../../externalComponents/screen-loader';
import { HTTP } from '../../../../../services';
import ListServices from '../../../../create_accounts_list/itemService';

class EXREcentEntries extends Component {
  state = {
    getLoader: false,
    getRecentData: []
  }//End state
  getRecentEntries = () => {
    this.setState({ getLoader: true });
    HTTP('get', '/expenseVoucher/get/recentEntries').then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      this.setState({ getRecentData: res.data });
    });
  }//End function
  render() {
    const st = this.state;
    const columns = [
      {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '25%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
      },
      {
        title: 'Date',
        dataIndex: 'ex_date',
        width: '25%',
        sorter: (a, b) => a.ex_date.localeCompare(b.ex_date),
      }, {
        title: 'Ref No.',
        dataIndex: 'ref_no',
        width: '25%',
        sorter: (a, b) => a.ref_no.localeCompare(b.ref_no),
        render: (text) => text ? text : '-'
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '25%',
        align: 'right',
        sorter: (a, b) => a.amount - b.amount
        // render: (text) => FormatNumber(text, true)
      }];
    return (
      <React.Fragment>
        {!window.webviewMobile &&
          <div className="container m-t-mv-10">
            <b>Recent Entries</b>
            <hr className="hr-2" />
            <ScreenLoader active={st.getLoader}>
              <DataTable
                columns={columns}
                styleType={2}
                dataSource={st.getRecentData}
                pagination={false}
              />
            </ScreenLoader>
          </div>
        }
      </React.Fragment>
    )//End return
  }//End render
  componentDidMount() { !window.webviewMobile && this.getRecentEntries(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if (prevProps.newData !== this.props.newData) {
      this.setState({ getRecentData: ListServices.resetList(this.props.newData, this.state.getRecentData) });
    }//End if condition
  }//End ComponentDidUpdate
}//End class
export default EXREcentEntries;