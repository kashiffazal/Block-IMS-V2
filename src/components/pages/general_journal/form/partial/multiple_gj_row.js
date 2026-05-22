import React, { Component } from 'react';
// import { Row, Col, Button, Modal } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { FormatNumber, GetObjectFromArr, arraySum } from '../../../../services';
import { Popconfirm } from 'antd';
import $ from 'jquery';
import MFS from '../../../../services/multiple_field_services';

class MultipleGJRows extends Component {
  constructor(props) {
    super(props);
    this.state = {
      rowArr: [1, 2, 3, 4, 5, 6],
      fieldValues: {},
      total: { debit: [], credit: [] },//State to use in functions
      currentSelectedRow: 0,
    }//End state
  }//End constructor

  onChangeVal = (fieldName, fieldValue) => {
    this.setState({ fieldValues: MFS.onChange(fieldName, fieldValue, this.state.fieldValues) }, () => {
      this.props.onChange(this.state.fieldValues);
      // console.log(this.state.fieldValues);
    });
  }//End function

  setFieldsOnLoad = () => {
    if (this.props.formValues.gj_entry_data) {
      let data = this.props.formValues.gj_entry_data;
      // let data = {
      //   broker_ref_id: { 1: '11', 2: '10' },
      //   brokery_type_ref_id: { 1: '2', 2: '4' },
      //   brokery: { 1: 0.5, 2: 2500 }
      // }
      // this.setState({ fieldValues: data });
      // let set = MFS.loadDataOnMount(data);
      let set = MFS.loadDataOnMount(data);
      this.setState({ rowArr: set.rowArr, fieldValues: data }, () => {
        this.props.fp.setFieldsValue(set.formValObj)
        Object.keys(data.account_title).forEach((item, index) => {
          this.getTotal(data.debit[item], index, 'debit');
          this.getTotal(data.credit[item], index, 'credit');
        });
      })
    }//End if condition
  }//End if condition

  setMissingDRCRFieldsWithEmpty = (row) => {
    let rowArr = this.state.rowArr;
    let fieldValues = this.state.fieldValues;
    rowArr.forEach(item => {
      if (!fieldValues.debit) { fieldValues.debit = {} };
      if (!fieldValues.credit) { fieldValues.credit = {} };
      if (item <= row) {
        if (!fieldValues.debit[item]) { fieldValues.debit[item] = ''; }
        if (!fieldValues.credit[item]) { fieldValues.credit[item] = ''; }
      }//End if condition
    });
  }//End function

  selectRow = (index) => {
    let rowArr = this.state.rowArr;
    //@Reset all .value and .field classes style
    $('.field').css('display', 'none');
    $('.value').css('display', 'block');
    $('.dataRow').removeClass('highlight-row');
    //@Set all field as display block
    this.setState({ currentSelectedRow: index }, () => {
      if (this.state.rowArr.length !== this.state.currentSelectedRow) {
        $('.row' + index + ' td .field').css('display', 'block');
        $('.row' + index + ' td .value').css('display', 'none');
        $('.row' + index).addClass('highlight-row');
        //@Set previous description into selected row
        if (index !== 0 && !this.props.fp.getFieldValue(`description%${rowArr[index]}`)) {
          var preData = {};
          var preAccount = this.props.fp.getFieldValue(`account_title%${rowArr[index - 1]}`);
          //# Set Description from previous
          preData[`description%${rowArr[index]}`] = preAccount ? this.props.fp.getFieldValue(`description%${rowArr[index - 1]}`) : '';
          //# Set Debit or Credit by calculation of debit credit balance
          var creditForNext = arraySum(this.state.total.debit) ? (arraySum(this.state.total.debit) - arraySum(this.state.total.credit)) : this.props.fp.getFieldValue(`debit%${rowArr[index - 1]}`);
          var debitForNext = '';
          if (creditForNext < 0) {
            //@ If credit is negative then set debit with this amount as positive
            debitForNext = Math.abs(creditForNext);//Negative to Positive
            creditForNext = '';
          }//End if condition
          //@ Set Debit / Credit Files
          creditForNext = preAccount ? creditForNext : '';
          debitForNext = preAccount ? debitForNext : '';
          preData[`credit%${rowArr[index]}`] = creditForNext;
          preData[`debit%${rowArr[index]}`] = debitForNext;
          this.onChangeVal(`credit%${rowArr[index]}`, creditForNext);
          this.onChangeVal(`debit%${rowArr[index]}`, debitForNext);
          this.onChangeVal(`description%${rowArr[index]}`, preData[`description%${rowArr[index]}`]);
          this.setMissingDRCRFieldsWithEmpty(rowArr[index]);
          //@ Set Total for both
          if (preAccount) {
            this.getTotal(preData[`credit%${rowArr[index]}`], index, 'credit');
            this.getTotal(preData[`debit%${rowArr[index]}`], index, 'debit');
          }//End if condition
          this.props.fp.setFieldsValue(preData);
        }//End if condition
      }//End if condition
    });
  }//End function

