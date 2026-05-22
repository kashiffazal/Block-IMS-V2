import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import { EditTwoTone } from '@ant-design/icons';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import GodownForm from '../../forms/godown';

class GodownLog extends Component {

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
    HTTP('get', '/listCreation/get/get_godown_list').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      this.setState({ listData: res.data });
      this.props.getGodownList(res.data,false);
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
        title: 'Godown Name',
        dataIndex: 'godown_name',
        width: '30%',
        sorter: (a, b) => a.godown_name.length - b.godown_name.length,
      }, {
        title: 'Abbreviation',
        dataIndex: 'godown_abbr',
        width: '15%',
        sorter: (a, b) => a.godown_abbr.length - b.godown_abbr.length,
      }, {
        title: 'Description',
        dataIndex: 'godown_desc',
        width: '45%',
        sorter: (a, b) => a.godown_desc.length - b.godown_desc.length,
        render: (record, row) => <div>{record ? record : '-'}</div>
      }, {
        title: 'Edit',
        dataIndex: 'status',
        align: 'center',
        width: '5%',
        render: (record, row) =>
          <div>
            <button className="btnToLink" onClick={() => this.setState({ data_update: { ...row }, modalVisible: true })}>
              {/* <Icon type="edit" theme="twoTone" className="fs-18" /> */}
<EditTwoTone className="fs-18"/>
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
              { label: 'Godown Name', value: 'godown_name' },
              { label: 'Abbreviation', value: 'godown_abbr' },
              { label: 'Description', value: 'godown_desc' }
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
            <GodownForm
              responsive={true}
              updateData={this.state.data_update}
              closeModal={(e) => this.setState({ modalVisible: e })}
              resetRow={(e) => this.setState({ listData: ListService.resetRow(e, st.listData) }, () => this.props.getGodownList(this.state.listData,e))}
            />
          }
        </Modal>
      </div>
    )//End Return statement
  }//end End Render

  componentDidUpdate(prevProps) {
    if (prevProps.updateList !== this.props.updateList) {
      this.setState({listData: ListService.resetList(this.props.updateList, this.state.listData)}, () => {
        this.props.getGodownList(this.state.listData)
      });
    }//end if condition
  }//End componentDidUpdate

}//End class

export default GodownLog;