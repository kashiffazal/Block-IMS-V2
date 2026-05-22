import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Row, Col, Modal, Spin, Button } from 'antd';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { HTTP } from '../../../services';
import MultiGroup from './partials/multiGroup';
import UsedGroupList from './partials/usedGroupList';
import ViewDetails from './partials/viewDetails';
import './styles.less';
// import { post } from 'jquery';

class ReportingGroupView extends Component {
  constructor(props) {
    super(props);
  this.state = {
    listData: [],
    loader: false,
    postLoader: false,
    getLoader: false,
    viewMakeGroupModal: false,
    viewDetailModal: false,
    viewType: '',
    viewGroupAcData: [],
    selectedData: [],
    selectedGroups: {},
    getCallFunction: null,
    resetCallFunction: null,
    holdFunParamsAfterDeleteForView: {}
  }//End state
  }//End constructor

  bulkAction = (data, action) => {
    //console.log(data);
    //console.log(action);
    if (action === 'group') {
      // this.addInGroups(data['selectedRows']); 
      this.setState({ viewMakeGroupModal: true, selectedData: data['selectedRows'] })
    }//End if condition
    if (action === 'view') { this.viewGroupDetails(data['selectedRows']); }
  }//End function

  addInGroups = (data = false, callBack = false) => {
    let selectedData = data ? data : this.state.selectedData;
    let selectedGroup = this.state.selectedGroups;

    let filterSelectedData = [];
    selectedData.forEach(i => { filterSelectedData.push(i.id) })
    selectedData = filterSelectedData;

    let postData = { selectedData: JSON.stringify(selectedData), selectedGroup: JSON.stringify(selectedGroup) };
    this.setState({ postLoader: true });
    HTTP('post', '/chartOfAccount/post/post_ac_grouping', postData).then(res => {
      this.setState({ postLoader: false });
      if (!res) { return false; }
      this.setState({ viewMakeGroupModal: false });
      this.state.getCallFunction();//Get User grup list again
      if (callBack) { callBack(); }
    });
  }//End function

