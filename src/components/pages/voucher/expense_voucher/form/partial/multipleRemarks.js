import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import { AntInput } from '../../../../../externalComponents/antd-fields';
import MFS from '../../../../../services/multiple_field_services';
import { GetObjectFromArr } from '../../../../../services';

class MultipleRemarks extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1],
      fieldValues: {},
      disabledOnMaxAmount: false,
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.createRemarksAndTotal(this.state.fieldValues);
    });
  }//End function

  createRemarksAndTotal = (data) => {
    let remarks = '';
    let totalAmount = 0;
    data.amount && Object.keys(data.amount).map((d, i) => {
      remarks = remarks + ' ' + (data.ac_name && GetObjectFromArr(data.ac_name[d], 'id', this.props.data).ac_name) + ' ' + (data.amount && data.amount[d]) + ',';
      totalAmount = totalAmount + (data.amount ? data.amount[d] : 0);
      return true;
    });
    this.setState({ disabledOnMaxAmount: (totalAmount >= this.props.maxAmount) }, () => {
      this.props.submitDisabled((totalAmount > this.props.maxAmount));
    });
    this.props.onChange(this.state.fieldValues, remarks.slice(0, -1));
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.formValues.multi_remarks) {
      let data = this.props.formValues.multi_remarks;
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.fp.setFieldsValue(set.formValObj);
        this.createRemarksAndTotal(data);
      })
    }//End if condition
  }//End if condition

  render() {
    const data = this.props.data;
    // const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    return (
      <React.Fragment>
        <b>Remarks</b>
        <hr className="hr-2" />
        {rowArr.map((item, index) => {
          return (
            <Row gutter={window.rowGutter} key={index}>
              <Col lg={8} md={8} sm={24} xs={24}>
                <AntInput type="select" label="Account" name={`ac_name%${item}`} options={data} setValueLabel={['id', 'ac_name']} filter={true}
                  onChange={(e) => this.onChangeVal(`ac_name%${item}`, e)}
                />
              </Col>
              <Col lg={8} md={8} sm={24} xs={24}>
                <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" placeholder="e.g. 750" name={`amount%${item}`}
                  onChange={(e) => this.onChangeVal(`amount%${item}`, e)}
                  max={this.props.maxAmount ? this.props.maxAmount : undefined}
                />
              </Col>
              <Col lg={8} md={8} sm={24} xs={24}>
                <Row gutter={10} className="m-b-15">
                  <Col lg={12} md={12} sm={12} xs={12}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                      onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}
                      disabled={MFS.addDisabled(rowArr, index) || this.state.disabledOnMaxAmount}
                    >Add <i className="las la-plus-circle m-l-3" /></Button>
                  </Col>
                  <Col lg={12} md={12} sm={12} xs={12}>
                    <Button className="w-full btn_label_space btn_side_by_side" type="dashed"
                      disabled={MFS.lessDisabled(rowArr)}
                      onClick={() => {
                        let rr = MFS.removeRow(rowArr, index, fv, item);
                        this.setState({ rowArr: rr[0], fieldValues: rr[1] })
                        this.createRemarksAndTotal(fv);
                      }}>Less <i className="las la-minus-circle m-l-3" /></Button>
                  </Col>
                </Row>
              </Col>
            </Row>

          )
        })}
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) { this.setFieldsOnLoad() }//End if condition
  }//End componentDidMount

}//End Class
export default MultipleRemarks;