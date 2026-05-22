import React, { Component } from 'react'
import { Button, Popover } from 'antd';
import { HTTP, FileDownload, objectSeparateInstance } from '../../../services';

const ButtonGroup = Button.Group;

class Export extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loaderPdf: false,
      loaderExcel: false,
      loaderCSV: false,
      orientationPopupVisible: false
    }//End state
  }//End constructor
  exportReports = (exportIn, orientation) => {
    this.setState({ orientationPopupVisible: false });
    if (exportIn === 'excel') { this.setState({ loaderExcel: true }); }//End i condition
    if (exportIn === 'csv') { this.setState({ loaderCSV: true }); }//End i condition
    if (exportIn === 'pdf') {
      if (this.props.reportResponseType === 'pdf') {
        FileDownload(this.props.filePath, this.props.fileName);
        return false;
      } else {
        this.setState({ loaderPdf: true });
      }//End if condition 
    }//End i condition

    //Set otherData variable
    let otherData = '';
    if (this.props.otherData) {
      otherData = objectSeparateInstance(this.props.otherData);//Make another instance
      if (otherData.data) {//If table data is exists then delete these data to reduce post size
        delete otherData.data.data;
        delete otherData.data.tableCol
      }//End if condition
      otherData = JSON.stringify(otherData);
    }//End if condition
    // console.log(otherData);

    let pdfOtherData = this.props.tableData ? JSON.stringify(this.props.tableData) : '';
    let sortedCol = this.props.sortedCol ? JSON.stringify(this.props.sortedCol) : '';
    let postObj = { type: exportIn, fileName: this.props.fileName, pdfOtherData: pdfOtherData, otherData: otherData, sortedCol: sortedCol, reportResponseType: this.props.reportResponseType, orientation: orientation };
    // console.log(postObj);
    HTTP('post', '/reporting/post/export/', postObj).then(res => {
      this.setState({ loaderCSV: false, loaderExcel: false, loaderPdf: false });
      if (!res) { return false; }
      // console.log(res);
      FileDownload(res.filePath, res.fileName);
      //console.log(res.data);
      //Services.fileDownload(res.path, res.fileName);
    });
  }//End function

  render() {
    const st = this.state;
    const pr = this.props;
    return (
      <ButtonGroup className="exportBtnContainerForiFrame flex-c-m">
        <Popover
          content={
            <div className="flex-sb">
              <Button size="small" className="w-48-per fs-12-imp" onClick={() => this.exportReports('pdf', 'L')}>
                <i className="las la-file-alt fs-14 p-b-4 pos-relative top--1" style={{ transform: 'rotate(270deg)' }} /> L
              </Button>
              <Button size="small" className="w-48-per fs-12-imp" onClick={() => this.exportReports('pdf', 'P')}>
                <i className="las la-file-alt fs-14 p-r-4 pos-relative top-1" /> P
              </Button>
            </div>
          }
          title="Orientation"
          trigger="click"
          open={st.orientationPopupVisible}
          
        >
          <Button disabled={st.loaderExcel || st.loaderCSV} loading={st.loaderPdf} onClick={() => this.setState({ orientationPopupVisible: true })}>
            {pr.icon && <i className="las la-file-pdf" />} PDF
          </Button>
        </Popover>
        <Button disabled={st.loaderPdf || st.loaderCSV} loading={st.loaderExcel} onClick={() => this.exportReports('excel')}>
          {pr.icon && <i className="las la-file-excel" />} XLS
        </Button>
        <Button disabled={st.loaderPdf || st.loaderExcel} loading={st.loaderCSV} onClick={() => this.exportReports('csv')}>
          {pr.icon && <i className="las la-file-csv" />} CSV
        </Button>
      </ButtonGroup>
    )//End return
  }//End render
}//End class
export default Export;