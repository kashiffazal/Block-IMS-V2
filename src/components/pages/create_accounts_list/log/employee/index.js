import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import EmployeeForm from '../../forms/employee';
import ViewDetails from './viewDetails';

class EmployeeLog extends Component {

  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    modalVisible: false,
    data_update: {},
    modalViewVisible: false,
    viewData: {}
  }//End state
  }//End constructor

  getData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_employee_list').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      //console.log(res);
      this.setState({ listData: res.data });
    });
  }//End function

  componentDidMount() { this.getData(); }//End componentDidMount

  render() {
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      }, {
        title: 'Company',
        dataIndex: 'company_name',
        width: '19%',
        sorter: (a, b) => a.company_name.length - b.company_name.length,
      }, {
        title: 'Employee',
        dataIndex: 'ac_name',
        width: '13%',
        sorter: (a, b) => a.ac_name.length - b.ac_name.length,
      }, {
        title: 'Abbreviation',
        dataIndex: 'ac_abbr',
        width: '13%',
        sorter: (a, b) => a.ac_abbr.length - b.ac_abbr.length,
      }, {
        title: 'Description',
        dataIndex: 'description',
        width: '42%',
        sorter: (a, b) => a.description.length - b.description.length,
        render: (record, row) => <div>{record ? record : '-'}</div>
      }, {
        title: 'Edit',
        dataIndex: 'status',
        align: 'center',
        width: '8%',
        render: (record, row) =>
          <div>
            <button className="btnToLink" onClick={() => this.setState({ viewData: { ...row }, modalViewVisible: true })}>
              <i className="fs-18 las la-table link-color"></i>
            </button>
            <i className="list_view_icon_sap las la-redo"></i>
            <button className="btnToLink" onClick={() => this.setState({ data_update: { ...row }, modalVisible: true })}>
              <i className="fs-18 las la-edit link-color"></i>
            </button>
          </div>
      }];
    const st = this.state;
    const pr = this.props;
    return (
      <div>
        <Spin tip="Loading..." spinning={st.loader}>
          <DataTable
            columns={columns}
            styleType={2}
            dataSource={st.listData}
            showSizeChanger={true}
            pagination={{ itemDetails: true, showOnSinglePage: true }}
            customFilter="true"
            customFilterLabel="Filter by"
            customFilterCol={[
              { label: 'Company Name', value: 'company_name' },
              { label: 'Employee Name', value: 'ac_name' },
              { label: 'Abbreviation', value: 'ac_abbr' },
              { label: 'Description', value: 'description' }
            ]}
          />
        </Spin>
        <Modal
          // width={800}
          className="hide-footer"
          maskClosable={false}
          title="Edit Employee"
          visible={st.modalVisible}
          onOk={() => this.setState({ modalVisible: false })}
          onCancel={() => this.setState({ modalVisible: false })}
          footer={[]}
          destroyOnClose={true}
        >
          {st.modalVisible &&
            <EmployeeForm
              responsive={true}
              updateData={this.state.data_update}
              closeModal={(e) => this.setState({ modalVisible: e })}
              resetRow={(e) => this.setState({ listData: ListService.resetRow(e, st.listData) })}
              geSubGroupData={pr.geSubGroupData}
              getSubGroupLoader={pr.getSubGroupLoader}
              subGroupList={pr.subGroupList}
            />
          }
        </Modal>
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="View Employee Details"
          visible={st.modalViewVisible}
          onOk={() => this.setState({ modalViewVisible: false })}
          onCancel={() => this.setState({ modalViewVisible: false })}
          footer={[]}
        >
          <ViewDetails data={st.viewData} subGroupList={pr.subGroupList} />
        </Modal>
      </div>
    )//End Return statement
  }//end End Render
  componentDidUpdate(prevProps) {
    if (prevProps.updateList !== this.props.updateList) {
      //console.log(this.props.updateList);
      this.setState({
        listData: ListService.resetList(this.props.updateList, this.state.listData)
      });
    }//end if condition
  }//End componentDidUpdate
}//End class

export default EmployeeLog;
