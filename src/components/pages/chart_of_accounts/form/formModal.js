import React, { Component } from 'react';
import { Row, Col, Form, Button, Modal, message, Alert } from 'antd';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
// import { AntInput, AntDynamicFieldsSet, AntFieldsName } from '../../../externalComponents/antd-fields';
import { AntInput } from '../../../externalComponents/antd-fields';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP, GetUserData, RemoveCurrentIdDataFromArr, SetDatePicker, isJSON } from '../../../services';
import ItemMultiFields from './itemMultiFields';

import '../styles.less';

class COAFormModal extends Component {
  constructor(props) {
    super(props)
    this.state = {
      userData: this.props.stv.ud,
      // userSetting: this.props.stv.st,
      groupList: [],
      showItemFields: false,
      showOBFields: false,
      loaderModal: false,
      getLoader: false,
      data: {},
      formValues: {},
      // itemRowCount: null,
      sc: '',//Selected Category
      joinCatList: [],
      addNewExpCatModalShow: false,
      item_details: null,
      //! Opening Balance and Stocks
      opDate: '',//Opening Balance Date
      opDebit: '',//Opening Balance Debit
      opCredit: '',//Opening Balance Credit
      // osDate: '',//Opening Stock Date
      // osQty: '',//Opening Stock Quantity
      // osRate: '',//Opening Stock Average Rate
    }//End state
  }//End constructor
  formRef = React.createRef();
  formRefExpCat = React.createRef();

  submitExpenseCategory = (values) => {
    values.id = '';
    this.setState({ expCatLoader: true });
    HTTP('post', '/listCreation/post/post_expense_dropdown_list', values).then(res => {
      this.setState({ expCatLoader: false });
      if (!res) { return false; }
      this.formRefExpCat.current.resetFields();
      this.setState({ addNewExpCatModalShow: false });
      let expCat = this.state.data.expenseCategories.reverse();
      expCat.push({ value: res.id, label: values.name, key: (expCat.length + 1) });
      this.setState({ data: { ...this.state.data, expenseCategories: expCat.reverse() } }, () => {
        this.formRef.current.setFieldsValue({ exp_cat_dropdown_ref_id: res.id });
      })
    });
    //    }//End if condition
    // });//End form properties
  }//End function

  handle_submit_coa = (values) => {
    if ((values.is_item_fields && this.state.item_details) && !isJSON(this.state.item_details)) { values.item_details = JSON.stringify(this.state.item_details); }
    //@ Delete values of Multi Item and Stock fields search with '%' 
    Object.keys(values).forEach(item => { if (item.includes('%')) { delete values[item]; } })
    values.lot_qty_table_ref_ids = this.state.formValues.lot_qty_table_ref_ids;
    values.on_account_table_ref_id = this.state.formValues.on_account_table_ref_id;
    this.setState({ loaderModal: true });
    HTTP('post', '/chartOfAccount/post/post_coa', values).then(res => {
      this.setState({ loaderModal: false });
      if (!res) { return false; }
      if (this.props.updateCOAData) { this.props.updateCOAData(res.new_or_updated_data); }//End if condition
      //Set for Insert in Log without reload data from server
      if (this.props.addCOAData) { this.props.addCOAData(res.new_or_updated_data); }//End if condition
      this.props.onClose();//Close Modal
      this.formRef.current.resetFields();//Reset form fields
    });
  }//End function

  get_data = (coaId) => {
    coaId = coaId ? coaId : '';
    this.setState({ getLoader: true });
    HTTP('get', '/chartOfAccount/get/get_form/' + coaId).then(res => {
      this.setState({ getLoader: false });
      // console.log(res);
      if (!res) { return false; }
      this.setState({ data: res.data }, () => {
        //@ Open form in Edit mode if ID is given
        if (coaId && this.formRef.current) {
          this.get_group_by_ac_type(res.formValues.ac_type_ref_id);
          this.selectCategory(res.formValues.ac_category_ref_id);
          res.formValues.ac_category_ref_id_joint = res.formValues.ac_category_ref_id_joint ? res.formValues.ac_category_ref_id_joint : undefined;
          res.formValues.op_balance_date = res.formValues.op_balance_date ? SetDatePicker(res.formValues.op_balance_date) : '';
          this.setState({
            formValues: res.formValues,
            showItemFields: res.formValues.is_item_fields,
            showOBFields: res.formValues.is_op_balance
          })
          this.formRef.current.setFieldsValue(res.formValues);
        }//End if condition
      });
      //console.log(res.data);
    });
  }//End function

