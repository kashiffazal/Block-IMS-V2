import React, { Component } from 'react';
import { Row, Col, Form, Button, Alert, Modal } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP, LoadArrLocalStorage, InsertRowInList, setFormStateValues, isJSON, SetDatePicker, GetObjectFromArr, FloatNumber, singleObjSum } from '../../../services';
import POSOS from '../../../services/po_so_form_services';
import { AntInput } from '../../../externalComponents/antd-fields';
import MultipleLotFields from './multiLotFields';
import ViewDetails from '../viewDetails';
import BrokeryDetailModal from './partial/brokeryDetailModal';
import OnAccountReceiveModal from './partial/onAccountReceiveModal';
import GodownForm from '../../create_accounts_list/forms/godown';
import LoaderForm from '../../create_accounts_list/forms/loader';
import TransporterForm from '../../create_accounts_list/forms/transporter';

import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';

import '../styles.less';
const { confirm } = Modal;

class PurchaseOrderReceiveForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      params: {},
      getLoader: false,
      postLoader: false,
      getLotListLoader: false,
      getpoListLoader: false,
      getsoListLoader: false,
      data: {},
      detailData: {},
      poListData: {},
      soListData: [],
      fieldValues: {},
      formSubmitStatus: false,
      totalQty: 0,
      lotMultiFields: {},
      formValues: {},
      brokery: 0,
      sukri: 0,
      editSukri: false,
      holdEditSukri: 0,
      brokeryDetailModal: false,
      onAccountModalVisible: false,
      onAccountQtyAdjustment: {},
      vagm: false,//Visible Add Godown Modal
      valm: false,//Visible Add Loader Modal
      vatm: false,//Visible Add Transporter Modal
      editTempDisabled: false,
      avoidRecExceedQuantityConfirm: false
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e && e.preventDefault();
    setTimeout(() => {
      let st = this.state;
      if (st.formSubmitStatus) {
        this.setState({ formSubmitStatus: false });
        // this.formRef.current.validateFields((err, values) => {
        // if (err) { return false }//End if condition

        // //Check Exceed Quantity
        if ((this.state.totalQty > this.state.data.receivable_qty) && !this.state.avoidRecExceedQuantityConfirm) {
          this.exceedQtyConfirm();
          return false;
        }//End if condition

        let data = { ...st.formValues };
        data.po_ref_id = st.detailData.id;

        if (st.lotMultiFields && !isJSON(st.lotMultiFields)) { data.lot_details = JSON.stringify(st.lotMultiFields) }
        //Setting Brokery and Sukri
        // console.log(data.sukri.toString(),st.sukri.toString());this.setState({ postLoader: false });return false;
        data.isSukriEdit = st.detailData.allowSukri && (parseInt(data.sukri) !== parseInt(st.sukri));

        data.totalBrokery = st.brokery.total;
        data.eachBrokery = st.brokery.each;

        //Check No of Bags with brokery type (if Brokery Type is "Per Bags" and bags field is empty or 0 then show error)
        let brokeryTypes = st.detailData.brokery_details_json.brokery_type_ref_id;
        if (brokeryTypes) {
          for (var i = 0; i < Object.keys(brokeryTypes).length; i++) {
            if (brokeryTypes[i] === '1' && (!data.no_of_bags || data.no_of_bags === '0')) {//Type as Per Bags
              Modal.error({
                title: 'Number of Bags are Missing',
                content: (<p>You cannot set <b>No of Bags</b> field as empty or 0, because it's required for calculate brokery which has brokery type as <b>Per Bags</b>.</p>),
                onOk() { },
              });
              return false;
              // break;
            }//End if condition
          }//End for loop
        }//End if condition

        //Supporting variables
        let support = {};
        support.received_qty = st.totalQty;
        support.receivable_qty = st.data.receivable_qty;
        support.lotQtyIds = st.data.lotQtyIds ? st.data.lotQtyIds : '';
        support.on_account_qty = JSON.stringify(st.onAccountQtyAdjustment);
        support.on_account_table_ref_id = st.data.oaIds;
        support.poAmountId = st.data.poAmountId;
        support.cross = (data.receiving_mode === 'by_so') ? 'true' : 'false';
        //Data for General Entries
        support.amount = this.formRef.current.getFieldValue('amount');
        support.brokery = st.brokery ? JSON.stringify(st.brokery) : '';
        support.gj_log_ref_id = st.data.gj_log_ref_id ? st.data.gj_log_ref_id : '';
        data.support = JSON.stringify(support);
        this.setState({ postLoader: true });
        HTTP('post', '/purchaseOrderReceive/post/', data).then(res => {
          this.setState({ postLoader: false });
          if (!res) return false;
          this.props.history.push(`/${window.urlpk}/purchaseOrderLog`);
        });
        // });
      }//End if condition for formSubmitStatus
    }, 20);//End setTimeout to set form state on submit btn
  }//End function

  exceedQtyConfirm = () => {
    let stThis = this;
    confirm({
      title: 'Do you want to receive more then remaining quantity?',
      content: 'When clicked the Yes button, this dialog will be closed and submit the PO Receive form',
      okText: 'Yes',
      cancelText: 'No',
      onOk() {
        stThis.setState({ avoidRecExceedQuantityConfirm: true, formSubmitStatus: true }, () => {
          stThis.submitForm();
        });
      },
      onCancel() { },
    });
  }//End function

  getLotListByGodown = (godownId, callBack = false) => {
    if (godownId) {
      //console.log(godownId);
      this.setState({ getLotListLoader: true });
      HTTP('get', '/lotNumber/get/getLotByGodown/' + godownId).then(res => {
        this.setState({ getLotListLoader: false });
        if (!res) return false;
        this.setState({ data: { ...this.state.data, lotNumber: res.data } }, () => { callBack && callBack() })
      });
    }//End if condition
  }//End function

  updateList = (newData, listName, fieldName) => {
    let data = this.state.data;
    data[listName] = InsertRowInList(newData, data[listName]);
    this.setState({ data });
    let fieldObj = {};
    fieldObj[fieldName] = newData.id;
    this.formRef.current.setFieldsValue(fieldObj);
    // this.onChangeField(fieldName, newData.id);
  }//End function

  onChangeField = (fieldName, fieldValue) => { this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }); }//End function

  calculateBrokeryAndSukri = (bags = 0, isSukriEdit = false) => {
    if (isSukriEdit) { this.setState({ editSukri: true }); return false; }
    let fv = this.state.formValues;
    let allowSukri = (this.state.detailData.allowSukri === 'true');

    let amount = this.formRef.current.getFieldValue('amount');
    if (!amount) {
      let totalQty = ((fv.lot_details && fv.lot_details.length > 0 && singleObjSum(fv.lot_details.quantity)) || fv.cross_sor_quantity)
      amount = totalQty * this.state.detailData.purchase_price;
    }//End if condition

    //console.log(amount);
    if (this.state.detailData.broker_ref_id) {
      // alert(this.state.detailData.broker_ref_id);
      //alert('d');
      let dt = this.state.detailData;
      let data = POSOS.calculateBrokeryAndSukri(dt.brokery_details_json, amount, (this.state.totalQty || fv.cross_sor_quantity), dt.sukriType, dt.sukriRatio, dt.sukriFixed, bags, this.state.detailData.quantity, this.props.stv.st.dst.general.floatDigit);
      if (!allowSukri) { data = { ...data, sukri: 0 }; }
      this.setState({ brokery: data, sukri: data.sukriDecimal }, () => {
        // alert(allowSukri);
        if (allowSukri) {
          this.formRef.current.setFieldsValue({ 'sukri': data.sukriDecimal, 'brokery': data.totalDecimal });//Display with two decimal
          this.onChangeField('sukri', data.sukriDecimal);
        } else {
          this.formRef.current.setFieldsValue({ 'sukri': 0, 'brokery': data.totalDecimal });//Display with two decimal
          this.onChangeField('sukri', 0);
        }//End if condition
      });
    } else {
      this.setState({ brokery: '', sukri: 0 }, () => {
        allowSukri && this.formRef.current.setFieldsValue({ 'sukri': 0, 'brokery': 0 });//Display with two decimal
        this.onChangeField('sukri', 0);
      });
    }//End if condition than if broker is exists
  }//End function

  getRemainingPOList = () => {
    this.setState({ getpoListLoader: true });
    HTTP('get', '/purchaseOrderReceive/get/getRemainPOList').then(res => {
      this.setState({ getpoListLoader: false });
      if (!res) return false;
      this.setState({ poListData: res.data });
      //console.log(res);
    });
  }//End function

  disableBtn = () => {
    if (!this.formRef.current) { return false }
    if (this.formRef.current.getFieldValue('receiving_mode') === 'by_godown') {
      //------let comparableQuantity = this.props.match.params.id ? this.state.data.receivable_qty : this.state.detailData.quantity;
      // let comparableQuantity = this.state.data.receivable_qty
      // let res = this.state.totalQty > comparableQuantity;
      // return res ? 'Receiving more then remaining quantity' : false;
      return false
    } else if (this.formRef.current.getFieldValue('receiving_mode') === 'by_so' && this.formRef.current.getFieldValue('cross_so_ref_id')) {
      let res = this.state.totalQty > GetObjectFromArr(this.formRef.current.getFieldValue('cross_so_ref_id'), 'id', this.state.soListData).quantity;
      return res ? 'Receiving more then available SO quantity' : false;
    } else {
      return false
    }//End function
  }//End function

  setOnAccountQtyAdjust = () => {
    let totalQty = this.state.totalQty;
    let onAccountDetail = this.state.detailData.on_account_details_json;
    let totalReceivableQuantity = this.state.detailData.quantity;
    let onAccountQty = [];
    Object.keys(onAccountDetail.on_account_of).map((item, i) => {
      var quantity = 0;
      var ratio = 0;
      if (onAccountDetail.on_account_type[item] === '10') {//Quantity
        ratio = ((onAccountDetail.on_account_percent_or_amount[item] / totalReceivableQuantity) * 100);
        quantity = (totalQty * ratio) / 100;
      }//End if condition
      if (onAccountDetail.on_account_type[item] === '9') {//Percentage
        ratio = onAccountDetail.on_account_percent_or_amount[item];
        quantity = (totalQty * ratio) / 100;
      }//End if condition
      onAccountQty[i] = {
        'on_account_name': onAccountDetail.on_account_name[item],
        'on_account_ref_id': onAccountDetail.on_account_of[item],
        'qty_in': quantity
      }
      return true
    })//End map
    this.setState({ onAccountQtyAdjustment: onAccountQty });
  }//End function

  getData = (poid, porid) => {
    poid = poid ? poid : 'false';
    porid = porid ? porid : 'false';

    this.formRef.current.resetFields();
    this.formRef.current.setFieldsValue({ po_ref_id: poid });

    // var getPODetails = '';
    // if (this.state.params.details) {
    //   getPODetails = 'false';
    //   this.setState({ detailData: this.state.params.details });
    // } else {
    //   getPODetails = 'true';
    // }//End if condition
    var getPODetails = 'true';

    if (poid && poid !== 'false') {
      this.formRef.current.resetFields(['receiving_mode']);
      this.setState({ lotMultiFields: {}, totalQty: 0 });
      this.onChangeField('receiving_mode', '');
    }//End if condition

    this.setState({ getLoader: true });
    HTTP('get', '/purchaseOrderReceive/get/index/poid/' + poid + '/porid/' + porid + '/podetails/' + getPODetails).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      res = res.data;
      this.setState({ data: res });
      //console.log(res);
      //If server return detail data the set state
      res.detailData && this.setState({ detailData: res.detailData });
      //Set Fields for Edit
      if (porid && porid !== 'false') {
        let porData = res.porData;
        porData.por_date = SetDatePicker(porData.por_date);
        porData.lot_details && (porData.lot_details = JSON.parse(porData.lot_details));
        this.setState({ formValues: { ...porData } });
        delete porData.lot_details;
        this.formRef.current.setFieldsValue({ receiving_mode: porData.receiving_mode });
        // setTimeout(() => {
        // alert(this.state.receiving_mode);
        this.calculateBrokeryAndSukri(porData.no_of_bags, porData.isSukriEdit);
        //alert(this.state.detailData.allowSukri)
        if (this.state.detailData.allowSukri !== 'true') { delete porData.sukri; }
        delete porData.isSukriEdit;
        if (porData.receiving_mode === 'by_godown') {
          this.getLotListByGodown(porData.godown_ref_id, () => { this.formRef.current.setFieldsValue(porData); });
        } else {
          //If received mode is 'by_so'
          this.setState({ soListData: res.so_list, editTempDisabled: true }, () => {
            this.formRef.current.setFieldsValue(porData);
            // setTimeout(() => {
            let e = parseFloat(porData.cross_sor_quantity)
            this.setState({ totalQty: e }, () => {
              this.setOnAccountQtyAdjust();
              this.formRef.current.setFieldsValue({
                amount: (e * this.state.detailData.purchase_price),
                cross_sor_quantity: porData.cross_sor_quantity
              });
            })
            // }, 100);
          })
          //-----------------------------------------------------------//
        }//End if condition
        // }, 100);
        //console.log(porData)
      }//End if condition
    });
  }//End function

  updateListData = (newData, listName, fieldName) => {
    let data = this.state.data;
    data[listName] = InsertRowInList(newData, data[listName]);
    this.setState({ data });
    let fieldObj = {};
    fieldObj[fieldName] = newData.id;
    //console.log(fieldObj);
    this.formRef.current.setFieldsValue(fieldObj);
    this.onChangeField(fieldName, newData.id);
  }//End function

  getRemainingSONumber = () => {
    this.setState({ getsoListLoader: true });
    //console.log(this.state.detailData);
    let dt = this.state.detailData;
    //console.log(dt);
    let cont = dt.ac_ref_id;
    let item = dt.item_ref_id.split('%')[0];
    let vari = dt.variety_ref_id.split('%')[0];
    let orig = dt.origin_ref_id.split('%')[0];
    HTTP('get', '/purchaseOrderReceive/get/getRemainSOListCross/cont/' + cont + '/item/' + item + '/vari/' + vari + '/ori/' + orig + '/comp/' + dt.buyer_as_company_ref_id).then(res => {
      //console.log(res);
      this.setState({ getsoListLoader: false });
      if (!res) return false;
      this.setState({ soListData: res.data });
      //console.log(res);
    });
  }//End function


  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const allowSukri = (st.detailData.allowSukri === 'true');
    const sidePreviewHeight = this.props.match.params.id ? '317' : (allowSukri ? '392' : '452');
    const decimalDefault = this.props.stv.st.dst.general.floatDigit;
    return (
      <div>
        <PageTitle
          titleIcon="las la-cart-plus"
          titleSpan="Purchase Order"
          titleHeading="Receive Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
            { iconLas: 'las la-cart-plus', label: 'Purchase Order Receive Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              {st.detailData.po_number}
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/purchaseOrderLog')}><i className="fs-18 las la-th-list pos-relative top-2"/> &nbsp;Go to PO Log</Button>
            </div>
          }
        />
        <Row gutter={window.rowGutter}>
          <Col lg={12} md={24} sm={24} xs={24}>
            <div className="container">
              {/* <ScreenLoader active={st.getLoader}> */}
              <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
                <AntInput name="id" containerClassName="hidden-field" noRequired={true} />

                {!this.props.match.params.id &&
                  <Row gutter={window.rowGutter} type="flex">
                    <Col lg={8} md={8} sm={24} xs={24}>
                      <AntInput type="select" filter={true} label="Select PO Number" name="po_ref_id" options={st.poListData} setValueLabel={['id', 'po_number']} loading={st.getpoListLoader} onChange={e => this.getData(e, false, true)} />
                    </Col>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      {fp && !fp.getFieldValue('po_ref_id') && <Alert message="Please select PO Number to receive purchase" type="info" className="alert-between-form" showIcon />}
                      {fp && fp.getFieldValue('po_ref_id') && <Alert message="PO Number has been selected" type="success" style={{ marginTop: '20px' }} showIcon />}
                    </Col>
                  </Row>
                }

                <Row gutter={window.rowGutter}>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput label="Date" type="datepicker" disabledNextDate name="por_date" placeholder="Please select date"
                      onChange={(e) => this.onChangeField('por_date', e)}
                    // disabled={st.editTempDisabled}
                    />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput type="select" filter={true} label="Receiving Mode" name="receiving_mode" options={[
                      { value: 'by_godown', label: 'To Godown' },
                      { value: 'by_so', label: 'To SO' }
                    ]}
                      onChange={(e) => { this.onChangeField('receiving_mode', e); (e === 'by_so' && this.getRemainingSONumber()) }}
                      disabled={(!this.props.match.params.id && fp && !fp.getFieldValue('po_ref_id')) || st.editTempDisabled}
                    />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {fp && fp.getFieldValue('receiving_mode') === 'by_godown' &&
                      <React.Fragment>
                        <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vagm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New</button>
                        <AntInput type="select" label="Godown" name="godown_ref_id" options={st.data.godown} setValueLabel={['id', 'godown_name']} onChange={(e) => { this.onChangeField('godown_ref_id', e); this.getLotListByGodown(e) }} />
                      </React.Fragment>
                    }
                    {fp && fp.getFieldValue('receiving_mode') === 'by_so' && <AntInput type="select" label="SO Number" name="cross_so_ref_id" options={st.soListData} setValueLabel={['id', 'so_number']} onChange={(e) => this.onChangeField('cross_so_ref_id', e)} loading={st.getsoListLoader} disabled={st.editTempDisabled} />}
                    {fp && fp.getFieldValue('receiving_mode') === '' && <AntInput type="select" label="Godown / SO Number" name="temp" options={{}} disabled={true} />}
                  </Col>
                </Row>


                {fp && (fp.getFieldValue('receiving_mode') === 'by_so' && fp.getFieldValue('cross_so_ref_id')) &&
                  <Row gutter={window.rowGutter}>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      <Alert message={`Available SO Quantity: ${GetObjectFromArr(fp.getFieldValue('cross_so_ref_id'), 'id', st.soListData).quantity}`} type="info" style={{ marginTop: '20px' }} showIcon />
                    </Col>
                    <Col lg={8} md={8} sm={24} xs={24}>
                      <button className="field-side-label-btn" type="button" onClick={() => this.setState({ onAccountModalVisible: true })}><i className="las la-th-large add_new_icon"></i> O/A Details</button>
                      <AntInput type="number" label="Quantity" name="cross_sor_quantity" step={0} className="hide-arrow number-text-right" onChange={(e) => {
                        e = parseFloat(e)
                        this.onChangeField('cross_sor_quantity', e);
                        this.setState({ totalQty: e }, async () => {
                          await fp.setFieldsValue({ amount: FloatNumber((e * st.detailData.purchase_price), decimalDefault.floatDecimalPoint, decimalDefault.floatDecimalFixed) })
                          // setTimeout(() => {
                          this.calculateBrokeryAndSukri(st.formValues.no_of_bags, st.formValues.isSukriEdit);
                          this.setOnAccountQtyAdjust();
                        });
                        // }, 100)
                      }}
                      // disabled={st.editTempDisabled}
                      />
                    </Col>
                  </Row>
                }

                {/* Godown Multi Fields */}
                {fp && (fp.getFieldValue('receiving_mode') === 'by_godown' && fp.getFieldValue('godown_ref_id')) &&
                  <MultipleLotFields
                    loadData={st.formValues.lot_details}
                    formProps={fp}
                    lotNumberList={st.data.lotNumber}
                    godownList={st.data.godown}
                    selectedGodown={fp.getFieldValue('godown_ref_id')}
                    getLotListLoader={st.getLotListLoader}
                    updateList={this.updateList}
                    totalQty={e => this.setState({ totalQty: e }, async () => {
                      await fp.setFieldsValue({ amount: FloatNumber((e * st.detailData.purchase_price), decimalDefault.floatDecimalPoint, decimalDefault.floatDecimalFixed) });
                      // setTimeout(() => {
                      this.calculateBrokeryAndSukri(st.formValues.no_of_bags, st.formValues.isSukriEdit);
                      this.setOnAccountQtyAdjust();
                      // }, 100);
                    })}
                    onChange={e => this.setState({ lotMultiFields: e })}
                    viewOnAccDetails={() => this.setState({ onAccountModalVisible: true })}
                    visibleOnAccountLink={st.detailData.on_account_ref_id.split(',').length > 1}
                  />
                }

                {/* General */}
                <Row gutter={window.rowGutter}>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput type="number" label="No of Bags" name="no_of_bags" step={0} className="hide-arrow number-text-right" onChange={(e) => { this.onChangeField('no_of_bags', e); this.calculateBrokeryAndSukri(e) }}
                      // disabled={st.editTempDisabled} 
                      noRequired={true} />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput label="Truck Number" name="truck_number" onChange={(e) => this.onChangeField('truck_number', e)}
                    // disabled={st.editTempDisabled}
                    />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {st.data.loader && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ valm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New</button>}
                    <AntInput type="select" filter={true} label="Loader" name="loader_ref_id" options={st.data.loader} setValueLabel={['id', 'loader_name']} onChange={(e) => this.onChangeField('loader_ref_id', e)} loading={st.getLoader} disabled={(!st.data.loader)} />
                  </Col>
                </Row>
                <Row gutter={window.rowGutter}>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {st.data.loader && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vatm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New</button>}
                    <AntInput type="select" filter={true} label="Transporter" name="transporter_ref_id" options={st.data.transporter} setValueLabel={['id', 'transporter_name']} onChange={(e) => this.onChangeField('transporter_ref_id', e)} loading={st.getLoader} disabled={(!st.data.loader)} />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {st.brokery.total ? <button className="field-side-label-btn" type="button" onClick={() => this.setState({ brokeryDetailModal: true })}><i className="las la-th-large" /> Details </button> : ''}
                    <AntInput type="number" label="Brokery" name="brokery" step={0} comma={true} className="hide-arrow number-text-right" disabled={true} />
                  </Col>
                  {allowSukri &&
                    <Col lg={8} md={8} sm={24} xs={24}>
                      {/* holdEditSukri */}
                      <div className="field-side-label">
                        {st.editSukri ?
                          <button type="button" onClick={() => this.setState({ editSukri: false, holdEditSukri: st.formValues.sukri }, () => { this.calculateBrokeryAndSukri(st.formValues.no_of_bags) })}>
                            <span><i className="las la-sync" /> Auto Calculate</span>
                          </button>
                          :
                          <React.Fragment>
                            {/* {st.brokery.total ? <button type="button" onClick={() => this.setState({ brokeryDetailModal: true })}><i className="las la-th-large" /> Details </button> : ''} */}
                            {/* {(st.brokery.total && !st.editTempDisabled) && <span>&nbsp; | &nbsp;</span>} */}
                            {/* {((!st.getLoader) && !st.editTempDisabled) && <React.Fragment><button type="button" onClick={() => this.setState({ editSukri: true }, () => { fp.setFieldsValue({ sukri: st.holdEditSukri }); this.onChangeField('sukri', st.holdEditSukri) })}><i className="las la-edit" /> Edit</button></React.Fragment>} */}
                          </React.Fragment>
                        }
                      </div>
                      <AntInput type="number" label="Sukri" name="sukri" step={0} comma={true} className="hide-arrow number-text-right" onChange={(e) => this.onChangeField('sukri', e)} disabled={!st.editSukri} />
                    </Col>
                  }
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {/* {(!allowSukri && st.brokery.total) ? <button className="field-side-label-btn" type="button" onClick={() => this.setState({ brokeryDetailModal: true })}><i className="las la-th-large" /> Brokery Details </button> : ''} */}
                    <AntInput type="number" step={0} comma={true} className="hide-arrow number-text-right" label="Amount" name="amount" disabled={true} />
                  </Col>
                  <Col lg={allowSukri ? 16 : 24} md={allowSukri ? 16 : 24} sm={24} xs={24}>
                    <AntInput label="Remarks" name="remarks" noRequired={true} onChange={(e) => this.onChangeField('remarks', e)}
                    // disabled={st.editTempDisabled}
                    />
                  </Col>
                </Row>
                <hr className="hr-1" /><br />
                <div className="flex-r-m">
                  {this.disableBtn() && <Alert message={`${this.disableBtn()}`} type="info" style={{ marginRight: '10px' }} showIcon />}
                  <Button size="large" type="primary" htmlType="submit" onClick={() => this.setState({ formSubmitStatus: true })} loading={st.postLoader || st.getLoader}
                    disabled={((this.disableBtn() || !this.state.detailData.id) && true)}>
                    {st.formValues.id ? 'Update' : 'Submit'}
                  </Button>
                </div>
              </Form>
              {/* </ScreenLoader> */}
            </div>
          </Col>
          <Col lg={12} md={24} sm={24} xs={24}>
            <div className="container m-t-mv-10">
              <ScreenLoader active={st.getLoader && !st.params.details} tip={<span>Loading PO Detail<br />Please wait...</span>}>
                {(st.getLoader && !st.params.details) ? <div className={`h-${sidePreviewHeight}`}></div> :
                  !st.detailData.id ?
                    <div className={`h-${sidePreviewHeight} flex-c-m`}>
                      <div className="text-center">
                        <i className="las la-exclamation-circle fs-80"></i>
                        <p>Please select PO Number view details</p>
                      </div>
                    </div>
                    :
                    <React.Fragment>
                      <ViewDetails data={st.detailData} offModal={true} height={`${sidePreviewHeight}px`} containerClassName="p-r-3" />
                      {/* <ViewDetails data={st.detailData} height={`${sidePreviewHeight}px`} containerClassName="p-r-3" /> */}
                      {/* ${this.props.match.params.id ? this.state.data.receivable_qty : this.state.detailData.quantity} */}
                      <Alert message={`Total Receivable Quantity : ${this.state.data.receivable_qty}`} type="info" style={{ marginTop: '20px' }} showIcon />
                    </React.Fragment>
                }
              </ScreenLoader>
            </div>
          </Col>
        </Row>
        <BrokeryDetailModal visible={st.brokeryDetailModal} onCancel={() => this.setState({ brokeryDetailModal: false })} brokeryState={st.brokery} isAllowSukri={allowSukri} />
        <OnAccountReceiveModal visible={st.onAccountModalVisible} onCancel={() => this.setState({ onAccountModalVisible: false })} details={st.onAccountQtyAdjustment} totalSelectedQuantity={st.totalQty} />

        {/*Add New Godown Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Godown"
          visible={st.vagm}
          onOk={() => this.setState({ vagm: false })}
          onCancel={() => this.setState({ vagm: false })}
          footer={[]}
        >
          {st.vagm && <GodownForm responsive={true} closeModal={(e) => this.setState({ vagm: e })} addGodownData={(e) => this.updateListData(e, 'godown', 'godown_ref_id')} />}
        </Modal>

        {/*Add New Loader Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Loader"
          visible={st.valm}
          onOk={() => this.setState({ valm: false })}
          onCancel={() => this.setState({ valm: false })}
          footer={[]}
        >
          {st.valm && <LoaderForm responsive={true} closeModal={(e) => this.setState({ valm: e })} addLoaderData={(e) => this.updateListData(e, 'loader', 'loader_ref_id')} />}
        </Modal>

        {/*Add New Transporter Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Transporter"
          visible={st.vatm}
          onOk={() => this.setState({ vatm: false })}
          onCancel={() => this.setState({ vatm: false })}
          footer={[]}
        >
          {st.vatm && <TransporterForm responsive={true} closeModal={(e) => this.setState({ vatm: e })} addTransporterData={(e) => this.updateListData(e, 'transporter', 'transporter_ref_id')} />}
        </Modal>


      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    if (this.props.match.params.id) {
      this.setState({ params: LoadArrLocalStorage(this.props.match.params.id) }, () => {
        this.getData(
          this.state.params.id ? this.state.params.id : '',
          this.state.params.por_id ? this.state.params.por_id : ''
        );
      });
    } else {
      this.getRemainingPOList();
    }//End if condition
  }//End componentDidMount
}//End class

export default connect(StoreGet)(PurchaseOrderReceiveForm);