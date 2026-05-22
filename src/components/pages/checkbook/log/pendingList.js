import React, { Component } from 'react'
import { Button, message, Modal } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import DataTable from '../../../externalComponents/andt-data-table-component';
import { HTTP, multidimensionalArraySeparateInstance, SortArrayById, MomentDateToString, TableColumnFilter, TableColumnListForSelectFilter } from '../../../services';
import ChequeForm from '../form/cheque_form';
import ModalGeneral from '../../mutual/modalGeneral';
// import ListServices from '../../create_accounts_list/itemService';
import '../styles.less';
// import ScreenLoader from '../../externalComponents/screen-loader';


class PendingList extends Component {
  constructor(props) {
    super(props);
    this.state = {
      // data: this.props.data ? this.props.data['pending'].data : '',
      postLoader: false,
      confirmPost: false,
      showFormInModal: false,
      chequeRefId: '',
      trCode: '',
      formData: {},
      // dateReset: {}
    }//End state
  }//End constructor
  formRef = React.createRef();
  chequeRemainToList = (data) => {
    // console.log(data);
    Modal.warning({
      width: 600,
      title: 'WARNING - Some cheque(s) could not be updated',
      content: <div>
        Following list of cheque(s) has no selected '<b>Cheque To</b>' field. Please edit the cheque(s) below then process further.
        <div className="checkbook-container p-t-10">
          {data.split('=>').map((i, k) => {
            return (
              <div key={k} className="remainChequeListModal"><span>{i.split('()')[0]}</span> <span>{i.split('()')[1]}</span></div>
            )
          })}
        </div>
      </div>,
    });
  }//End function


  postConfirm() {
    let stThis = this;
    Modal.confirm({
      title: 'Do you Want to update these cheque(s)?',
      content: <span><b>Please note</b>: Posted cheque(s) can not be revert as pending because it will post in account's ledger. So please be careful and double check your entries.</span>,
      okText: 'Yes',
      cancelText: 'No',
      onOk() {
        stThis.setState({ confirmPost: true }, () => {
          stThis.submitForm();
        })
      }
    });
  }


  submitForm = (values) => {
    values = this.state.formData;
    // console.log(values);return false;
    // return false;
    // e && e.preventDefault();
    // this.formRef.current.validateFields((err, values) => {
    //   // console.log(values);
    //   if (!err) {
    //Set post table object
    let postObj = {};
    Object.keys(values).forEach(i => { if (values[i]) { postObj[i] = values[i]; } })
    //Check length of post table object
    if (Object.keys(postObj).length === 0) {
      message.error('No cheque is posted or return');
      return false;
    }//End if condition
    // if (!this.state.confirmPost) {
    //   this.postConfirm();
    //   this.setState({ confirmPost: false });
    //   return false;
    // }//End if condition
    // console.log(this.props.data['pending']);
    postObj['sourceData'] = JSON.stringify(this.props.data['pending']);

    // this.resetList(postObj); 
    // console.log(postObj);
    // console.log(postObj.sourceData);
    // return false;

    this.setState({ postLoader: true });
    HTTP('post', '/chequeBook/post/post_and_return', postObj).then(res => {
      //console.log(res);
      this.setState({ postLoader: false, confirmPost: false });
      if (!res) { return false; }
      if (res.cheqMissingTo) { this.chequeRemainToList(res.cheqMissingTo); }
      this.resetList(postObj, res.cheqMissingTo);
      this.props.onClose();
    });
    // }//End if condition
    // });//End form properties
  }//End function

  resetList = (data, missingCheques) => {
    delete data.sourceData;
    missingCheques && missingCheques.split('=>').forEach(i => { delete data[i.split('()')[2]]; })
    //console.log(data,missingCheques);
    let prData = { ...this.props.data };
    let pendingData = multidimensionalArraySeparateInstance(prData['pending']['data']);
    let postedData = multidimensionalArraySeparateInstance(prData['posted']['data']);
    let returnData = multidimensionalArraySeparateInstance(prData['returned']['data']);
    // console.log(pendingData);
    Object.keys(data).forEach(i => {
      let dt = i.split('%');
      let selectedIndex = dt[2] - 1;
      var pickData = '';
      if (dt[0] === 'posted_date') {
        pickData = pendingData[selectedIndex];
        delete pendingData[selectedIndex];
        pickData['posted_date'] = MomentDateToString(data[i]);
        postedData.push(pickData);
      }//End if condition
      if (dt[0] === 'return_date') {
        pickData = pendingData[selectedIndex];
        delete pendingData[selectedIndex];
        pickData['return_date'] = MomentDateToString(data[i]);
        returnData.push(pickData);
      }//End if condition
    });

    pendingData = pendingData.filter(item => item);

    pendingData = SortArrayById(pendingData);
    postedData = SortArrayById(postedData);
    returnData = SortArrayById(returnData);

    var key = 1;
    var da = [];
    pendingData.forEach(i => { i.key = key; da.push(i); key++; });
    prData['pending']['data'] = da.reverse();

    key = 1;
    da = [];
    postedData.forEach(i => { i.key = key; da.push(i); key++; });
    prData['posted']['data'] = da.reverse();

    key = 1;
    da = [];
    returnData.forEach(i => { i.key = key; da.push(i); key++; });
    prData['returned']['data'] = da.reverse();
    this.props.onSetList(prData);

  }//End function


