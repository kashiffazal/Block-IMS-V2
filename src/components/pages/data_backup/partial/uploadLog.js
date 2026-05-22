import React, { Component } from 'react';
import { withRouter } from 'react-router-dom';
import { HTTP, TableColumnFilter, InsertRowInList, DeleteRowFromList, FileDownload } from '../../../services';
import { Popconfirm, Tooltip } from 'antd';
import { BackupRestoreWarning } from '../partialServices';
import PasswordForRestoreModal from '../passwordForRestoreModal';
import DataTable from '../../../externalComponents/andt-data-table-component';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { connect } from 'react-redux';
import StorePost from '../../../../store/post';

class UploadLog extends Component {
  state = {
    loader: false,
    downloadLoader: {},
    deleteLoader: {},
    restoreLoader: {},
    passwordModal: false,
    holdRestoreParams: {},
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

  downloadBackup = (id, folderName) => {
    let downloadLoader = this.state.downloadLoader;
    downloadLoader[id] = true;
    this.setState({ downloadLoader });
    HTTP('post', '/dataBackup/post/download/folderName/' + folderName).then(res => {
      downloadLoader[id] = false;
      this.setState({ downloadLoader });
      if (!res) return false;
      FileDownload(res.data.path, res.data.fileName);
    });
  }//End function

  deleteBackup = (id, folderName, status) => {
    let deleteLoader = this.state.deleteLoader;
    deleteLoader[id] = true;
    this.setState({ deleteLoader });
    HTTP('post', '/dataBackup/post/delete/folderName/' + folderName + '/id/' + id + '/oldStatus/' + status).then(res => {
      deleteLoader[id] = false;
      this.setState({ deleteLoader });
      if (!res) return false;
      this.setState({ data: DeleteRowFromList(this.state.data, id) });
      this.props.newDataForDelete(res.data);
    });
  }//End function

  backupRestoreWarning = (id, folderName) => {
    BackupRestoreWarning(() => this.setState({ passwordModal: true, holdRestoreParams: { id, folderName } }));
  }//End function

  restoreBackup = (values) => {
    values.id = this.state.holdRestoreParams.id
    values.folderName = this.state.holdRestoreParams.folderName;
    let restoreLoader = this.state.restoreLoader;
    restoreLoader[values.id] = true;
    this.setState({ restoreLoader });
    HTTP('post', '/dataBackup/post/import/', values).then(res => {
      restoreLoader[values.id] = false;
      this.setState({ restoreLoader });
      if (!res) return false;
      this.signOut();
    });
  }//End function

  signOut = () => {
    this.props.history.push(process.env.PUBLIC_URL + '/login');
    localStorage.removeItem(window.appLocalStorage);
    setTimeout(() => {
      this.props.post_stv('profile_data', null);
      this.props.post_stv('ud', {});
    }, 1000);
    HTTP('get', '/login/get/signOut').then(res => { })//End http service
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
        title: 'Backup Date & Time',
        dataIndex: 'backupCreatedDate_formatted',
        width: '16%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.backupCreatedDate.localeCompare(b.backupCreatedDate),
        ...TableColumnFilter('backupCreatedDate_formatted')
      }, {
        title: 'Uploaded By',
        dataIndex: 'name',
        width: '13%',
        sorter: (a, b) => a.name.localeCompare(b.name),
        ...TableColumnFilter('name')
      }, {
        title: 'Upload Date & Time',
        dataIndex: 'inserted_date_formatted',
        width: '16%',
        align: 'center',
        className:'center-col',
        sorter: (a, b) => a.inserted_date.localeCompare(b.inserted_date),
        ...TableColumnFilter('inserted_date_formatted')
      }, {
        title: 'Action',
        width: '10%',
        align: 'center',
        render: (a, b) =>
          <ScreenLoader inline={true} tip="Please Wait..." active={st.downloadLoader[b.id] || st.restoreLoader[b.id] || st.deleteLoader[b.id]}>
            <div className="text-center">
              <Tooltip title="Download">
                <button className="btnToLink action-btn" onClick={() => this.downloadBackup(b.id, b.folderName)}><i className="las la-download link-color"></i></button>
              </Tooltip>
              <i className="list_view_icon_sap las la-redo"></i>
              <Popconfirm title="Are you sure to restore this backup？" placement="topRight" onConfirm={() => this.backupRestoreWarning(b.id, b.folderName)} okText="Yes" cancelText="No">
                <Tooltip title="Restore">
                  <button className="btnToLink action-btn"><i className="las la-sync link-color"></i></button>
                </Tooltip>
              </Popconfirm>
              <i className="list_view_icon_sap las la-redo"></i>
              <Popconfirm title="Are you sure to delete this backup？" placement="topRight" onConfirm={() => this.deleteBackup(b.id, b.folderName, b.status)} okText="Yes" cancelText="No">
                <Tooltip title="Delete">
                  <button className="btnToLink action-btn"><i className="las la-trash-alt link-color"></i></button>
                </Tooltip>
              </Popconfirm>
            </div>
          </ScreenLoader>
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
              { label: 'Backup Date & Time', value: 'backupCreatedDate_formatted' },
              { label: 'Uploaded By', value: 'name' },
              { label: 'Upload Date & Time', value: 'inserted_date_formatted' }
            ]}
          />
        </ScreenLoader>
        <PasswordForRestoreModal
          show={st.passwordModal}
          onClose={() => this.setState({ passwordModal: false })}
          onFinish={this.restoreBackup}
          closeBtn={() => this.setState({ passwordModal: false, holdRestoreParams: {} })}
          loading={st.restoreLoader[st.holdRestoreParams.id]}
        />
      </div>
    )//End return
  }//End render
  componentDidMount() { this.getData('upload'); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.newData !== this.props.newData)) {
      this.setState({ data: InsertRowInList(this.props.newData, this.state.data) });
    }//End if condition
  }//End componentDidMount


}//End class
export default connect('', StorePost)(withRouter(UploadLog));