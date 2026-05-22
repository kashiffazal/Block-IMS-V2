import React, { Component } from 'react';
import { Spin, Modal } from 'antd';
import { EditTwoTone } from '@ant-design/icons';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ListService from '../../itemService';
import ExpenseForm from '../../forms/expense';

class ExpenseLog extends Component {

  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    modalVisible: false,
    listData: [],
    data_update: {}
  }//End state
  }//End constructor

  getData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_expense_list').then(res => {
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
        width: '7%',
        sorter: (a, b) => a.key - b.key,
      }, {
        title: 'Exp Category',
        dataIndex: 'name',
        width: '20%',
        sorter: (a, b) => a.name.length - b.name.length,
      }, {
        title: 'Exp Name',
        dataIndex: 'ac_name',
        width: '20%',
        sorter: (a, b) => a.ac_name.length - b.ac_name.length,
      }, {
        title: 'Abbr',
        dataIndex: 'ac_abbr',
        width: '12%',
        sorter: (a, b) => a.ac_abbr.length - b.ac_abbr.length,
      }, {
        title: 'Description',
        dataIndex: 'description',
        width: '33%',
        sorter: (a, b) => a.description.length - b.description.length,
        render: (record, row) => <div>{record ? record : '-'}</div>
      }, {
        title: 'Edit',
        dataIndex: 'status',
        align: 'center',
        width: '8%',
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
            smallTable={true}
            showSizeChanger={true}
            pagination={{ itemDetails: true, showOnSinglePage: true }}
            customFilter="true"
            customFilterLabel="Filter by"
            customFilterCol={[
              { label: 'Expense Category', value: 'name' },
              { label: 'Expense Name', value: 'ac_name' },
              { label: 'Abbreviation', value: 'ac_abbr' },
              { label: 'Description', value: 'description' }
            ]}
          />
        </Spin>
        <Modal
          width={800}
          className="hide-footer"
          maskClosable={false}
          title="Edit Expense"
          visible={st.modalVisible}
          onOk={() => this.setState({ modalVisible: false })}
          onCancel={() => this.setState({ modalVisible: false })}
          footer={[]}
          destroyOnClose={true}
        >
          {st.modalVisible &&
            <ExpenseForm
              responsive={true}
              updateData={this.state.data_update}
              closeModal={(e) => this.setState({ modalVisible: e })}
              resetRow={(e) => this.setState({ listData: ListService.resetRow(e, st.listData) })}
              updatedEpCatList={this.props.updatedEpCatList}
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
    //Update Exp Cat Name (When it's update by Exp Cat Form)
    if (prevProps.updatedEpCatListRow !== this.props.updatedEpCatListRow) {
      let data = [...this.state.listData];
      let utData = this.props.updatedEpCatListRow;
      data.forEach((d, i) => {
        if (data[i]['exp_cat_dropdown_ref_id'] === utData['id']) { data[i]['name'] = utData['name'] }
      })
      this.setState({ listData: data });
    }//end if condition
  }//End componentDidUpdate
}//End class

export default ExpenseLog;
