// You can live edit this code below the import statements
import React from 'react';
import { Row, Col, Form, Button, Popconfirm, Tooltip } from 'antd';
import { HTTP, UpdateRowInList, InsertRowInList, DeleteRowFromList } from '../../services';
import { AntInput } from '../../externalComponents/antd-fields';
import ScreenLoader from '../../externalComponents/screen-loader';
import PageTitle from '../mutual/pageTitle';
import DataTable from '../../externalComponents/andt-data-table-component';
import './style.less';

class TodoExample extends React.Component {
  constructor(props) {
    super(props);
    this.state = {
      add_loader: false,
      remove_loader: {},
      get_loader: false,
      edit_sub_group: false,
      data: []
    }//End state
  }//End constructor
  formRefSubGroup = React.createRef();

  addSubGroup = (values) => {
    let rowData = { ...values };
    // e.preventDefault();
    // this.formRef.current.validateFields(['sub_group_id', 'sub_group_name', 'sub_group_desc'], (err, values) => {
    // if (err) { return false }//End if condition
    this.setState({ add_loader: true });
    //Replace id var name for server script
    values.id = values.sub_group_id;
    delete values.sub_group_id;
    values.group_desc = values.sub_group_desc;
    delete values.sub_group_desc;
    HTTP('post', '/chartOfAccount/post/post_sub_group', values).then(res => {
      this.setState({ add_loader: false, edit_sub_group: false });
      if (!res) { return false; }
      let data = this.state.data;
      if (values.id) {
        // values.sub_group_id = values.id;
        // values.sub_group_desc = values.group_desc;
        rowData.edit = false;
        data = UpdateRowInList(rowData, data, 'sub_group_id');
      } else {
        //Add new posted value in state variable to show without get from DB
        // data.push({});//Push new sub group to the beginning
        rowData.sub_group_id = res.id;
        rowData.sub_group_desc = (rowData.sub_group_desc ? rowData.sub_group_desc : '');
        rowData.key = (data.length + 1)
        data = InsertRowInList(rowData, data);

      }//End if condition
      this.setState({ data });//Update state variable
      this.formRefSubGroup.current.resetFields();
    });
    // });
  }//End function

  removeSubGroup = (id) => {
    let remove_loader = this.state.remove_loader;
    remove_loader[id] = true;
    this.setState({ remove_loader });
    HTTP('post', '/coaSubGroups/post/remove_sub_group', { id: id }).then(res => {
      remove_loader[id] = false;
      this.setState({ remove_loader });
      if (!res) { return false; }
      this.setState({ data: DeleteRowFromList(this.state.data, id, 'sub_group_id') });
    });
  }//End function

  fillDataForEdit = (dataObj) => {
    let data = { ...this.state.data };
    this.formRefSubGroup.current.setFieldsValue(dataObj);
    for (var i = 0; i < data.length; i++) { data[i].edit = (data[i].sub_group_id === dataObj.sub_group_id) ? true : false; }//End for loop
    data = UpdateRowInList(dataObj, data, 'sub_group_id');
    this.setState({ data })
  }//End function

  resetForm = (dataObj) => {
    let data = { ...this.state.data };
    dataObj.edit = false;
    data = UpdateRowInList(dataObj, data, 'sub_group_id');
    this.formRefSubGroup.current.resetFields();
    this.setState({ data })
  }//End function

  render() {
    const subGroupColumns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Sub Group Name',
        dataIndex: 'sub_group_name',
        width: '25%',
        sorter: (a, b) => a.sub_group_name.localeCompare(b.sub_group_name),
      }, {
        title: 'Description',
        dataIndex: 'sub_group_desc',
        width: '60%',
        sorter: (a, b) => a.sub_group_desc.localeCompare(b.sub_group_desc),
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
          <ScreenLoader active={this.state.remove_loader[row.sub_group_id]} inline={true} tip="Loading...">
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
                  <button type="button" className="btnToLink" onClick={() => this.setState({ edit_sub_group: true }, () => { this.fillDataForEdit(row) })}><i className="fs-18 link-color las la-edit" /></button>
                </Tooltip>
                <i className="list_view_icon_sap las la-redo" />
              </React.Fragment>
            }
            {!row.reserve &&
              <Popconfirm title="Are you sure to delete ths group?" okText="Yes" cancelText="No" placement="topRight" onConfirm={() => this.removeSubGroup(row.sub_group_id)}>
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
      <div className="coa_sub_group_container">
        <PageTitle
          titleIcon="las la-object-ungroup"
          titleSpan="Create"
          titleHeading="COA Sub Groups"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-sitemap', label: 'Accounts' },
            { iconLas: 'las la-folder', label: 'Chart of Accounts' },
            { iconLas: 'las la-object-ungroup', label: 'Create COA Sub Groups' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/chartOfAccounts')}><i className="fs-18 las la-address-book pos-relative top-2" /> &nbsp;Create Chart of Accounts</Button>
            </div>
          }
        />
        <div className="container">
          <Form layout="vertical" className="form-style-1" ref={this.formRefSubGroup} onFinish={this.addSubGroup}>
            <AntInput name="sub_group_id" containerClassName="dis-none-imp" noRequired={true} />
            <Row gutter={10}>
              <Col lg={8} md={6} sm={9} xs={24}>
                <AntInput name='sub_group_name' label="Sub Group Name" />
              </Col>
              <Col lg={12} md={12} sm={15} xs={24}>
                <AntInput name='sub_group_desc' label="Description (Optional)" noRequired={true} />
              </Col>
              <Col lg={4} md={6} sm={24} xs={24}>
                <Button loading={st.add_loader} type="primary" className="w-full m-b-15 btn_label_space " htmlType="submit">{st.edit_sub_group ? 'Update' : 'Add'}</Button>
              </Col>
            </Row>
          </Form>
          <ScreenLoader active={st.get_loader}>
            <DataTable
              columns={subGroupColumns}
              styleType={2}
              dataSource={st.data}
              showSizeChanger={true}
              pagination={{ itemDetails: true, showOnSinglePage: true }}
              customFilter="true"
              customFilterLabel="Filter by"
              customFilterCol={[
                { label: 'Sub Group Name', value: 'sub_group_name' },
                { label: 'Description', value: 'sub_group_desc' }
              ]}
            />
          </ScreenLoader>
        </div>
      </div>
    );//End return
  }//End rander
  componentDidMount() {
    this.setState({ get_loader: true });
    HTTP('get', '/coaSubGroups/get/').then(res => {
      this.setState({ get_loader: false });
      if (!res) { return false; }
      this.setState({ data: res.data })
      // console.log(res.data)
    });
  }//End componentDidMount
}//End class

export default TodoExample;
