import React, { Component } from 'react';
import { Form, Button, Modal, message } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import DataTable from '../../../../externalComponents/andt-data-table-component';
import { HTTP, FormatDate, FormatNumber } from '../../../../services';

class OPBalance extends Component {
  constructor(props) {
    super(props);
    this.state = {
      listData: [],
      postLoader: false,
      confirmPost: false,
      passwordVerification: false,
      password: '',
      balanceArrDate: {},
      balanceArrDebit: {},
      balanceArrCredit: {},
      holdDates: {},
      showHideFieldIdDebit: '',
      showHideFieldIdCredit: ''
    }//End state
  }//End constructor
  formRef = React.createRef();
  postConfirm() {
    let stThis = this;
    Modal.confirm({
      title: 'Do you Want to update Opening Balances?',
      content: <span><b>Please note</b>: Debit and Credit balance difference will be balanced in <b>Retain Earning Account</b>, All balances will be posted in account's ledger. So please be careful and double check your entries.</span>,
      okText: 'Yes',
      cancelText: 'No',
      onOk() { stThis.setState({ confirmPost: true }, () => { stThis.submitForm(); }) }
    });
  }//End if condition

  submitForm = (values) => {
    // e && e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   if (!err) {
    //Check length of postable object
    if (Object.keys(this.state.balanceArrDebit).length === 0 && Object.keys(this.state.balanceArrCredit).length === 0) {
      message.error('Opening Balance(s) is not updated'); return false;
    }//End if condition

    if (!this.state.confirmPost) { this.postConfirm(); return false; }//End if condition
    if (!this.state.passwordVerification) { this.setState({ passwordVerification: true }); return false; }//End if condition
    //this.setState({ passwordVerification: false });

    let data = {};
    data['balancesDate'] = JSON.stringify(this.state.balanceArrDate);
    data['balancesDebit'] = JSON.stringify(this.state.balanceArrDebit);
    data['balancesCredit'] = JSON.stringify(this.state.balanceArrCredit);
    data['password'] = this.state.password;
    // console.log(data);return false;
    this.setState({ postLoader: true });
    HTTP('post', '/chartOfAccount/post/post_op_balance', data).then(res => {
      this.setState({ postLoader: false });
      if (!res) { return false; }
      this.setState({ passwordVerification: false, password: '', confirmPost: false });
      this.formRef.current.setFieldsValue({ password: '' })
    });
    //   }//End if condition
    // });//End form properties
  }//End function

  onChangeBalance = (row, value, type) => {
    // console.log(value);
    // if (!value && value !== 0) return false;
    // alert(value);
    let objDate = { ...this.state.balanceArrDate };
    let objDebit = { ...this.state.balanceArrDebit };
    let objCredit = { ...this.state.balanceArrCredit };
    let date = this.state.holdDates[row.id] ? this.state.holdDates[row.id] : row.op_balance_date;
    // alert(date);
    if (type === 'debit') {
      objDebit[row.id] = value;
      objCredit[row.id] = '';
      objDate[row.id] = date;
    } else if (type === 'credit') {
      objCredit[row.id] = value;
      objDebit[row.id] = '';
      objDate[row.id] = date;
    } else {
      let holdDates = this.state.holdDates;
      holdDates[row.id] = value;
      this.setState({ holdDates });
      objDebit[row.id] = objDebit[row.id] || row.op_balance_dr;
      objCredit[row.id] = objCredit[row.id] || row.op_balance_cr;
      objDate[row.id] = value;
    }//End if condition
    this.setState({ balanceArrDate: objDate, balanceArrDebit: objDebit, balanceArrCredit: objCredit })
    // console.log(objDebit);
    // console.log(objCredit);
  }//End function

