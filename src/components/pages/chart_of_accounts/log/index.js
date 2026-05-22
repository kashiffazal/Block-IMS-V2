import React, { Component } from 'react';
import { Tabs, Modal, Popconfirm } from 'antd';
import { HTTP, InsertRowInList, UpdateRowInList, DeleteRowFromList } from '../../../services';
import ScreenLoader from '../../../externalComponents/screen-loader';
import DataTable from '../../../externalComponents/andt-data-table-component';
import COAFormModal from '../form/formModal';
import COAListTreeView from './treeview';
import OPBalance from './opBalance';
import COAViewDetails from './viewDetails';

import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';

const { TabPane } = Tabs;

class COAList extends Component {
  constructor(props) {
    super(props)
    this.state = {
      loader: false,
      deleteLoader: {},
      deleteSingleLoader: false,
      makeEmptyViewDataOnDelete: false,
      // getItemLoader: false,
      data: null,
      accountTypeList: {},
      //treeViewData: null,
      treeViewCOADetails: null,
      showDetailModal: false,
      detailData: {},
      showEditModal: false,
      editModalDataId: {}
    }//End state
  }//End constructor

  get_data = () => {
    this.setState({ loader: true });
    this.props.getListLoader(true);
    var allowDefaultAc = this.props.stv.st.dst.coa.showDefaultAc;// - Show/Hide default account like sukri ext
    HTTP('get', '/chartOfAccount/get/get_list/allowDefaultAc/' + allowDefaultAc).then(res => {
      this.setState({ loader: false });
      this.props.getListLoader(false);
      if (!res) { return false; }
      this.setState({ data: res.data, accountTypeList: res.accountType });
      this.props.getListData(res.data);//Pass COA list into OP Balance Modal
    });
  }//End function

  // get_item_details = (rowData, edit = false, treeView = false, justUpdate = false) => {
  //   //Reset TreeView detail state
  //   this.setState({ treeViewCOADetails: null, getItemLoader: false });
  //   //is_item_fields must be true and itemData must be empty
  //   if (rowData.is_item_fields === 'true' && (rowData.item_details_hold_previous !== rowData.item_details)) {
  //     let id = rowData.id;
  //     this.setState({ getItemLoader: true });
  //     HTTP('get', '/chartOfAccount/get/get_details/' + id).then(res => {
  //       this.setState({ getItemLoader: false });
  //       if (!res) { return false; }
  //       //console.log(res.data);
  //       rowData.itemData = res.data;
  //       //This is to check change in condition
  //       rowData.item_details_hold_previous = rowData.item_details;
  //       //console.log(rowData.itemData);
  //       this.updateDBData(rowData);
  //       if (!justUpdate) {
  //         if (treeView) {
  //           this.setState({ treeViewCOADetails: rowData });
  //         } else {
  //           if (edit) {
  //             this.setState({ editModalData: rowData });
  //           } else {
  //             this.setState({ detailData: rowData });
  //           }//End if condition
  //         }//End if condition
  //       }//End if condition
  //     });
  //   }//End if condition
  // }//End function

  delete_account = (accountId) => {
    // alert('pending'); 
    let deleteLoader = this.state.deleteLoader;
    deleteLoader[accountId] = true;
    this.setState({ deleteLoader, deleteSingleLoader: true });
    HTTP('get', '/chartOfAccount/post/deleteAccount/' + accountId).then(res => {
      deleteLoader[accountId] = false;
      this.setState({ deleteLoader, deleteSingleLoader: false });
      if (!res) { return false; }
      if (res.failedDeleteStatus) {
        Modal.info({
          title: res.msgTitle,
          width: 590,
          content: (
            <table width="100%">
              <tbody>
                {
                  Object.keys(res.data).map(key => {
                    return (
                      <tr key={key}>
                        <td width="20%" valign="top"><strong>{key}:</strong></td>
                        <td width="80%" valign="top">{res.data[key].join(', ')}</td>
                      </tr>
                    )
                  })}
              </tbody>
            </table>
          ),
          onOk() { },
        });
      } else {
        this.setState({ data: DeleteRowFromList(this.state.data, accountId), makeEmptyViewDataOnDelete: true }, () => {
          this.setState({ makeEmptyViewDataOnDelete: false })
        });
      }//End if condition
    });
  }//End function

  updateDBData = (data) => {
    //console.log(data);
    this.setState({ data: UpdateRowInList(data, this.state.data) });
  }//End if condition


