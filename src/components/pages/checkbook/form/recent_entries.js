import React, { Component } from 'react'
import { HTTP } from '../../../services';
import ScreenLoader from '../../../externalComponents/screen-loader';
import DataTable from '../../../externalComponents/andt-data-table-component';
import ListServices from '../../create_accounts_list/itemService';

class CheckBookRecentHistory extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    data: []
  }//End state
  }//End constructor

  getRecentEntries = () => {
    this.setState({ loader: false });
    HTTP('get', '/chequeBook/get/recentEntries').then(res => {
      this.setState({ loader: false });
      if (!res) return false;
      this.setState({ data: res.data });
    });
  }//End function

  render() {
    const columns = [
      {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '22%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        render: (text, row) => row.rep_code ? row.rep_code : row.tr_code
      },
      {
        title: 'Date',
        dataIndex: 'tr_date',
        width: '20%',
        sorter: (a, b) => a.tr_date.localeCompare(b.tr_date),
      }, {
        title: 'Received From',
        dataIndex: 'received_from',
        width: '40%',
        sorter: (a, b) => a.received_from.localeCompare(b.received_from),
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        width: '18%',
        align: 'right',
        // sorter: (a, b) => a.amount_decimal.localeCompare(b.amount),
        sorter: (a, b) => a.amount - b.amount
        // render: (text) => FormatNumber(text, true)

      }];
    return (
      <div>
        <b>Recent Entries</b>
        <hr className="hr-2" />
        <ScreenLoader active={this.state.loader}>
          <DataTable
            columns={columns}
            styleType={2}
            dataSource={this.state.data}
            pagination={false}
          />
        </ScreenLoader>
      </div>
    )//End return
  }//End render
  componentDidMount() { this.getRecentEntries(); }//End componentDidMount
  componentDidUpdate(prevProps){
    if (prevProps.insertedNewData !== this.props.insertedNewData) { 
      // console.log(this.props.insertedNewData);
      this.setState({ data: ListServices.resetList(this.props.insertedNewData, this.state.data) });

    }//end if condition
  }//End componentDidUpdate
}//End class

export default CheckBookRecentHistory;