  render() {
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '5%',
        sorter: (a, b) => a.key - b.key
      }, {
        title: 'Account Name',
        dataIndex: 'ac_name',
        width: '26%',
        sorter: (a, b) => a.ac_name.localeCompare(b.ac_name)
      }, {
        title: 'Account Abbr',
        dataIndex: 'ac_abbr',
        width: '14%',
        sorter: (a, b) => a.ac_abbr.localeCompare(b.ac_abbr)
      }, {
        title: 'Account Type',
        dataIndex: 'type',
        width: '12%',
        sorter: (a, b) => a.type.localeCompare(b.type)
      }, {
        title: 'Category',
        dataIndex: 'category_name',
        width: '10%',
        sorter: (a, b) => a.category_name.localeCompare(b.category_name)
      }, {
        title: 'OP Balance Date',
        dataIndex: 'op_balance_date',
        width: '11%',
        sorter: (a, b) => a.op_balance_date - b.op_balance_date,
        render: (record, row) =>
          <div layout="vertical" className="form-style-1">
            {this.state.showHideFieldIdDate === row.id ?
              <AntInput type="datepicker" disabledNextDate containerClassName="balanceTableField" value={(this.state.balanceArrDate.hasOwnProperty(row.id)) ? this.state.balanceArrDate[row.id] : (row.op_balance_date ? row.op_balance_date : '')} name={row.id + 'date'} onChange={(e) => this.onChangeBalance(row, e, 'date')} noRequired={true} /> :
              <div className="balancePlaceholder" onClick={() => this.setState({ showHideFieldIdDate: row.id })}>{(this.state.balanceArrDate.hasOwnProperty(row.id)) ? FormatDate(this.state.balanceArrDate[row.id]) : row.op_balance_date}</div>}
          </div>
      }, {
        title: 'OP Balance (Debit)',
        dataIndex: 'op_balance_dr',
        width: '11%',
        sorter: (a, b) => a.op_balance_dr - b.op_balance_dr,
        render: (record, row) =>
          <div layout="vertical" className="form-style-1">
            {this.state.showHideFieldIdDebit === row.id ?
              <AntInput type="number" step={0} comma={true} containerClassName="balanceTableField hide-arrow" value={(this.state.balanceArrDebit.hasOwnProperty(row.id)) ? this.state.balanceArrDebit[row.id] : (row.op_balance_dr ? row.op_balance_dr : '')} name={row.id + 'debit'} onChange={(e) => this.onChangeBalance(row, e, 'debit')} noRequired={true} /> :
              <div className="balancePlaceholder" onClick={() => this.setState({ showHideFieldIdDebit: row.id, showHideFieldIdCredit: '' })}>{(this.state.balanceArrDebit.hasOwnProperty(row.id)) ? FormatNumber(this.state.balanceArrDebit[row.id]) : FormatNumber(row.op_balance_dr)}</div>}
          </div>
      }, {
        title: 'OP Balance (Credit)',
        dataIndex: 'op_balance_cr',
        width: '11%',
        sorter: (a, b) => a.op_balance_cr - b.op_balance_cr,
        render: (record, row) =>
          <div layout="vertical" className="form-style-1">
            {this.state.showHideFieldIdCredit === row.id ?
              <AntInput type="number" step={0} comma={true} containerClassName="balanceTableField hide-arrow" value={(this.state.balanceArrCredit.hasOwnProperty(row.id)) ? this.state.balanceArrCredit[row.id] : (row.op_balance_cr ? row.op_balance_cr : '')} name={row.id + 'credit'} onChange={(e) => this.onChangeBalance(row, e, 'credit')} noRequired={true} /> :
              <div className="balancePlaceholder" onClick={() => this.setState({ showHideFieldIdDebit: '', showHideFieldIdCredit: row.id })}>{(this.state.balanceArrCredit.hasOwnProperty(row.id)) ? FormatNumber(this.state.balanceArrCredit[row.id]) : FormatNumber(row.op_balance_cr)}</div>}
          </div>
      }];


    const st = this.state;
    // const fp = this.formRef.current;
    //console.log(pr.listData);
    return (
      <Form ref={this.formRef} onFinish={this.submitForm} className="listFields">
        <DataTable
          columns={columns}
          styleType={2}
          dataSource={st.listData}
          showSizeChanger={true}
          pagination={{ itemDetails: true, showOnSinglePage: true }}
          customFilter="true"
          customFilterLabel="Filter by"
          customFilterCol={[
            { label: 'Account Name', value: 'ac_name' },
            { label: 'Account Abbr', value: 'ac_abbr' },
            { label: 'Account Type', value: 'type' },
            { label: 'Category', value: 'category_name' },
            { label: 'Opening Balance', value: 'op_balance' }
          ]}
        />
        <div className="submitBtn">
          <Button size="large" type="primary" htmlType="submit" loading={st.postLoader}>Submit</Button>
        </div>

        <Modal
          width={300}
          maskClosable={false}
          title="Basic Modal"
          className="hide-footer hide-header"
          visible={st.passwordVerification}
          destroyOnClose={true}
        //onCancel={() => this.setState({ passwordVerification: false })}
        >
          <p className="m-b-5">Please type your current password</p>
          {st.passwordVerification && <AntInput type="password" name="password" placeholder="Current Password" onChange={(e) => this.setState({ password: e })} noRequired={true} />}
          {/* <hr className="hr-1" /><br /> */}
          <div className="flex-r-m m-t-7">
            <Button htmlType="button" onClick={() => this.setState({ passwordVerification: false, confirmPost: false, password: '' })}>Cancel</Button>&nbsp;&nbsp;
            <Button type="primary" htmlType="button" loading={st.postLoader} onClick={() =>
              this.state.password ?
                //this.setState({ passwordVerification: true }, () => {
                this.submitForm()
                //</div>/})
                :
                message.error('Please insert your password')
            }>Submit</Button>
          </div>
        </Modal>

      </Form>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ listData: this.props.listData })
    // console.log(this.props.listData);
  }
}//End class

export default OPBalance;