  render() {
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '6%',
        sorter: (a, b) => a.key - b.key
      }, {
        title: 'Account Name',
        dataIndex: 'ac_name',
        width: '42%',
        sorter: (a, b) => a.ac_name.localeCompare(b.ac_name)
      }, {
        title: 'Account Abbr',
        dataIndex: 'ac_abbr',
        width: '12%',
        sorter: (a, b) => a.ac_abbr.localeCompare(b.ac_abbr)
      }, {
        title: 'Account Type',
        dataIndex: 'type',
        width: '10%',
        sorter: (a, b) => a.type.localeCompare(b.type)
      }, {
        title: 'Account Group',
        dataIndex: 'group_name',
        width: '10%',
        sorter: (a, b) => a.group_name.localeCompare(b.group_name),
        render: (record) => record === 'z0' ? '-' : record
      }, {
        title: 'Category',
        dataIndex: 'category_name',
        width: '10%',
        sorter: (a, b) => a.category_name.localeCompare(b.category_name),
        render: (record) => record === 'z0' ? '-' : record
      }, {
        title: 'Action',
        dataIndex: 'status',
        width: '10%',
        align: 'center',
        render: (record, row) =>
          <ScreenLoader active={this.state.deleteLoader[row.id]} inline={true} tip="Loading...">
            <div className="text-center">
              <button title="View Details" className="btnToLink" onClick={() => this.setState({ detailData: row, showDetailModal: true })}><i className="fs-18 las la-table link-color" /></button>
              <i className="list_view_icon_sap las la-redo" />
              <button title="Edit" className="btnToLink" onClick={() => this.setState({ editModalDataId: row.id, showEditModal: true })}><i className="fs-18 las la-edit link-color" /></button>
              <i className="list_view_icon_sap las la-redo" />
              {row.default_ac === 'true' ?
                <i className="fs-17 las la-comment-slash link-color" title="Unable to delete default account" />
                :
                <Popconfirm title="Are you sure to delete this Account?" placement="topRight" onConfirm={() => this.delete_account(row.id)} okText="Yes" cancelText="No">
                  <button title="Delete" className="btnToLink" onClick={() => { }}><i className="fs-18 las la-window-close link-color" /></button>
                </Popconfirm>
              }
            </div>
          </ScreenLoader>
      }];
    const st = this.state;
    return (
      <React.Fragment>
        <Tabs type="card" className="coa_list_tabs tabExtraBarMobileWebView" tabBarExtraContent={this.props.tabBarExtraContent}>
          <TabPane tab={<span><i className="las la-list" /> Tree View</span>} key="1">
            <span className="tab-container">
              <COAListTreeView
                treeViewData={st.data}
                listData={st.data}
                accountTypeList={st.accountTypeList}
                // onClickItem={(rowData) => this.get_item_details(rowData, false, true)}
                detailView={st.treeViewCOADetails}
                // getItemLoader={st.getItemLoader}
                updateCOAData={(vl) => this.updateDBData(vl)}
                deleteCOAData={(accountId) => this.delete_account(accountId)}
                deleteLoaderStatus={st.deleteSingleLoader}
                makeEmptyViewDataOnDelete={st.makeEmptyViewDataOnDelete}
                loader={st.loader}
                // callGetItemDetailsFunc={(rowData) => this.get_item_details(rowData, false, false, true)}
              />
            </span>
          </TabPane>
          <TabPane tab={<span><i className="las la-th-list" /> List View</span>} key="2">
            <span className="tab-container">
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
                    { label: 'Account Name', value: 'ac_name' },
                    { label: 'Abbreviation', value: 'ac_abbr' },
                    { label: 'Account Type', value: 'type' },
                    { label: 'Account Group', value: 'group_name' },
                    { label: 'Category', value: 'category_name' }
                  ]}
                />
              </ScreenLoader>
            </span>
          </TabPane>
          <TabPane tab={<span><i className="las la-book" /> OP Balances</span>} key="3">
            <div className="tab-container"><OPBalance listData={st.data} /></div>
          </TabPane>
        </Tabs>
        <Modal
          width={800}
          centered={true}
          maskClosable={false}
          className="hide-footer"
          title="Account Details"
          visible={st.showDetailModal}
          onCancel={() => this.setState({ showDetailModal: false })}
        >
          <COAViewDetails id={st.detailData.id}
          // loader={st.getItemLoader}
          />
        </Modal>
        <COAFormModal visible={st.showEditModal} onClose={() => this.setState({ showEditModal: false })} id={st.editModalDataId} updateCOAData={this.updateDBData} />
      </React.Fragment>
    )//End Return statement
  }//End End Render
  componentDidMount() { this.get_data(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if (prevProps.updateList !== this.props.updateList) {
      this.setState({ data: InsertRowInList(this.props.updateList, this.state.data) }, () => {
        //this.setTreeViewArr();
        // this.get_item_details(this.props.updateList, false, false, true);
      });
    }//end if condition
  }//End componentDidUpdate
}//End class

export default connect(StoreGet)(COAList);