import React, { Component } from 'react'
import { Button, Modal, Form, Row, Col, Tooltip } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import MFS from '../../../services/multiple_field_services';
import { HTTP, GetObjectFromArr } from '../../../services';
import ScreenLoader from '../../../externalComponents/screen-loader';


class FormFilterModal extends Component {
  state = {
    rowArr: [1],
    fieldValues: {},
    dataList: [],
    visible: false,
    selectedColObj: {},
    selectedLogOpeObj: {},
    getLoader: false,
    logicalOperator: [],
    conditionOperator: [],
    isSetFilter: false
  }//End state
  formRefFilter = React.createRef();

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      // this.props.onChange(this.state.fieldValues);
    });
  }//End function

  // setFieldsOnLoad = () => {
  //   if (this.props.formValues.filters) {
  //     let data = this.props.formValues.filters;
  //     // let data = {
  //     //   broker_ref_id: { 1: '11', 2: '10' },
  //     //   brokery_type_ref_id: { 1: '2', 2: '4' },
  //     //   brokery: { 1: 0.5, 2: 2500 }
  //     // }
  //     // this.setState({ fieldValues: data });
  //     // let set = MFS.loadDataOnMount(data);
  //     let set = MFS.loadDataOnMount(data);
  //     this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
  //       this.formRefFilter.current.setFieldsValue(set.formValObj);
  //     })
  //   }//End if condition
  // }//End if condition

  getList = (entries_from) => {
    // entries_from = '1';
    if (!entries_from) { return false; }
    this.formRefFilter.current && this.formRefFilter.current.resetFields();
    this.setState({ getLoader: true, rowArr: [1] });
    HTTP('get', '/reporting/get/getAdvanceFilterList/' + entries_from).then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      // console.log(res.data);
      this.setState({
        dataList: res.data.data,
        logicalOperator: res.data.logicalOperator,
        conditionOperator: res.data.conditionOperator
      })
    });
  }//End function 

  getColumnDataForValue = (item, value) => {
    if (!value) { return false }
    //Reset field
    let obj = {};
    obj[`value%${item}`] = '';
    obj[`logicalOperator%${item}`] = '';
    this.formRefFilter.current.setFieldsValue(obj);
    //Set dropdown
    var selectedColObj = this.state.selectedColObj;
    var selectedLogOpeObj = this.state.selectedLogOpeObj;
    let selectedColumn = GetObjectFromArr(value, 'value', this.state.dataList);
    selectedColObj[item] = selectedColumn.data;
    selectedLogOpeObj[item] = this.state.logicalOperator[selectedColumn.operator];
    this.setState({ selectedColObj, selectedLogOpeObj });
    this.onChangeVal(`mode%${item}`, selectedColumn.mode);
    this.onChangeVal(`columnName%${item}`, selectedColumn.label.toLowerCase());
    this.onChangeVal(`leftJoinParent%${item}`, selectedColumn.leftJoinParent);
    this.onChangeVal(`lessCol%${item}`, selectedColumn.lessCol);
  }//End function

  submitForm = () => {
    // let d = this.state.fieldValues;
    // let condition = Object.keys(d.column).map(sr => { return ('mt.'+d.column[sr] + ' ' + d.logicalOperator[sr] + " '" + d.value[sr] + "' " + ((d.conditionOperator && d.conditionOperator[sr]) ? d.conditionOperator[sr] + ' ' : '')); })
    // condition = condition.join('');
    // console.log(condition);
    this.setState({ isSetFilter: true, visible: false });
    this.props.onChange(this.state.fieldValues);
  }//End function

  resetFilter = () => {
    this.setState({ isSetFilter: false, rowArr: [1], fieldValues: {} });
    this.formRefFilter.current && this.formRefFilter.current.resetFields();
    this.props.onChange('');
  }//End function

  render() {
    const st = this.state;
    const data = st.dataList;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    return (
      <div>
        <Button className={`${st.isSetFilter ? 'w-78-per' : 'w-100-per'} m-b-10 transaction-none`} size="small" htmlType="button" type={st.isSetFilter ? 'primary' : 'dashed'} onClick={() => this.setState({ visible: !st.visible })}>
          <span className="fs-12">{st.isSetFilter ? <span><i className="las la-edit" /> Edit Filters</span> : 'Add Advance Filters'}</span>
        </Button>
        {st.isSetFilter &&
          <Tooltip placement="right" title="Remove filters">
            <Button className="w-20-per m-b-10 m-l-2" size="small" htmlType="button" type="primary" onClick={() => this.resetFilter()}>
              <span className="fs-14 pos-relative top-1"><i className="las la-times-circle" /></span>
            </Button>
          </Tooltip>
        }
        <Modal
          title="Advance Filters"
          visible={st.visible}
          onCancel={() => this.setState({ visible: !st.visible })}
          footer={null}
          width={960}
        >
          <Form layout="vertical" ref={this.formRefFilter} onFinish={this.submitForm} className="form-style-1" autoComplete="off">
            <ScreenLoader active={st.getLoader} inline={true} tip="Loading...">
              <Row gutter={window.rowGutter} type="flex">
                {rowArr.map((item, index) => {
                  return (
                    <React.Fragment key={index}>
                      <Col lg={5} md={8} sm={12} xs={24}>
                        <AntInput type="select" label="Column" name={`column%${item}`} options={data} filter={true}
                          onChange={(e) => {
                            this.onChangeVal(`column%${item}`, e);
                            this.getColumnDataForValue(item, e);
                          }}
                        />
                      </Col>
                      <Col lg={5} md={8} sm={12} xs={24}>
                        <AntInput type="select" label="Operator" name={`logicalOperator%${item}`} options={st.selectedLogOpeObj[item]} filter={true}
                          onChange={(e) => this.onChangeVal(`logicalOperator%${item}`, e)}
                        />
                      </Col>
                      <Col lg={5} md={8} sm={12} xs={24}>
                        {(fv['mode'] && fv['mode'][item]) ?
                          <React.Fragment>
                            {(fv['mode'][item] === 'string' || fv['mode'][item] === 'json') &&
                              <AntInput type="select" label="Value" name={`value%${item}`} options={st.selectedColObj[item]} filter={true} onChange={(e) => this.onChangeVal(`value%${item}`, e)} />
                            }
                            {(fv['mode'][item] === 'stringType') &&
                              <AntInput label="Value" name={`value%${item}`} onChange={(e) => this.onChangeVal(`value%${item}`, e)} placeholder={`Type ${fv['columnName'][item]}`} />
                            }
                            {(fv['mode'][item] === 'int' || fv['mode'][item] === 'jsonInt' || fv['mode'][item] === 'intLess') &&
                              <AntInput type="number" step={0} className="hide-arrow" label="Value" name={`value%${item}`} onChange={(e) => this.onChangeVal(`value%${item}`, e)} placeholder={`Type ${fv['columnName'][item]}`} />
                            }
                            {(fv['mode'][item] === 'date') &&
                              <AntInput type="datepicker" disabledNextDate label="Value" name={`value%${item}`} onChange={(e) => this.onChangeVal(`value%${item}`, e)} placeholder="Please select date" />
                            }
                            {(fv['mode'][item] === 'time') &&
                              <AntInput type="timepicker" label="Value" name={`value%${item}`} onChange={(e) => this.onChangeVal(`value%${item}`, e)} placeholder="Please select time" />
                            }
                          </React.Fragment>
                          :
                          <AntInput type="select" label="Value" name={`value%${item}`} options={[]} />
                        }
                      </Col>
                      <Col lg={5} md={16} sm={7} xs={24}>
                        <AntInput type="select" label="Condition" name={`conditionOperator%${item}`} options={st.conditionOperator} filter={true}
                          onChange={(e) => this.onChangeVal(`conditionOperator%${item}`, e)}
                          noRequired={!(rowArr.length > item)}
                        />
                      </Col>
                      <Col lg={4} md={8} sm={5} xs={24}>
                        <Row gutter={10} className="m-b-15">
                          <Col lg={12} md={12} sm={12} xs={12}>
                            <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                              onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
                              disabled={MFS.addDisabled(rowArr, index) || data.partialReceived}
                            ><i className="las la-plus-circle fs-20 m-t-2" /></Button>
                          </Col>
                          <Col lg={12} md={12} sm={12} xs={12}>
                            <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                              disabled={MFS.lessDisabled(rowArr) || data.partialReceived}
                              onClick={() => {
                                let rr = MFS.removeRow(rowArr, index, fv, item);
                                this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                              }}><i className="las la-minus-circle fs-20 m-t-2" /></Button>
                          </Col>
                        </Row>
                      </Col>
                    </React.Fragment>
                  )
                })}
              </Row>
            </ScreenLoader>
            <hr className="hr-1" />
            <div className="text-right">
              <Button className="m-t-10" htmlType="submit" size="large" type="primary" disabled={st.getLoader}>Set Filters</Button>
            </div>
          </Form>
        </Modal>
      </div >
    )//End return
  }//End render
  componentDidMount() {
    // this.setFieldsOnLoad();
    this.getList(this.props.entriesFrom);
  }//End componentDidMount
  componentDidUpdate(prevProps) {
    // if ((prevProps.data !== this.props.data)) { this.setFieldsOnLoad() }//End if condition
    if (this.props.entriesFrom && (prevProps.entriesFrom !== this.props.entriesFrom)) {
      this.getList(this.props.entriesFrom);
      this.resetFilter();
    }//End if condition
  }//End componentDidMount
}//End class
export default FormFilterModal;