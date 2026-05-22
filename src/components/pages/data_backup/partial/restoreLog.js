import React, { Component } from 'react'
import { HTTP, TableColumnFilter } from '../../../services';
import DataTable from '../../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../../externalComponents/screen-loader';

class RestoreLog extends Component {
  state = {
    loader: false,
    data: []
  }//End state

  getData = (status) => {
    this.setState({ loader: true });
    HTTP('post', '/dataBackup/get/index/status/' + status).then(res => {
      this.setState({ loader: false });
      if (!res) return false;
      this.setState({ data: res.data });
    });
  }//End function

  render() {
    const st = this.state;
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '4%',
        sorter: (a, b) => a.key - b.key,
      }, {
        title: 'Backup Title',
        dataIndex: 'backup_title',
        width: '21%',
        sorter: (a, b) => a.backup_title.localeCompare(b.backup_title),
        ...TableColumnFilter('backup_title')
      }, {
        title: 'DB Size',
        dataIndex: 'dbSize',
        width: '10%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.dbSizeBytes - b.dbSizeBytes,
        render: (a, b) => <span><i className="las la-database pos-relative top-1 fs-17" /> {a}</span>,
        ...TableColumnFilter('dbSize')
      }, {
        title: 'Files Size',
        dataIndex: 'filesSize',
        width: '10%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.filesSizeBytes - b.filesSizeBytes,
        render: (a, b) => <span><i className="las la-file-alt pos-relative top-1 fs-17" /> {a}</span>,
        ...TableColumnFilter('filesSize')
      }, {
        title: 'Restore Date & Time',
        dataIndex: 'inserted_date_formatted',
        width: '16%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.inserted_date.localeCompare(b.inserted_date),
        ...TableColumnFilter('inserted_date_formatted')
      }, {
        title: 'Restore By',
        dataIndex: 'name',
        width: '13%',
        sorter: (a, b) => a.name.localeCompare(b.name),
        ...TableColumnFilter('name')
      }, {
        title: 'Status',
        dataIndex: 'oldStatus',
        width: '10%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.oldStatus.localeCompare(b.oldStatus),
      }, {
        title: 'Backup Date & Time',
        dataIndex: 'backup_date_formatted',
        width: '16%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.backup_date.localeCompare(b.backup_date),
        ...TableColumnFilter('backup_date_formatted')
      }
    ];
    return (
      <div>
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
              { label: 'Backup Title', value: 'backup_title' },
              { label: 'DB Size', value: 'dbSize' },
              { label: 'Files Size', value: 'filesSize' },
              { label: 'Restore Date & Time', value: 'inserted_date_formatted' },
              { label: 'Restore By', value: 'name' },
              { label: 'Status', value: 'oldStatus' },
              { label: 'Backup Date & Time', value: 'backup_date_formatted' }
            ]}
          />
        </ScreenLoader>
      </div>
    )//End return
  }//End render
  componentDidMount() { this.getData('import'); }//End componentDidMount
}//End class
export default RestoreLog;