  get_group_by_ac_type = (ac_id) => {
    this.formRef.current.setFieldsValue({ group_ref_id: '' })
    let data = this.state.data['group'][ac_id];
    this.setState({ groupList: data ? data : [] });
  }//End function

  // showItemFieldsForContract = (e) => {
  //   let conData = this.state.userSetting.addCOA.contractPrefix;
  //   var showItemFields = false;
  //   for (var i = 0; i < conData.length; i++) {
  //     if (conData[i].trim() === e.substr(0, conData[i].length).trim()) { showItemFields = true; break; }//End if condition
  //   }//End for loop
  //   this.setState({ showItemFields });
  // }//end function

  subGroupTagCount = (e) => {
    // console.log(e);
    if (e && e.length > 10) {
      e = e.splice(e.length - 1, 1);
      this.formRef.current.setFieldsValue({ sub_group_ref_id: e });
      message.info("Sub group can not be more then 10")
    }//End if condition
  }//End function

  selectCategory = (e) => {
    this.formRef.current.setFieldsValue({ ac_category_ref_id_joint: undefined });
    this.setState({ sc: e, joinCatList: RemoveCurrentIdDataFromArr(e, GetUserData().catList, 'value') });
  }//End function

  // getStockAverageRate = (debitBalance, qty) => {
  //   let rate = '';
  //   if (debitBalance && qty) { rate = parseFloat(debitBalance / qty, 2).toFixed(3); }//End if condition
  //   this.setState({ osRate: rate }, () => {
  //     this.formRef.current.setFieldsValue({ op_stock_rate: rate });
  //   });
  //   return false;
  // }//End function

  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const pr = this.props;
    // const showItemField = this.state.userSetting.addCOA.showItemFieldOnContPre;
    // const showItemFiledOnChange = this.state.userSetting.addCOA.showItemFieldOnChange;
    return (
      <div>
        <Modal
          centered={true}
          maskClosable={false}
          keyboard={false}//Esc button will not work
          className="hide-footer coa_module_modal"
          title="Add New Chart Of Account"
          visible={pr.visible}
          onCancel={() => pr.onClose()}
          destroyOnClose={true}
          width={620}
        >
          <ScreenLoader active={st.getLoader}>
            <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.handle_submit_coa}>
              <AntInput name="id" containerClassName="dis-none-imp" noRequired={true} />
              <Row gutter={window.rowGutter}>
                <Col lg={8} md={8} sm={7} xs={24}>
                  <AntInput type="select" filter={true} label="Account Type" name="ac_type_ref_id" onChange={(e) => this.get_group_by_ac_type(e)} options={st.data.accountType} setValueLabel={['id', 'type']} disabled={(pr.data && pr.data.id)} />
                </Col>
                <Col lg={8} md={8} sm={7} xs={24}>
                  <AntInput label="Account Name" name="ac_name" placeholder="Please type account name"
                  // onChange={(e) => (showItemField && showItemFiledOnChange) ? this.showItemFieldsForContract(e) : ''}
                  // onBlur={(e) => (showItemField && !showItemFiledOnChange) ? this.showItemFieldsForContract(e) : ''}
                  />
                </Col>
                <Col lg={8} md={8} sm={10} xs={24}>
                  <AntInput label="Abbreviation" name="ac_abbr" placeholder="Please type account name" />
                </Col>
              </Row>
              <Row gutter={window.rowGutter}>
                <Col lg={8} md={8} sm={7} xs={24}>
                  <AntInput type="select" filter={true} label="Account Group" name="group_ref_id" options={st.groupList} setValueLabel={['id', 'group_name']} noRequired={true} disabled={!(st.groupList && st.groupList.length > 0)} />
                </Col>
                <Col lg={16} md={16} sm={17} xs={24}>
                  <AntInput filter={true} mode="multiple" type="select" name="sub_group_ref_id" label="Sub Group (Hierarchy)" options={st.data.subGroup} noRequired={true} onChange={(e) => this.subGroupTagCount(e)} />
                </Col>
                <Col lg={8} md={8} sm={12} xs={24}>
                  {(this.props.data && this.props.data.insert_by_list) && <span className="infoLabel">Inserted by Account List Module</span>}
                  <AntInput type="select" filter={true} label={"Category"} name="ac_category_ref_id" options={st.data.category} setValueLabel={['id', 'category']} onChange={(e) => this.selectCategory(e)} noRequired={true} disabled={this.props.data && this.props.data.insert_by_list} />
                </Col>
                <Col lg={16} md={16} sm={12} xs={24}>
                  {st.sc === '4' &&
                    <AntInput type="select" filter={true} label="Purchase Type" name="purchase_type_ref_id" options={st.data.purchaseCat} />
                  }
                  {(st.sc === '1' || st.sc === '2' || st.sc === '3') &&
                    <AntInput filter={true} mode="tags" type="select" name="ac_category_ref_id_joint" label="Joint Categories (This account is also for)" options={this.state.joinCatList} noRequired={true} />
                  }
                  {(st.sc === '7') &&
                    <>
                      <button className="field-side-label-btn" type="button" onClick={() => this.setState({ addNewExpCatModalShow: true })}><i className="las la-plus-circle add_new_icon"></i> Add New</button>
                      <AntInput filter={true} type="select" name="exp_cat_dropdown_ref_id" label="Expense Category" options={st.data.expenseCategories} noRequired={true} />
                    </>
                  }
                  {(st.sc !== '1' && st.sc !== '2' && st.sc !== '3' && st.sc !== '4' && st.sc !== '7') &&
                    <AntInput label="Description" name="description" noRequired={true} />
                  }
                </Col>
                {(st.sc === '1' || st.sc === '2' || st.sc === '3' || st.sc === '4' || st.sc === '7') &&
                  <Col lg={24} md={24} sm={24} xs={24}>
                    <AntInput label="Description" name="description" noRequired={true} />
                  </Col>
                }

