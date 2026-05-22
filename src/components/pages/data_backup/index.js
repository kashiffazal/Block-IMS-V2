import React, { Component } from 'react';
import { Button, Tabs, Modal, Form, Progress } from 'antd';
import Fade from 'react-reveal/Fade';
import PageTitle from '../mutual/pageTitle';
import { HTTP } from '../../services';
import UploadFile from '../../externalComponents/antd-upload-file-component';
import { AntInput } from '../../externalComponents/antd-fields';
import ModalGeneral from '../mutual/modalGeneral';

import BackupLog from './partial/backupLog';
import UploadLog from './partial/uploadLog';
import RestoreLog from './partial/restoreLog';
import DeleteLog from './partial/deleteLog';
import './styles.less';

const { TabPane } = Tabs;

class ImportBackup extends Component {
  state = {
    loader: false,
    showExportBackupModal: false,
    newData: [],
    newUpload: [],
    newDataForDelete: {},
    showUploadModal: false,
    uploadProgress: 0,
    uploadLoader: false
  }//End state

  formRef = React.createRef();
  formRefExport = React.createRef();

  exportBackup = (values) => {
    this.setState({ loader: true });
    HTTP('post', '/dataBackup/post/export/se/ig', values).then(res => {
      this.setState({ loader: false });
      if (!res) return false;
      this.setState({ newData: res.data, showExportBackupModal: false });
    });
  }//End function

  uploadBackupFile = (values) => {
    this.setState({ uploadLoader: true });
    HTTP('post', '/dataBackup/post/upload/', values, false, false, this.setUploadProgress).then(res => {
      this.setState({ uploadLoader: false });
      if (!res) return false;
      this.setState({ newUpload: res.data, showUploadModal: false, uploadProgress: 0 })
    });
  }//End function

  setUploadProgress = (e, a) => {
    this.setState({ uploadProgress: e });
    // console.log(e, a);
  }//End function



  render() {
    const st = this.state;
    return (
      <div className="backup-container">
        <PageTitle
          titleIcon="las la-cloud-upload-alt"
          titleSpan="Data"
          titleHeading="Backup"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and staffs."
          breadcrumb={[
            { icon: 'database', label: 'DB Backup' },
            { iconLas: 'las la-cloud-upload-alt', label: 'Data Backup' }
          ]}
          render={
            <Button type="primary" className="backup-btn" onClick={() => this.setState({ showExportBackupModal: true })} loading={st.loader}><i className="lab la-cloudversify pos-relative top-2 fs-24" /> &nbsp; Backup Now</Button>
          }
        />
        <div className="container">
          <Tabs type="card" defaultActiveKey="1" tabBarExtraContent={
            <Button type="link" onClick={() => this.setState({ showUploadModal: true })}
              style={{ top: '-8px', padding: '0px', height: '20px' }}>
              <i className="las la-upload fs-16 pos-relative top-1" /> &nbsp;Upload Backup
            </Button>
          }>
            <TabPane tab={<span><i className="las la-server" /> Backups</span>} key="1">
              <BackupLog newData={st.newData} newDataForDelete={(e) => this.setState({ newDataForDelete: e })} />
            </TabPane>
            <TabPane tab={<span><i className="las la-upload" /> Uploads Log</span>} key="2">
              <UploadLog newData={st.newUpload} newDataForDelete={(e) => this.setState({ newDataForDelete: e })} />
            </TabPane>
            <TabPane tab={<span><i className="las la-history" /> Restore Log</span>} key="3">
              <RestoreLog />
            </TabPane>
            <TabPane tab={<span><i className="las la-times-circle" /> Delete Log</span>} key="4">
              <DeleteLog newData={st.newDataForDelete} />
            </TabPane>
          </Tabs>

          <ModalGeneral
            show={st.showUploadModal}
            close={() => this.setState({ showUploadModal: false })}
            width={520}
            noTitle={true}
            render={
              <Form className="form form-style-1" autofill="false" ref={this.formRef} layout="vertical" onFinish={this.uploadBackupFile}>
                <UploadFile
                  formProps={this.formRef.current}
                  name="upload-backup"
                  title={'Click to Upload or, drag and drop the Backup File'}
                  accept={'.zip'}
                  restrictExtension={'zip'}
                  fileSize={'100'}
                  disabled={st.uploadLoader}
                />
                <p><strong>Note:</strong> This dialog is just to upload a backup file, <strong>NOT</strong> for restoring, After uploading you have to restore it by clicking <strong>Restore Link</strong> from <strong>Uploads Log</strong>.</p>
                <Fade collapse when={st.uploadLoader}>
                  <div className="backup-upload-modal-container">
                    <div>Uploading Backup File {st.uploadProgress}%</div>
                    <Progress strokeColor={{ from: '#108ee9', to: '#87d068', }} percent={st.uploadProgress} status="active" />
                  </div>
                </Fade>
                <Button htmlType="submit" type="primary" className="w-full" loading={st.uploadLoader}>Upload Backup File</Button>
              </Form>
            }
          />


          <ModalGeneral
            show={st.showExportBackupModal}
            close={() => this.setState({ showExportBackupModal: false })}
            width={320}
            noTitle={true}
            render={
              <Form className="form form-style-1" autofill="false" ref={this.formRefExport} layout="vertical" onFinish={this.exportBackup}>
                <button type="button" className="hide-header-close-btn btnToLink" disabled={st.loader} onClick={() => this.setState({ showExportBackupModal: false })}><i className="las la-times" /></button>
                <AntInput label="Backup Title" placeholder="Please type backup title" name="backup_title" />
                <Button htmlType="submit" size="large" type="primary" className="w-full" loading={st.loader}>Backup Now</Button>
              </Form>
            }
          />

        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default ImportBackup;