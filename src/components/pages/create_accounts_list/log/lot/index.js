import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import { EditTwoTone } from '@ant-design/icons';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import LotForm from '../../forms/lot';

class LotLog extends Component {
  constructor(props) {
    super(props);
    this.
      state = {
      loader: false,
      listData: [],
      modalVisible: false,
      data_update: {}
    }//End state
  }//End constructor

  getData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_lot_list').then(res => {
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
        title: 'Godown',
        dataIndex: 'godown_name',
        width: '19%',
        sorter: (a, b) => a.godown_name.length - b.godown_name.length,
      }, {
        title: 'Lot Number',
        dataIndex: 'lot_number',
        width: '13%',
        sorter: (a, b) => a.lot_number.length - b.lot_number.length,
      }, {
        title: 'Abbreviation',
        dataIndex: 'lot_abbr',
        width: '13%',
        sorter: (a, b) => a.lot_abbr.length - b.lot_abbr.length,
      }, {
        title: 'Description',
        dataIndex: 'lot_desc',
        width: '45%',
        sorter: (a, b) => a.lot_desc.length - b.lot_desc.length,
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
              { label: 'Godown Name', value: 'godown_name' },
              { label: 'Lot Number', value: 'lot_number' },
              { label: 'Abbreviation', value: 'ac_abbr' },
              { label: 'Description', value: 'description' }
            ]}
          />
        </Spin>
        <Modal
          width={800}
          className="hide-footer"
          maskClosable={false}
          title="Edit Lot"
          visible={st.modalVisible}
          onOk={() => this.setState({ modalVisible: false })}
          onCancel={() => this.setState({ modalVisible: false })}
          footer={[]}
          destroyOnClose={true}
        >
          {st.modalVisible &&
            <LotForm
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
      this.setState({
        listData: ListService.resetList(this.props.updateList, this.state.listData)
      });
    }//end if condition

    //Update Godown Name (When it's update by Godown Form Form)
    if (prevProps.updateGodownSingleData !== this.props.updateGodownSingleData) {
      let data = [...this.state.listData];
      let utData = this.props.updateGodownSingleData;
      data.forEach((d, i) => {
        if (data[i]['godown_ref_id'] === utData['id']) { data[i]['godown_name'] = utData['godown_name'] }
      })
      this.setState({ listData: data });
    }//end if condition

  }//End componentDidUpdate
}//End class

export default LotLog;
