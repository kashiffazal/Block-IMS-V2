import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { FormatNumber, GetObjectFromArr } from '../../../../services';
import { Popconfirm } from 'antd';
import $ from 'jquery';

class Tbody extends Component {
  constructor(props) {
    super(props)
    this.state = {
      currentSelectedRow: 0,
      row: [0, 1, 2, 3, 4, 5],
      total: { debit: [], credit: [] },//State to use in functions
      showTotal: { debit: '0.00', credit: '0.00' },//State to use in render
      storeDeletedRowsId: []
    }//End state
  }//End constructor

  fillFieldsForEdit = async (entriesLength, data) => {
    //Set total array with all debit credit value in right index
    let total = this.state.total;
    for (var a = 0; a < entriesLength; a++) {
      if (data['debit' + a]) { total.debit.push(parseInt(data['debit' + a])) } else { total.debit.push(0) }
      if (data['credit' + a]) { total.credit.push(parseInt(data['credit' + a])) } else { total.credit.push(0) }
    }//End for loop
    this.setState({ total });
    //Set debit credit total amount
    let amount = FormatNumber(data.amount, true);
    let showTotal = this.state.showTotal;
    showTotal.debit = amount;
    showTotal.credit = amount;
    this.setState({ showTotal });
    delete data.amount;
    //Set fields by checking row count, if count is not equal as entries length then add remaining row then fill
    if (entriesLength !== this.state.row.length) {
      let count = entriesLength - this.state.row.length;
      let row = this.state.row;
      for (var i = 0; i < count; i++) { row.push(row.length); }//End for loop
      this.setState({ row }, () => { this.props.fp.setFieldsValue(data); });
    } else {
      this.props.fp.setFieldsValue(data);
    }//End if condition
  }//End function

  selectRow = (index) => {
    let row = this.state.row;
    //Reset all .value and .field classes style
    $('.field').css('display', 'none');
    $('.value').css('display', 'block');
    $('.dataRow').removeClass('highlight-row');
    //$('.row' + i).prev('tr').removeClass('highlight-row-prev');
    //Set all field as display block
    this.setState({ currentSelectedRow: index }, () => {
      if (this.state.row.length !== this.state.currentSelectedRow) {
        $('.row' + index + ' td .field').css('display', 'block');
        $('.row' + index + ' td .value').css('display', 'none');
        $('.row' + index).addClass('highlight-row');
        //$('.row' + index).prev('tr').addClass('highlight-row-prev');
        //Set previous description into selected row
        if (index !== 0 && !this.props.fp.getFieldValue('description' + row[index])) {
          var preData = {};
          var preAccount = this.props.fp.getFieldValue('account_title' + (row[index - 1]));
          preData['description' + row[index]] = preAccount ? this.props.fp.getFieldValue('description' + (row[index - 1])) : '';

          preData['credit' + row[index]] = preAccount ? this.props.fp.getFieldValue('debit' + (row[index - 1])) : '';
          preAccount && this.getTotal(preData['credit' + row[index]], index, 'credit');

          this.props.fp.setFieldsValue(preData);
        }//End if condition
      }//End if condition
    });
  }//End function

