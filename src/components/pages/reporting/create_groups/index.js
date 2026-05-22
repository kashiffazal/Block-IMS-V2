// You can live edit this code below the import statements
import React from 'react';
import { Row, Col, Form, Button, Popconfirm, Tooltip } from 'antd';
import { HTTP, UpdateRowInList, InsertRowInList, DeleteRowFromList } from '../../../services';
import { AntInput } from '../../../externalComponents/antd-fields';
import ScreenLoader from '../../../externalComponents/screen-loader';
import PageTitle from '../../mutual/pageTitle';
import DataTable from '../../../externalComponents/andt-data-table-component';
import './style.less';

class TodoExample extends React.Component {
  constructor(props) {
    super(props)
    this.state = {
      add_loader: false,
      remove_loader: {},
      get_loader: false,
      edit_rep_group: false,
      data: []
    }//End state
  }//End constructor
  formRefReportGroup = React.createRef();

  addReportGroup = (values) => {
    let rowData = { ...values };
    // e.preventDefault();
    // this.formRef.current.validateFields(['report_group_id', 'report_group_name', 'report_group_desc'], (err, values) => {
    // if (err) { return false }//End if condition
    this.setState({ add_loader: true });
    //Replace id var name for server script
    values.id = values.report_group_id;
    delete values.report_group_id;
    values.group_name = values.report_group_name;
    delete values.report_group_name;
    values.group_desc = values.report_group_desc;
    delete values.report_group_desc;
    HTTP('post', '/reportingGroups/post/post_report_group', values).then(res => {
      this.setState({ add_loader: false, edit_report_group: false });
      if (!res) { return false; }

      //Add new posted value in state variable to show without get from DB
      let data = this.state.data;
      if (values.id) {
        // values.report_group_id = values.id;
        // values.report_group_name = values.group_name;
        // values.report_group_desc = values.group_desc;
        rowData.edit = false;
        data = UpdateRowInList(rowData, data, 'report_group_id');
      } else {
        //Add new posted value in state variable to show without get from DB
        rowData.report_group_id = res.id;
        rowData.report_group_desc = (rowData.report_group_desc ? rowData.report_group_desc : '');
        rowData.key = (data.length + 1)
        data = InsertRowInList(rowData, data);
      }//End if condition
      this.setState({ data });//Update state variable
      this.formRefReportGroup.current.resetFields();
    });
    // });
  }//End function

  removeReportGroup = (id) => {
    let remove_loader = this.state.remove_loader;
    remove_loader[id] = true;
    this.setState({ remove_loader });
    HTTP('post', '/reportingGroups/post/remove_report_group', { id: id }).then(res => {
      remove_loader[id] = false;
      this.setState({ remove_loader });
      if (!res) { return false; }
      this.setState({ data: DeleteRowFromList(this.state.data, id, 'report_group_id') });
    });
  }//End function

  fillDataForEdit = (dataObj) => {
    let data = {...this.state.data};
    this.formRefReportGroup.current.setFieldsValue(dataObj);
    for (var a = 0; a < data.length; a++) { data[a].edit = (data[a].report_group_id === dataObj.report_group_id) ? true : false; }//End for loop
    data = UpdateRowInList(dataObj, data, 'report_group_id');
    this.setState({ data });
  }//End function

  resetForm = (dataObj) => {
    let data = {...this.state.data};
    dataObj.edit = false;
    data = UpdateRowInList(dataObj, data, 'report_group_id');
    this.setState({ data });
    this.formRefReportGroup.current.resetFields();
  }//End function

