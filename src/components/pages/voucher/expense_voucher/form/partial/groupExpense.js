import React, { Component } from 'react';
import { Row, Col } from 'antd';
import { AntInput } from '../../../../../externalComponents/antd-fields';
import { HTTP } from '../../../../../services';
import MFS from '../../../../../services/multiple_field_services';
// import { singleObjSum, GetObjectFromArr } from '../../../../services';

class GroupExpense extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      rowArr: [],
      fieldValues: {},
      data: [],
      // toggleResetFields: true
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange('paid_to_multi', this.state.fieldValues);
      // console.log(this.state.fieldValues);
      // this.state.fieldValues.amount_re && this.props.totalAmount(singleObjSum(this.state.fieldValues.amount_re));
    });
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.formValues.paid_to_multi) {
      let data = this.props.formValues.paid_to_multi;
      // data['cheque_date'] && Object.keys(data['cheque_date']).forEach(item => {
      //   data['cheque_date'][item] = (data['cheque_date'][item] && data['cheque_date'][item] !== '-') ? moment(data['cheque_date'][item]) : '';
      // });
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
      })
    }//End if condition
  }//End if condition

  getDataByExpGroup = (groupId) => {
    this.props.onChange('group_ref_id', groupId);
    this.props.onChange('paid_to_multi', '');
    //If it's in edit then fetch just these account not others
    let fv = this.props.formValues;
    let groupEXPAcRefIds = (fv.paid_to_multi_ref_id && fv.id) ? fv.paid_to_multi_ref_id : '';

    this.setState({ loader: true, fieldValues: {} });
    HTTP('get', '/expenseVoucher/get/getExpensesListByGroup/id/' + groupId + '/groupEXPAcRefIds/' + groupEXPAcRefIds).then(res => {
      this.setState({ loader: false });
      if (!res) return false;
      // console.log(res);
      this.setState({ rowArr: res.accountsCountInArr, data: res.data }, () => {
        // this.props.onChange('group_exp_ac_ref_ids', res.groupAcRefIds);
        this.state.data.forEach((item, i) => {
          this.onChangeVal(`paid_to%${i + 1}`, item.value);
          this.onChangeVal(`amount%${i + 1}`, '');
          //Set Form Fields value
          let formObj = {};
          res.data.forEach((item, i) => { formObj[`paid_to%${i + 1}`] = item.label; })
          this.props.fp.setFieldsValue(formObj);
        })
      });
    });
  }//End function

  render() {
    const data = this.props.data;
    // const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.props.formValues;
    // const st = this.state;
    return (
      <React.Fragment>
        <AntInput type="select" label='Expense Group' name='group_ref_id' options={data.exp_group_list} filter={true}
          onChange={(e) => { this.getDataByExpGroup(e) }}
          disabled={fv.id}
        />
        {/* <button type="button" onClick={() => this.setState({ toggleResetFields: false }, () => { 
          this.setState({ toggleResetFields: true })
           })
        }>dd</button> */}

        {rowArr.map((item, index) => {
          return (
            <Row gutter={window.rowGutter} key={index}>
              <Col lg={16} md={8} sm={12} xs={24}>
                {/* {st.data[index] && st.data[index].label} */}
                <AntInput label='Paid To' name={`paid_to%${item}`} disabled={true} />
              </Col>
              <Col lg={8} md={8} sm={12} xs={24}>
                <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Amount" placeholder="e.g. 1500" name={`amount%${item}`} comma={true}
                  onChange={(e) => this.onChangeVal(`amount%${item}`, e)}
                  noRequired={true}
                />
              </Col>
            </Row>
          )
        })}
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    if (prevProps.formValues.paid_to_multi !== this.props.formValues.paid_to_multi) {
      this.setFieldsOnLoad()
    }//End if condition
    if ((prevProps.formValues.group_ref_id !== this.props.formValues.group_ref_id) && this.props.data.groupEXPAcRefIds) {
      this.setState({ data: this.props.data.groupEXPAcRefIds }, () => {
        // console.log(this.props.data.groupEXPAcRefIds);
        //Set Form Fields value
        let formObj = {};
        this.state.data.forEach((item, i) => { formObj[`paid_to%${i + 1}`] = item.label; })
        this.props.fp.setFieldsValue(formObj);
      })
    }//End if condition
  }//End componentDidMount
}//End Class
export default GroupExpense;