  selectRowNext = (key, shiftKey, currentIndex, firstRow = false) => {
    let index = firstRow ? 0 : this.state.currentSelectedRow;
    document.getElementById("inputFocusNext" + currentIndex).value = "";
    if (key === 9 && shiftKey) {
      if (currentIndex !== index) { this.selectRow(index - 1); }
    } else if (key === 9 && !shiftKey) {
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
  }//End if condition

  addRow = () => {
    var row = this.state.row;
    row.push(row.length);
    this.setState({ row }, () => {
      setTimeout(() => { this.selectRow(row.length - 1); }, 1)
    });
  }//End function

  getTotal = (e, index, keyword) => {
    // console.log(e, index, keyword);
    // if (!e) { return false; }
    let total = this.state.total;
    let showTotal = this.state.showTotal;
    total[keyword][index] = e ? e : 0;
    this.setState({ total }, () => {
      total = total[keyword].length > 0 ? total[keyword].reduce((a, b) => a + b) : 0.00;//Getting total from array
      if (Number.isInteger(e) || Number.isFinite(e)) {
        showTotal[keyword] = total ? total.toFixed(2).replace(/\d(?=(\d{3})+\.)/g, '$&,') : 0.00;//Formating number with comma
      } else {
        if (e) {
          showTotal[keyword] = total ? total.replace(/[A-Za-z]/g, '') : '0.00';
        } else {
          showTotal[keyword] = total ? parseInt(total).toFixed(2).replace(/\d(?=(\d{3})+\.)/g, '$&,') : 0.00;
        }//End if condition
      }//End if condition
      this.setState({ showTotal });
    });
  }//End function

  deleteRow = (index) => {
    let row = this.state.row;
    let total = this.state.total;
    let showTotal = this.state.showTotal;
    let storeDeletedRowsId = this.state.storeDeletedRowsId;
    storeDeletedRowsId.push(this.props.fp.getFieldValue('id' + row[index]));//Store deleted row id
    storeDeletedRowsId = storeDeletedRowsId.filter(function (el) { return el != null; });//Remove empty values
    row.splice(index, 1);//Delete Row
    total.debit.splice(index, 1);//Delete debit amount from total state
    total.credit.splice(index, 1);//Delete credit amount from total state
    showTotal.debit = total.debit.length > 0 ? FormatNumber(total.debit.reduce((a, b) => a + b), true) : '0.00';//Getting total from array
    showTotal.credit = total.credit.length > 0 ? FormatNumber(total.credit.reduce((a, b) => a + b), true) : '0.00';//Getting total from array
    this.setState({ row, total, showTotal, storeDeletedRowsId });
  }//End if condition

  resetShowTotal = () => {
    this.setState({ showTotal: { debit: '0.00', credit: '0.00' }, total: { debit: [], credit: [] } });
  }//End function

  render() {
    const st = this.state;
    const fp = this.props.fp;
    const coaList = this.props.coaList;
    return (
      <tbody className="form-rows">
        {fp && st.row.map((i, sr) => {
          let accountTitle = GetObjectFromArr(fp.getFieldValue('account_title' + i), 'id', coaList).ac_name;
          return (
            <tr key={sr} id={'row' + sr} className={'dataRow row' + sr}>
              <td className="text-right" onClick={() => { this.selectRow(sr) }}>{sr + 1}</td>
              <td onClick={() => { this.selectRow(sr) }}>
                <AntInput name={'id' + i} containerClassName="hidden-field" noRequired={true} />
                <div className="value"><span className="accountTitle" title={accountTitle}>{accountTitle}</span></div>
                <div className="field first">
                  <AntInput name={'account_title' + i} type="select" filter={true} noRequired={(!fp.getFieldValue('credit' + i) && !fp.getFieldValue('credit' + i))} options={coaList} setValueLabel={['id', 'ac_name']} />
                </div>
              </td>
              <td onClick={() => { this.selectRow(sr) }}>
                <div className="value text-right">{FormatNumber(fp.getFieldValue('debit' + i))}</div>
                <div className="field"><AntInput type="number" comma={true} className="hide-arrow number-text-right" name={'debit' + i} step={0} onChange={(e) => this.getTotal(e, sr, 'debit')} noRequired={(!fp.getFieldValue('account_title' + i)) || (fp.getFieldValue('credit' + i))} /></div>
              </td>
              <td onClick={() => { this.selectRow(sr) }}>
                <div className="value text-right">{FormatNumber(fp.getFieldValue('credit' + i))}</div>
                <div className="field"><AntInput type="number" comma={true} className="hide-arrow number-text-right" name={'credit' + i} step={0} onChange={(e) => this.getTotal(e, sr, 'credit')} noRequired={(!fp.getFieldValue('account_title' + i)) || (fp.getFieldValue('debit' + i))} /></div>
              </td>
              <td onClick={() => { this.selectRow(sr) }}>
                <div className="value">{fp.getFieldValue('description' + i)}</div>
                <div className="field"><AntInput name={'description' + i} noRequired={!fp.getFieldValue('account_title' + i)} /></div>
              </td>
              <td>
                {(st.row.length - 1) === sr ?
                  <button className="btnToLink addRow" type="button" onClick={() => this.addRow()}><i className="las la-plus fs-18" /></button> :
                  <Popconfirm
                    title="Are you sure delete this row?"
                    placement="topRight"
                    onConfirm={() => this.deleteRow(sr)}
                    okText="Yes"
                    cancelText="No"
                  >
                    <span className="inputFocusNextContainer"><input type="text" className="inputFocusNext" id={"inputFocusNext" + sr} onKeyDown={(e) => this.selectRowNext((e.which || e.keyCode), e.shiftKey, sr)} /></span>
                  </Popconfirm>
                }
              </td>
            </tr>
          )//End return
        })}
        <tr className="dataRowTotal" onClick={() => this.unSelectRow()}>
          <td></td>
          <td className="text-right totalLabel">Total</td>
          <td className="text-right totalLabel">{st.showTotal.debit === 0 ? '0.00' : st.showTotal.debit}</td>
          <td className="text-right totalLabel">{st.showTotal.credit === 0 ? '0.00' : st.showTotal.credit}</td>
          <td></td>
          <td></td>
        </tr>
      </tbody>
    )//End Return statement
  }//end End Render
}//End class

export default Tbody;