  render() {
    const reportGroupColumns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Report Group Name',
        dataIndex: 'report_group_name',
        width: '25%',
        sorter: (a, b) => a.report_group_name.localeCompare(b.report_group_name),
      }, {
        title: 'Description',
        dataIndex: 'report_group_desc',
        width: '60%',
        sorter: (a, b) => a.report_group_desc.localeCompare(b.report_group_desc),
        render: (record, row) =>
          <div>
            {record ? record : '-'}
            {row.reserve && <span className="no_desc_avail">This is reserve group name</span>}
          </div>
      }, {
        title: 'Action',
        align: 'center',
        width: '10%',
        render: (rc, row) =>
          <ScreenLoader active={this.state.remove_loader[row.report_group_id]} inline={true} tip="Loading...">
            {row.edit &&
              <React.Fragment>
                <Tooltip placement="bottomRight" title={'Reset Form'}>
                  <button type="button" className="btnToLink" onClick={() => this.resetForm(row)}><i className="fs-18 link-color las la-sync" /></button>
                </Tooltip>
                <i className="list_view_icon_sap las la-redo" />
              </React.Fragment>
            }
            {!row.reserve &&
              <React.Fragment>
                <Tooltip placement="bottomRight" title={'Edit'}>
                  <button type="button" className="btnToLink" onClick={() => this.setState({ edit_report_group: true }, () => { this.fillDataForEdit(row, 'report_group') })}><i className="fs-18 link-color las la-edit" /></button>
                </Tooltip>
                <i className="list_view_icon_sap las la-redo" />
              </React.Fragment>
            }
            {!row.reserve &&
              <Popconfirm title="Are you sure to delete ths group?" okText="Yes" cancelText="No" placement="topRight" onConfirm={() => this.removeReportGroup(row.report_group_id)}>
                <Tooltip placement="bottomRight" title={'Delete'}>
                  <button type="button" className="btnToLink" ><i className="fs-18 link-color las la-times-circle" /></button>
                </Tooltip>
              </Popconfirm>
            }
          </ScreenLoader>
      }];
    const st = this.state;
    // console.log(st.data.sub_group)
    return (
      <div className="coa_report_group_container">
        <PageTitle
          titleIcon="las la-object-ungroup"
          titleSpan="Creating"
          titleHeading="Report Groups"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-folder-open', label: 'Reports' },
            { iconLas: 'las la-layer-group', label: 'Groups' },
            { iconLas: 'las la-object-ungroup', label: 'Create Group' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/reportingAssignGroup')}><i className="fs-18 las la-object-group pos-relative top-2" /> &nbsp;Assign Group</Button>
            </div>
          }
        />
        <div className="container">
          <Form layout="vertical" className="form-style-1" ref={this.formRefReportGroup} onFinish={this.addReportGroup}>
            <AntInput name="report_group_id" containerClassName="dis-none-imp" noRequired={true} />
            <Row gutter={10}>
              <Col lg={8} md={6} sm={9} xs={24}>
                <AntInput name='report_group_name' label="Report Group Name" />
              </Col>
              <Col lg={12} md={12} sm={15} xs={24}>
                <AntInput name='report_group_desc' label="Description (Optional)" noRequired={true} />
              </Col>
              <Col lg={4} md={6} sm={24} xs={24}>
                <Button loading={st.add_loader} type="primary" className="w-full m-b-15 btn_label_space " htmlType="submit">{st.edit_report_group ? 'Update' : 'Add'}</Button>
              </Col>
            </Row>
          </Form>
          <ScreenLoader active={st.get_loader}>

            <DataTable
              columns={reportGroupColumns}
              styleType={2}
              dataSource={st.data}
              showSizeChanger={true}
              pagination={{ itemDetails: true, showOnSinglePage: true }}
              customFilter="true"
              customFilterLabel="Filter by"
              customFilterCol={[
                { label: 'Report Group Name', value: 'report_group_name' },
                { label: 'Description', value: 'report_group_desc' }
              ]}
            />
          </ScreenLoader>
        </div>
      </div>
    );//End return
  }//End rander
  componentDidMount() {
    this.setState({ get_loader: true });
    HTTP('get', '/reportingGroups/get/').then(res => {
      this.setState({ get_loader: false });
      if (!res) { return false; }
      this.setState({ data: res.data })
      // console.log(res.data)
    });
  }//End componentDidMount
}//End class

export default TodoExample;