                {/*Show Opening Stock Fields on select Purchase in Category*/}
                {st.sc === '4' && <Col lg={24} md={24} sm={24} xs={24}>
                  <Alert className="m-b-15-imp" message={
                    <AntInput type='checkbox' name="is_item_fields" label="Want to attached Item/Opening Stock with Purchase Account?" containerClassName="noCheckBoxLabel" onChange={() => this.setState({ showItemFields: !st.showItemFields })} noRequired={true} />
                  } type="info" />
                  {st.showItemFields &&
                    <ItemMultiFields data={st.data.item} formValues={st.formValues} onChange={(e) => this.setState({ item_details: e })} fp={fp} />
                  }
                </Col>}

                {/*Show Opening Balance Fields on select Category*/}
                {st.sc &&
                  <React.Fragment>
                    <Col lg={24} md={24} sm={24} xs={24}>
                      <Alert className="m-b-15-imp" message={
                        <AntInput type='checkbox' name="is_op_balance" label="Want to add Opening Balance?" containerClassName="noCheckBoxLabel" onChange={() => this.setState({ showOBFields: !st.showOBFields })} noRequired={true} />
                      } type="info" />
                    </Col>
                    {st.showOBFields &&
                      <>
                        <div className="divider-label">Account Opening Balance</div>
                        <Col lg={8} md={8} sm={12} xs={24}>
                          <AntInput type="datepicker" disabledNextDate label="Balance Date" name="op_balance_date" noRequired={!(st.opDebit || st.opCredit)} onChange={(e) => this.setState({ opDate: e })} />
                        </Col>
                        <Col lg={8} md={8} sm={12} xs={24}>
                          <AntInput type="number" label="Debit Balance" step={0} comma={true} className="hide-arrow number-text-right" name="op_balance_dr" noRequired={st.opCredit || !st.opDate} disabled={st.opCredit} onChange={(e) => {
                            this.setState({ opDebit: e }); fp.setFieldsValue({ op_balance_cr: '' });
                            // this.getStockAverageRate(e, st.osQty) 
                          }} />
                        </Col>
                        <Col lg={8} md={8} sm={12} xs={24}>
                          <AntInput type="number" label="Credit Balance" step={0} comma={true} className="hide-arrow number-text-right" name="op_balance_cr" noRequired={st.opDebit || !st.opDate} disabled={st.opDebit} onChange={(e) => { this.setState({ opCredit: e }); fp.setFieldsValue({ op_balance_dr: '' }) }} />
                        </Col>
                      </>
                    }
                  </React.Fragment>
                }
              </Row>
              <Button htmlType="submit" loading={st.loaderModal} type="primary" className="w-full">
                {(pr.data && pr.data.id) ? 'Update' : 'Add'} Account
              </Button>
            </Form>
          </ScreenLoader>
        </Modal>