  selectRowNext = (key, shiftKey, currentIndex, firstRow = false) => {
    let index = firstRow ? 0 : this.state.currentSelectedRow;
    document.getElementById("inputFocusNext" + currentIndex).value = "";
    if (key === 'Tab' && shiftKey) {
      if (currentIndex !== index) { this.selectRow(index - 1); }
    } else if (key === 'Tab' && !shiftKey) {
      if (currentIndex !== (index - 1)) {
        if (!firstRow) {
          this.selectRow(index + 1);
        } else { this.setState({ currentSelectedRow: 0 }, () => { this.selectRow(0); }) }//End if condition
      }//End if conditions
    }//End if condition
  }//End function

  unSelectRow = () => {
    //Reset all .value and .field classes style
    $('.field').css('display', 'none');
    $('.value').css('display', 'block');
    $('.dataRow').removeClass('highlight-row');
  } //End if condition

  resetDebitOrCredit = (fieldName) => {
    let formObj = {};
    formObj[fieldName] = '';
    this.props.fp.setFieldsValue(formObj);
    this.onChangeVal(fieldName, '');
  }//End if condition

  getTotal = (e, index, keyword, remove = false) => {
    let total = this.state.total;
    if (remove) {
      total[keyword].splice(index, 1);//Delete debit/credit amount from total state
    } else {
      total[keyword][index] = e ? e : 0;
    }//End if condition
    this.setState({ total });
  }//End function

  resetShowTotal = () => {
    this.setState({ total: { debit: [], credit: [] }, fieldValues: {} }, () => {
      // console.log(this.state.fieldValues);
    });
  }//End function

