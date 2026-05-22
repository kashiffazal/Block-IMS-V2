import React, { Component } from 'react'
// import { Modal } from 'antd';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../../services';
import ScreenLoader from '../../../../externalComponents/screen-loader';

class UsedGroupList extends Component {
  constructor(props) {
    super(props);
  this.state = {
    getLoader: false,
    usedGroupList: []
  }//End state
  }//End constructor
  getUsedGroupList = () => {
    this.setState({ getLoader: true });
    HTTP('get', '/chartOfAccount/get/get_used_ac_group_list').then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ usedGroupList: res.data });
    });
  }//End function

  render() {
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '10%',
        sorter: (a, b) => a.key.localeCompare(b.key)
      }, {
        title: 'Group Name',
        dataIndex: 'group_name',
        width: '80%',
        sorter: (a, b) => a.group_name.localeCompare(b.group_name)
      }, {
        title: 'Action',
        width: '10%',
        align: 'center',
        className:'center-col',
        render: (rc, row) =>
          <div className="text-center">
            <button className="btnToLink" onClick={() => this.props.view(row.id)}><i className="fs-18 las la-table link-color" /></button>
          </div>
      }];
    const st = this.state;
    return (
      <ScreenLoader active={st.getLoader}>
        <DataTable
          columns={columns}
          label="Group List"
          desc="Please select at least one"
          dataSource={st.usedGroupList}
          filter={true}
          sizeChangerOptions={[5, 10, 20, 30, 40, 50, 100]}
          showSizeChanger={true}
          pagination={{ size: 'small' }}
        />
      </ScreenLoader>
    )//End return
  }//End render
  componentDidMount() {
    this.getUsedGroupList();
    this.props.callGet(this.getUsedGroupList);
  }//End componentDidMount
}//End class

export default UsedGroupList;