  setPostedAndReturnDate = (id, key, keyword, value) => {
    // console.log(id, key, keyword,value);
    // let obj = {};
    let obj = { ...this.state.formData };
    // let reset = this.state.dateReset;
    if (keyword === 'posted') {
      obj[`return_date%${id}%${key}`] = undefined;
      obj[`posted_date%${id}%${key}`] = value;
    }//End if condition
    if (keyword === 'return') {
      obj[`posted_date%${id}%${key}`] = undefined;
      obj[`return_date%${id}%${key}`] = value;
    }//End if condition
    // console.log(obj);
    // this.formRef.current.setFieldsValue(obj);
    this.setState({ formData: obj });
  }//End function

  render() {
    const st = this.state;
    const ust = this.props.ust;
    const filterIndividualColArr = this.props.filterIndividualColArr;
    const columns = [
      {
        title: 'Sr',
        dataIndex: 'key',
        width: '4%',
        sorter: (a, b) => a.key - b.key,
      },
      {
        title: 'Date',
        dataIndex: 'tr_date',
        width: '7%',
        sorter: (a, b) => a.tr_date.localeCompare(b.tr_date),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_date', filterIndividualColArr)
      }, {
        title: 'Tr Code',
        dataIndex: 'tr_code',
        width: '9%',
        sorter: (a, b) => a.tr_code.localeCompare(b.tr_code),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'tr_code', filterIndividualColArr)
      }, {
        title: 'Cheque From',
        dataIndex: 'ch_from',
        width: '20%',
        sorter: (a, b) => a.ch_from.localeCompare(b.ch_from),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ch_from', filterIndividualColArr)
      }, {
        title: 'Cheque To',
        dataIndex: 'ch_to',
        width: '20%',
        sorter: (a, b) => a.ch_to.localeCompare(b.ch_to),
        ...TableColumnFilter(ust.tableIndividualColFilter, 'ch_to', filterIndividualColArr)
      }, {
        title: 'Amount',
        dataIndex: 'amount_decimal',
        align: 'right',
        width: '12%',
        sorter: (a, b) => a.amount.localeCompare(b.amount),
        //render: (record, row) => <span>{row.ram ? <span>{row.ram.replace(/,/g, ' | ')}</span> : FormatNumber(record)}</span>
        render: (record, row) => <span>{row.ram ? <span>{row.ram.split('+').map((i, k) => {
          return (<span key={k}>{i} {(row.ram.split('+').length - 1 !== k) && ' | '} </span>)
        })}</span> : record}</span>,
        ...TableColumnFilter(ust.tableIndividualColFilter, 'amount', filterIndividualColArr)
      }, {
        title: 'Posted Date',
        width: '13%',
        render: (record, row) =>
          <AntInput type="datepicker" disabledNextDate name={`posted_date%${row.id}%${row.key}`} onChange={(e) => this.setPostedAndReturnDate(row.id, row.key, 'posted', e)} noRequired={true} />
      }, {
        title: 'Return Date',
        width: '13%',
        render: (record, row) =>
          <AntInput type="datepicker" disabledNextDate name={`return_date%${row.id}%${row.key}`} onChange={(e) => this.setPostedAndReturnDate(row.id, row.key, 'return', e)} noRequired={true} />
      }, {
        title: 'Edit',
        width: '4%',
        align: 'center',
        render: (record, row) => <button type="button" className="btnToLink"
          onClick={() => this.setState({ chequeRefId: row.id, trCode: row.tr_code }, () => {
            this.setState({ showFormInModal: true });
          })}
        ><i className="fs-18 las la-edit link-color" /></button>
      }
    ];
    const data = this.props.data ? this.props.data['pending'] : '';
    // console.log(data);
    // console.log(st.chequeRefId);
    return (
      <div className="checkbook-container">
        {/* <Form ref={this.formRef} onFinish={this.submitForm} className="dateListFields"> */}
        <div className="dateListFields">
          <DataTable
            columns={columns}
            styleType={2}
            dataSource={data.data}
            showSizeChanger={true}
            pagination={{ itemDetails: true, showOnSinglePage: true }}
            customFilter="true"
            customFilterLabel="Filter by"
            customFilterCol={[
              { label: 'Date', value: 'ch_date' },
              { label: 'Tr Code', value: 'tr_code' },
              { label: 'Cheque From', value: 'ch_from' },
              { label: 'Cheque To', value: 'ch_to' },
              { label: 'Amount', value: 'amount' }
            ]}
          />
          <div className="submitBtn">
            <Button size="large" type="primary" onClick={() => this.submitForm()} htmlType="submit" loading={st.postLoader}>Submit</Button>
          </div>
        </div>
        {/* </Form> */}

        <ModalGeneral
          width={740}
          show={st.showFormInModal}
          close={() => this.setState({ showFormInModal: false })}
          title="Edit Cheque"
          // hideHeaderHr={true}
          allowEscKey={false}//Esc button will not work
          subTitle={st.trCode}
          render={
            <ChequeForm
              id={st.chequeRefId}
              modalEdit={true}
              onCloseModal={() => this.setState({ showFormInModal: false })}
              updateList={(e) => {
                this.props.updateRow(e);
                // console.log(e);
                // this.setState({data: ListServices.resetRow(e, st.data) })
              }}
            />
          } />


      </div>
    )//End return
  }//End render
  // componentDidMount() {
  //   this.setState({ getLoader: true });
  //   HTTP('get', '/chequeBook/get/getPendingList').then(res => {
  //     console.log(res);
  //     this.setState({ getLoader: false });
  //     if (!res) { return false; }
  //     this.setState({ listData: res.data });
  //   });
  // }//End componentDidMount
}//End class
export default PendingList;