  viewGroupDetails = (data = false, groupId = false) => {
    this.setState({ holdFunParamsAfterDeleteForView: { data, groupId } });
    if (data) {
      let filterSelectedData = [];
      data.forEach(i => { filterSelectedData.push({ id: i.id, name: i.ac_name }) })
      data = filterSelectedData;
    }//End if condition
    this.setState({ viewDetailModal: true });
    this.setState({ getLoader: true });
    let postObj = {};
    postObj.data = data ? JSON.stringify(data) : '';
    postObj.groupId = groupId ? groupId : '';
    //console.log(postObj);
    HTTP('post', '/chartOfAccount/get/get_used_ac_group_details', postObj).then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      // console.log(res);
      this.setState({ viewGroupAcData: res.data, viewType: res.type });
    });
  }//End function

  removeAcOrGroup = (groupId, coaId, subGroupId, type) => {
    //console.log(groupId, coaId, subGroupId, type);
    //return false;
    this.setState({ getLoader: true });
    HTTP('get', '/chartOfAccount/post/deleteAcOrGroup/groupId/' + groupId + '/coaId/' + coaId + '/subGroupId/' + subGroupId + '/type/' + type).then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      // console.log(res);
      this.viewGroupDetails(this.state.holdFunParamsAfterDeleteForView.data, this.state.holdFunParamsAfterDeleteForView.groupId);
      this.state.getCallFunction();
      //this.setState({ viewGroupAcData: res.data, viewType: res.type });
    });
  }//End function


  render() {
    const columns = [
      {
        title: 'Account Name',
        dataIndex: 'ac_name',
        width: '35%',
        sorter: (a, b) => a.ac_name.localeCompare(b.ac_name)
      }, {
        title: 'Abbr',
        dataIndex: 'ac_abbr',
        width: '15%',
        sorter: (a, b) => a.ac_abbr.localeCompare(b.ac_abbr)
      }, {
        title: 'Type',
        dataIndex: 'type',
        width: '15%',
        sorter: (a, b) => a.type.localeCompare(b.type)
      }, {
        title: 'Action',
        width: '15%',
        align: 'center',
        render: (rc, row) =>
          <div className="text-center">
            <button className="btnToLink" onClick={() => this.viewGroupDetails([row])}><i className="fs-18 las la-table link-color" /></button>
            <i className="list_view_icon_sap las la-redo" />
            <button className="btnToLink" onClick={() => this.setState({ viewMakeGroupModal: true, selectedData: [row] })}><i className="fs-18 las la-layer-group link-color" /></button>
          </div>
      }];
    const st = this.state;
    return (
      <React.Fragment>
        <PageTitle
          titleIcon="las la-object-group"
          titleSpan="Reporting A/C Group"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-folder-open', label: 'Report' },
            { iconLas: 'las la-layer-group', label: 'Groups' },
            { iconLas: 'las la-object-group', label: 'Reporting A/C Group' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/reportingGroup')}><i className="fs-18 las la-object-ungroup pos-relative top-2" /> &nbsp;Create Group</Button>
            </div>
          }
        />

        <Row gutter={window.rowGutter}>
          <Col lg={12} md={24} sm={24} xs={24} className="coaMakeGroupAc">
            <div className="container">
              <Spin spinning={st.loader} tip="Loading, Please wait">
                <DataTable
                  className="pagination-absolute"
                  columns={columns}
                  label="Group Account(s)"
                  desc="Please select at least one"
                  dataSource={st.listData}
                  sizeChangerOptions={[5, 10, 20, 30, 40, 50, 100]}
                  customFilter="true"
                  customFilterLabel="Filter by"
                  customFilterCol={[
                    { label: 'Account Name', value: 'ac_name' },
                    { label: 'Abbr', value: 'ac_abbr' },
                    { label: 'Type', value: 'type' }
                  ]}
                  showSizeChanger={true}
                  pagination={{ size: 'small' }}
                  bulkAction={[
                    { 'label': 'Make as Group', 'value': 'group', 'bulkActionMsg': 'Are you sure to add selected account(s) into group(s)?' },
                    { 'label': 'View Details', 'value': 'view', 'bulkActionMsg': 'Are you sure to view group details for selected account(s)?' }
                  ]}
                  bulkActionHandler={(rows, value) => this.bulkAction(rows, value)}
                  rowSelection={true}
                />
              </Spin>
            </div>
          </Col>
          <Col lg={12} md={24} sm={24} xs={24} className="coaMakeGroupAc">
            <div className="container">
              <UsedGroupList view={(groudId) => this.viewGroupDetails(false, groudId)} callGet={(callBack) => this.setState({ getCallFunction: callBack })} />

              <Modal
                width={st.selectedData.length > 1 ? 900 : 550}
                maskClosable={false}
                title="Account(s) Grouping"
                className="hide-footer coaGroupModalForm"
                visible={st.viewMakeGroupModal}
                onCancel={() => this.setState({ viewMakeGroupModal: false }, () => { st.resetCallFunction() })}
              >
                <MultiGroup
                  data={st.selectedData}
                  onChange={(e) => this.setState({ selectedGroups: e })}
                  onCancel={() => this.setState({ viewMakeGroupModal: false })}
                  postLoader={st.postLoader}
                  onAdd={(callBacl) => this.addInGroups(false, callBacl)}
                  onLoad={(callBack) => this.setState({ resetCallFunction: callBack })}
                />
              </Modal>


              <Modal
                //width={st.selectedData.length > 1 ? 900 : 550}
                maskClosable={false}
                title="View Details"
                className="hide-footer"
                visible={st.viewDetailModal}
                onCancel={() => this.setState({ viewDetailModal: false })}
              >
                <Spin spinning={st.getLoader} tip="Loading, Please wait">
                  <ViewDetails data={st.viewGroupAcData} viewType={st.viewType} rag={(a, b, c, d) => this.removeAcOrGroup(a, b, c, d)} />
                </Spin>
              </Modal>
            </div>
          </Col>
        </Row>
      </React.Fragment>
    )//End return
  }//End render
  componentDidMount() {

    this.setState({ loader: true });
    HTTP('get', '/reportingAssignGroups/get').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      //console.log(res.data);
      this.setState({ listData: res.data });
    });


    // let purchase_coa = [];
    // this.props.listData.forEach(i => {
    //   if (i.ac_category_ref_id === '4') {
    //     purchase_coa.push(i);
    //   }
    // })
    // this.setState({ listData: purchase_coa })
    // console.log(purchase_coa);
    // console.log(this.props.listData);
  }//End componentDidMount
}//End class

export default ReportingGroupView;