  render() {
    const st = this.state;
    const coaList = this.props.coaList;
    const fp = this.props.fp;
    const rowArr = this.state.rowArr;
    const fv = this.state.fieldValues;
    return (
      <table border="0">
        <thead onClick={() => this.unSelectRow()}>
          <tr>
            <th className="text-right">#</th>
            <th>Account</th>
            <th className="text-right">Debit</th>
            <th className="text-right">Credit</th>
            <th >Description</th>
            <th>-</th>
          </tr>
        </thead>
        <tbody className="form-rows">
          {fp && rowArr.map((item, index) => {
            let accountTitle = GetObjectFromArr(fp.getFieldValue(`account_title%${item}`), 'id', coaList).ac_name;
            return (
              <tr key={index} id={'row' + index} className={'dataRow row' + index}>
                <td className="text-right" onClick={() => { this.selectRow(index) }}>{index + 1}</td>
                <td onClick={() => { this.selectRow(index) }}>
                  <div className="value"><span className="accountTitle" title={accountTitle}>{accountTitle}</span></div>
                  <div className="field first">
                    <AntInput type="select" name={`account_title%${item}`} options={coaList} setValueLabel={['id', 'ac_name']} filter={true}
                      onChange={(e) => this.onChangeVal(`account_title%${item}`, e)}
                      noRequired={(!fp.getFieldValue(`debit%${item}`) && !fp.getFieldValue(`credit%${item}`))}
                    />
                  </div>
                </td>
                <td onClick={() => { this.selectRow(index) }}>
                  <div className="value text-right">{FormatNumber(fp.getFieldValue(`debit%${item}`))}</div>
                  <div className="field"><AntInput type="number" comma={true} className="hide-arrow number-text-right" name={`debit%${item}`} step={0} onChange={(e) => {
                    this.onChangeVal(`debit%${item}`, e);
                    this.getTotal(e, index, 'debit');
                    this.resetDebitOrCredit(`credit%${item}`);//Remove Credit Field
                    this.getTotal(0, index, 'credit');//Remove Credit amount from total
                  }} noRequired={(!fp.getFieldValue(`account_title%${item}`)) || (fp.getFieldValue(`credit%${item}`))} /></div>
                </td>
                <td onClick={() => { this.selectRow(index) }}>
                  <div className="value text-right">{FormatNumber(fp.getFieldValue(`credit%${item}`))}</div>
                  <div className="field"><AntInput type="number" comma={true} className="hide-arrow number-text-right" name={`credit%${item}`} step={0} onChange={(e) => {
                    this.onChangeVal(`credit%${item}`, e);
                    this.getTotal(e, index, 'credit');
                    this.resetDebitOrCredit(`debit%${item}`);//Remove Debit Field
                    this.getTotal(0, index, 'debit');//Remove Debit amount from total
                  }} noRequired={(!fp.getFieldValue(`account_title%${item}`)) || (fp.getFieldValue(`debit%${item}`))} /></div>
                </td>
                <td onClick={() => { this.selectRow(index) }}>
                  <div className="value">{fp.getFieldValue(`description%${item}`)}</div>
                  <div className="field"><AntInput name={`description%${item}`} noRequired={!fp.getFieldValue(`account_title%${item}`)} onChange={(e) => this.onChangeVal(`description%${item}`, e)} /></div>
                </td>
                <td>
                  {(st.rowArr.length - 1) === index ?
                    <button className="btnToLink addRow" type="button" onClick={() => this.setState({ rowArr: MFS.addRow(rowArr) })}><i className="las la-plus fs-18" /></button>
                    :
                    <Popconfirm
                      title="Are you sure delete this row?"
                      placement="topRight"
                      onConfirm={() => {
                        let rr = MFS.removeRow(rowArr, index, fv, item);
                        this.setState({ rowArr: rr[0], fieldValues: rr[1] });
                        this.getTotal(0, index, 'debit', true);
                        this.getTotal(0, index, 'credit', true);
                      }}
                      okText="Yes"
                      cancelText="No"
                    >
                      <span className="inputFocusNextContainer"><input type="text" className="inputFocusNext" id={"inputFocusNext" + index} onKeyDown={(e) => this.selectRowNext(e.code, e.shiftKey, index)} /></span>
                    </Popconfirm>
                  }
                </td>
              </tr>
            )
          })}
          <tr className="dataRowTotal" onClick={() => this.unSelectRow()}>
            <td></td>
            <td className="text-right totalLabel">Total</td>
            <td className="text-right totalLabel">{arraySum(st.total.debit, true) > 0 ? FormatNumber(arraySum(st.total.debit, true)) : '0.00'}</td>
            <td className="text-right totalLabel">{arraySum(st.total.credit, true) > 0 ? FormatNumber(arraySum(st.total.credit, true)) : '0.00'}</td>
            <td></td>
            <td></td>
          </tr>
        </tbody>
      </table>
    );//End return
  }//End render

  componentDidMount() { this.setFieldsOnLoad() }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.coaList !== this.props.coaList)) { this.setFieldsOnLoad() }//End if condition
  }//End componentDidMount

}//End Class
export default MultipleGJRows;