        <Modal
          className="hide-header"
          footer={null}
          visible={st.addNewExpCatModalShow}
          onCancel={() => this.setState({ addNewExpCatModalShow: false })}
          width={320}
          maskClosable={false}
          keyboard={false}//Esc button will not work
          destroyOnClose={true}>
          <Form className="form form-style-1" autofill="false" ref={this.formRefExpCat} layout="vertical" onFinish={this.submitExpenseCategory}>
            <button type="button" className="hide-header-close-btn btnToLink" disabled={st.expCatLoader} onClick={() => this.setState({ addNewExpCatModalShow: false })}><i className="las la-times" /></button>
            <AntInput label="Expense Category" name="name" placeholder="Please type new expense category here" />
            <Button htmlType="submit" type="primary" className="w-full" loading={st.expCatLoader}>Add Expense Category</Button>
          </Form>
        </Modal>
      </div>
    )//End Return statement
  }//end End Render
  componentDidUpdate(prevProps) {
    // if (!prevProps.visible && this.props.visible) {
    //   // console.log(this.props.data);
    //   if (this.props.data) {
    //     setTimeout(() => {
    //       let data = { ...this.props.data };
    //       // this.setState({ showItemFields: (data.item_details ? true : false) });
    //       this.get_group_by_ac_type(data.ac_type_ref_id);
    //       // console.log(data);
    //       if (!data.sub_group_ref_id) { data.sub_group_ref_id = undefined; } else {
    //         // console.log(typeof data.sub_group_ref_id);
    //         data.sub_group_ref_id = (typeof data.sub_group_ref_id !== 'object') ? data.sub_group_ref_id.split(',') : data.sub_group_ref_id;
    //       }//End if condition
    //       this.selectCategory(data.ac_category_ref_id);
    //       //@ Set Dates for Opening Balances
    //       data.op_balance_date = data.op_balance_date ? SetDatePicker(data.op_balance_date) : '';
    //       this.formRef.current.setFieldsValue(data);
    //       this.setState({
    //         opDate: data.op_balance_date,//Opening Balance Date
    //         opDebit: data.op_balance_dr,//Opening Balance Debit
    //         opCredit: data.op_balance_cr//Opening Balance Credit
    //       });
    //       //@ Set OP Stock if Available
    //       if (data.is_item_fields) {
    //         // console.log(this.props.data);
    //         this.setState({ showItemFields: true, data: { ...this.state.data, item_details: this.props.data.item_details } })
    //       }


    //     }, 10)
    //   } else {
    //     this.formRef.current && this.formRef.current.resetFields();
    //   }//End if condition
    // }//End if condition

    // if((prevProps.visible)){alert('asdf');}
    // if ((prevProps.id !== this.props.id)) { this.get_data(this.props.id); }//End if condition
    if (
      ((prevProps.visible !== this.props.visible) && this.props.visible)
      ||
      (prevProps.id !== this.props.id)
    ) {
      this.get_data(this.props.id);
    }//End if condition

  }//End componentDidUpdate
  // componentDidMount() { 
  //   alert(this.props.visible ? 'true' : 'false')
  //   this.get_data(this.props.id); }//End componentDidMount
}//End class

export default connect(StoreGet)(COAFormModal);
// export default COAFormModal;