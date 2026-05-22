import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import { EditTwoTone } from '@ant-design/icons';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import VarietyForm from '../../forms/variety';

class VarietyLog extends Component {

  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      modalVisible: false,
      data_update: {}
    }//End state
  }//End constructor

  getData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_variety_list').then(res => {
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
      }, {
        title: 'Item',
        dataIndex: 'item',
        width: '19%',
        sorter: (a, b) => a.item.length - b.item.length,
      }, {
        title: 'Variety',
        dataIndex: 'variety_title',
        width: '13%',
        sorter: (a, b) => a.variety_title.length - b.variety_title.length,
      }, {
        title: 'Abbreviation',
        dataIndex: 'variety_abbr',
        width: '13%',
        sorter: (a, b) => a.variety_abbr.length - b.variety_abbr.length,
      }, {
        title: 'Description',
        dataIndex: 'variety_desc',
        width: '45%',
        sorter: (a, b) => a.variety_desc.length - b.variety_desc.length,
        render: (record, row) => <div>{record ? record : '-'}</div>
      }, {
        title: 'Edit',
        dataIndex: 'status',
        align: 'center',
        width: '5%',
        render: (record, row) =>
          <div>
            <button className="btnToLink" onClick={() => this.setState({ data_update: { ...row }, modalVisible: true })}>
              {/* <Icon type="edit" theme="twoTone" className="fs-18" />  */}
              <EditTwoTone className="fs-18" />
            </button>
          </div>
      }];
    const st = this.state;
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
              { label: 'Item', value: 'item' },
              { label: 'Variety', value: 'variety_title' },
              { label: 'Abbreviation', value: 'variety_abbr' },
              { label: 'Description', value: 'variety_desc' }
            ]}
          />
        </Spin>
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Edit Variety"
          visible={st.modalVisible}
          onOk={() => this.setState({ modalVisible: false })}
          onCancel={() => this.setState({ modalVisible: false })}
          footer={[]}
          destroyOnClose={true}
        >
          {st.modalVisible &&
            <VarietyForm
              responsive={true}
              updateData={this.state.data_update}
              closeModal={(e) => this.setState({ modalVisible: e })}
              resetRow={(e) => this.setState({ listData: ListService.resetRow(e, st.listData) })}
            />
          }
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

export default VarietyLog;
