import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import BrokerForm from '../../forms/broker';
import ViewDetails from './viewDetails';

class BrokerLog extends Component {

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
    HTTP('get', '/listCreation/get/get_broker_list').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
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
      },
      {
        title: 'Broker Name',
        dataIndex: 'ac_name',
        width: '30%',
        sorter: (a, b) => a.ac_name.length - b.ac_name.length,
        render: (record, row) => { return (<span>{record} {row.default_ac ? <span className="list-default">- Default Local Brokery Account</span> : ''} </span>) }
      }, {
        title: 'Abbreviation',
        dataIndex: 'ac_abbr',
        width: '15%',
        sorter: (a, b) => a.ac_abbr.length - b.ac_abbr.length,
      }, {
        title: 'Joint Categories',
        dataIndex: 'ac_category_ref_id_joint_names',
        width: '15%',
        sorter: (a, b) => a.ac_category_ref_id_joint_names.length - b.ac_category_ref_id_joint_names.length,
      }, {
        title: 'Description',
        dataIndex: 'description',
        width: '27%',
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
              { label: 'Broker Name', value: 'ac_name' },
              { label: 'Abbreviation', value: 'ac_abbr' },
              { label: 'Joint Categories', value: 'ac_category_ref_id_joint_names' },
              { label: 'Description', value: 'description' }
            ]}
          />
        </Spin>
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Edit Item"
          visible={st.modalVisible}
          onOk={() => this.setState({ modalVisible: false })}
          onCancel={() => this.setState({ modalVisible: false })}
          footer={[]}
          destroyOnClose={true}
        >
          {st.modalVisible &&
            <BrokerForm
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
          title="View Broker Details"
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
      this.setState({
        listData: ListService.resetList(this.props.updateList, this.state.listData)
      });
    }//end if condition
  }//End componentDidUpdate

}//End class

export default BrokerLog;
