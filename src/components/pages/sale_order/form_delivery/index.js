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
import LoaderForm from '../../create_accounts_list/forms/loader';
import TransporterForm from '../../create_accounts_list/forms/transporter';

import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';

import '../styles.less';
const { confirm } = Modal;

class SaleOrderDeliveryForm extends Component {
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
      soListData: {},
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
      valm: false,//Visible Add Loader Modal
      vatm: false,//Visible Add Transporter Modal
      godownFieldDisabledOnSingleLength: false,
      editTempDisabled: false,
      avoidRecExceedQuantityConfirm: false
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
    // e.preventDefault();
    setTimeout(() => {
      let st = this.state;
      if (st.formSubmitStatus) {
        this.setState({ formSubmitStatus: false });
        // this.formRef.current.validateFields((err, values) => {
        // if (err) { return false }//End if condition

        // //Check Exceed Quantity
        if ((this.state.totalQty > this.state.data.payable_qty) && !this.state.avoidRecExceedQuantityConfirm) {
          this.exceedQtyConfirm();
          return false;
        }//End if condition


        let data = { ...st.formValues };
        data.so_ref_id = st.detailData.id;

        if (st.lotMultiFields && !isJSON(st.lotMultiFields)) { data.lot_details = JSON.stringify(st.lotMultiFields) }
        //Setting Brokery and Sukri
        data.isSukriEdit = st.detailData.allowSukri && parseInt(data.sukri) !== parseInt(st.sukri);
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

        // alert('Submit'); return false;

        //Supporting variables
        let support = {};
        support.paid_qty = st.totalQty;
        support.payable_qty = st.data.payable_qty;
        support.lotQtyIds = st.data.lotQtyIds ? st.data.lotQtyIds : '';
        support.on_account_details = JSON.stringify(st.detailData.on_acc_buyer_reduce_json);
        support.on_account_qty = JSON.stringify(st.onAccountQtyAdjustment);
        support.on_account_table_ref_id = st.data.oaIds;
        support.soAmountId = st.data.soAmountId;
        support.cross = (data.delivery_mode === 'by_po') ? 'true' : 'false';
        //Data for General Entries
        support.amount = this.formRef.current.getFieldValue('amount');
        support.brokery = st.brokery ? JSON.stringify(st.brokery) : '';
        support.gj_log_ref_id = st.data.gj_log_ref_id ? st.data.gj_log_ref_id : '';
        data.support = JSON.stringify(support);
        this.setState({ postLoader: true });
        HTTP('post', '/saleOrderDelivery/post/', data).then(res => {
          this.setState({ postLoader: false });
          if (!res) return false;
          this.props.history.push(`/${window.urlpk}/saleOrderLog`);
        });
        // });
      }//End if condition for formSubmitStatus
    }, 20);//End setTimeout to set form state on submit btn
  }//End function

  exceedQtyConfirm = () => {
    let stThis = this;
    confirm({
      title: 'Do you want to deliver more then deliverable quantity?',
      content: 'When clicked the Yes button, this dialog will be closed and submit the SO Delivery form',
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
    let data = this.state.detailData;
    // console.log(data);
    this.setState({ getLotListLoader: true });
    HTTP('get', '/saleOrderDelivery/get/getLotByGodownAndItem/acid/' + data.ac_ref_id + '/godid/' + godownId + '/itemid/' + data.item_ref_id + '/varid/' + data.variety_ref_id + '/orid/' + data.origin_ref_id + '/sellerid/' + data.seller_as_company_ref_id + '/sorid/' + (this.state.params.sor_id || '')).then(res => {
      this.setState({ getLotListLoader: false });
      if (!res) return false;
      this.setState({ data: { ...this.state.data, lotNumber: res.data } }, () => { callBack && callBack() })
    });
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
      console.log(fv.lot_details);
      let totalQty = ((fv.lot_details && fv.lot_details.length > 0 && singleObjSum(fv.lot_details.quantity)) || fv.cross_por_quantity)
      amount = totalQty * this.state.detailData.selling_price;
    }//End if condition

    //console.log(amount);
    if (this.state.detailData.broker_ref_id) {
      // console.log(this.state.detailData.brokery_details_json, amount, (this.state.totalQty || fv.cross_por_quantity), this.state.detailData.sukriRatio, bags, this.state.detailData.quantity, this.props.stv.st.dst.general.floatDigit);
      let dt = this.state.detailData;
      let data = POSOS.calculateBrokeryAndSukri(dt.brokery_details_json, amount, (this.state.totalQty || fv.cross_por_quantity), dt.sukriType, dt.sukriRatio, dt.sukriFixed, bags, this.state.detailData.quantity, this.props.stv.st.dst.general.floatDigit);
      if (!allowSukri) { data = { ...data, sukri: 0 }; }
      this.setState({ brokery: data, sukri: data.sukri }, () => {
        if (allowSukri) {
          this.formRef.current.setFieldsValue({ 'sukri': data.sukriDecimal, 'brokery': data.totalDecimal });//Display with two decimal
          this.onChangeField('sukri', data.sukriDecimal);
        } else {
          this.formRef.current.setFieldsValue({ 'sukri': 0, 'brokery': data.totalDecimal });//Display with two decimal
          this.onChangeField('sukri', 0);
        }//End if condition
        // allowSukri && this.formRef.current.setFieldsValue({ 'sukri': data.sukriDecimal, 'brokery': data.totalDecimal });//Display with two decimal
        // this.onChangeField('sukri', data.sukriDecimal);
      });
    } else {
      this.setState({ brokery: '', sukri: 0 }, () => {
        allowSukri && this.formRef.current.setFieldsValue({ 'sukri': 0, 'brokery': 0 });//Display with two decimal
        this.onChangeField('sukri', 0);
      });
    }//End if condition than if broker is exists
  }//End function

  getRemainingSOList = () => {
    this.setState({ getsoListLoader: true });
    HTTP('get', '/saleOrderDelivery/get/getRemainSOList').then(res => {
      this.setState({ getsoListLoader: false });
      if (!res) return false;
      this.setState({ soListData: res.data });
      //console.log(res);
    });
  }//End function

  disableBtn = () => {
    if (!this.formRef.current) { return false; }
    // if (this.formRef.current.getFieldValue('delivery_mode') === 'by_godown') {
    //   let comparableQuantity = this.props.match.params.id ? this.state.data.payable_qty : this.state.detailData.quantity;
    //   return this.state.totalQty > comparableQuantity;
    // } else { return false }//End function

    if (this.formRef.current.getFieldValue('delivery_mode') === 'by_godown') {
      //let comparableQuantity = this.props.match.params.id ? this.state.data.receivable_qty : this.state.detailData.quantity;
      // let comparableQuantity = this.state.data.payable_qty
      // let res = this.state.totalQty > comparableQuantity;      
      // return res ? 'Delivering more then available quantity' : false;
      return false;
    } else if (this.formRef.current.getFieldValue('delivery_mode') === 'by_po' && this.formRef.current.getFieldValue('cross_po_ref_id')) {
      if (this.state.totalQty > this.state.data.payable_qty) {
        return 'Delivering more then available quantity';
      }//End if condition
      if (this.state.totalQty > GetObjectFromArr(this.formRef.current.getFieldValue('cross_po_ref_id'), 'id', this.state.poListData).quantity) {
        return 'Delivering more then available PO quantity';
      }//End if condition
    } else {
      return false
    }//End function
  }//End function

  setOnAccountQtyAdjust = () => {
    let totalQty = this.state.totalQty;
    let onAccountDetail = this.state.detailData.on_acc_buyer_reduce_json;
    let onAccountQty = [];
    onAccountDetail.map((item, i) => {
      onAccountQty[i] = {
        'on_account_name': item.buyerName,
        'on_account_ref_id': item.id,
        'on_account_percentage': item.reduceByPercentage,
        'qty_out': (totalQty * item.reduceByPercentage) / 100
      }
      return true
    })//End map
    this.setState({ onAccountQtyAdjustment: onAccountQty });
  }//End function

  getData = (soid, sorid) => {
    soid = soid ? soid : 'false';
    sorid = sorid ? sorid : 'false';

    // var getSODetails = '';
    // if (this.state.params.details) {
    //   getSODetails = 'false';
    //   this.setState({ detailData: this.state.params.details });
    // } else {
    //   getSODetails = 'true';
    // }//End if condition
    var getSODetails = 'true'

    if (soid && soid !== 'false') {
      this.formRef.current.resetFields(['delivery_mode']);
      this.setState({ lotMultiFields: {}, totalQty: 0 });
      this.onChangeField('delivery_mode', '');
    }//End if condition

    this.setState({ getLoader: true });
    HTTP('get', '/saleOrderDelivery/get/index/soid/' + soid + '/sorid/' + sorid + '/sodetails/' + getSODetails).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      res = res.data;
      this.setState({ data: res });
      //console.log(res);
      //If server return detail data the set state
      res.detailData && this.setState({ detailData: res.detailData });
      //Set Fields for Edit
      if (sorid && sorid !== 'false') {
        let sorData = res.sorData;
        sorData.sor_date = SetDatePicker(sorData.sor_date);
        sorData.lot_details && (sorData.lot_details = JSON.parse(sorData.lot_details));
        this.setState({ formValues: { ...sorData } });
        delete sorData.lot_details;
        this.formRef.current.setFieldsValue({ delivery_mode: sorData.delivery_mode });
        this.calculateBrokeryAndSukri(sorData.no_of_bags, sorData.isSukriEdit);
        //alert(this.state.detailData.allowSukri)
        if (this.state.detailData.allowSukri !== 'true') { delete sorData.sukri; }
        delete sorData.isSukriEdit;
        if (sorData.delivery_mode === 'by_godown') {
          this.getLotListByGodown(sorData.godown_ref_id, () => { this.formRef.current.setFieldsValue(sorData); });
        } else {
          //If received mode is 'by_po'
          this.setState({ poListData: res.po_list, editTempDisabled: true }, () => {
            this.formRef.current.setFieldsValue(sorData);
            let e = parseFloat(sorData.cross_por_quantity)
            this.setState({ totalQty: e }, () => {
              this.setOnAccountQtyAdjust();
              this.formRef.current.setFieldsValue({
                amount: (e * this.state.detailData.selling_price),
                cross_por_quantity: sorData.cross_por_quantity
              });
            })
            // });
          })
          //-----------------------------------------------------------//
        }//End if condition
        // });
        //console.log(sorData)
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

  getRemainingPONumber = () => {
    this.setState({ getpoListLoader: true });
    //console.log(this.state.detailData);
    let dt = this.state.detailData;
    //console.log(dt);
    let cont = dt.ac_ref_id;
    let item = dt.item_ref_id;
    let vari = dt.variety_ref_id;
    let orig = dt.origin_ref_id;
    HTTP('get', '/saleOrderDelivery/get/getRemainPOListCross/cont/' + cont + '/item/' + item + '/vari/' + vari + '/ori/' + orig + '/comp/' + dt.seller_as_company_ref_id).then(res => {
      //console.log(res);
      this.setState({ getpoListLoader: false });
      if (!res) return false;
      this.setState({ poListData: res.data });
      //console.log(res);
    });
  }//End function


  deliverymodOnChange = async (e) => {
    this.onChangeField('delivery_mode', e);
    if (e === 'by_godown' && this.state.data.godown.length === 1) {
      this.setState({ 'godownFieldDisabledOnSingleLength': true });
      let godown_ref_id = this.state.data.godown[0].id;
      await this.formRef.current.setFieldsValue({ 'delivery_mode': e });
      await this.formRef.current.setFieldsValue({ 'godown_ref_id': godown_ref_id });
      this.onChangeField('godown_ref_id', godown_ref_id);
      this.getLotListByGodown(godown_ref_id);
      // });
      // });
    } else {
      this.setState({ 'godownFieldDisabledOnSingleLength': false });
      (e === 'by_po') && this.getRemainingPONumber();
    }//End if condition
  }//End if condition

  render() {
    const st = this.state;
    const fp = this.formRef.current;
    const allowSukri = (st.detailData.allowSukri === 'true');
    const sidePreviewHeight = this.props.match.params.id ? '317' : (allowSukri ? '392' : '452');
    const decimalDefault = this.props.stv.st.dst.general.floatDigit;
    return (
      <div>
        <PageTitle
          titleIcon="las la-truck"
          titleSpan="Sale Order"
          titleHeading="Delivery Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-up', label: 'Sale Order' },
            { iconLas: 'las la-truck', label: 'Sale Order Delivery Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              {st.detailData.so_number}
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/saleOrderLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Go to SO Log</Button>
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
                      <AntInput type="select" filter={true} label="Select SO Number" name="so_ref_id" options={st.soListData} setValueLabel={['id', 'so_number']} loading={st.getsoListLoader} onChange={e => this.getData(e, false, true)} />
                    </Col>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      {fp && !fp.getFieldValue('so_ref_id') && <Alert message="Please select SO Number to receive purchase" className="alert-between-form" type="info" showIcon />}
                      {fp && fp.getFieldValue('so_ref_id') && <Alert message="SO Number has been selected" type="success" style={{ marginTop: '20px' }} showIcon />}
                    </Col>
                  </Row>
                }

                <Row gutter={window.rowGutter}>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput label="Date" type="datepicker" disabledNextDate name="sor_date" placeholder="Please select date"
                      onChange={(e) => this.onChangeField('sor_date', e)}
                    // disabled={st.editTempDisabled}
                    />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <AntInput type="select" filter={true} label="Delivery Mode" name="delivery_mode" options={[
                      { value: 'by_godown', label: 'By Godown' },
                      { value: 'by_po', label: 'By PO' }
                    ]}
                      onChange={(e) => this.deliverymodOnChange(e)}
                      disabled={(!this.props.match.params.id && fp && !fp.getFieldValue('so_ref_id')) || st.editTempDisabled}
                    />
                  </Col>
                  <Col lg={8} md={8} sm={24} xs={24}>
                    {fp && fp.getFieldValue('delivery_mode') === 'by_godown' && <AntInput type="select" label="Godown" name="godown_ref_id" options={st.data.godown} setValueLabel={['id', 'godown_name']} onChange={(e) => { this.onChangeField('godown_ref_id', e); this.getLotListByGodown(e) }} disabled={st.godownFieldDisabledOnSingleLength} />}
                    {fp && fp.getFieldValue('delivery_mode') === 'by_po' && <AntInput type="select" label="PO Number" name="cross_po_ref_id" options={st.poListData} setValueLabel={['id', 'po_number']} onChange={(e) => this.onChangeField('cross_po_ref_id', e)} loading={st.getpoListLoader} disabled={st.editTempDisabled} />}
                    {fp && fp.getFieldValue('delivery_mode') === '' && <AntInput type="select" label="Godown / PO Number" name="temp" options={{}} disabled={true} />}
                  </Col>
                </Row>


                {fp && (fp.getFieldValue('delivery_mode') === 'by_po' && fp.getFieldValue('cross_po_ref_id')) &&
                  <Row gutter={window.rowGutter}>
                    <Col lg={16} md={16} sm={24} xs={24}>
                      <Alert message={`Available PO Quantity: ${GetObjectFromArr(fp.getFieldValue('cross_po_ref_id'), 'id', st.poListData).quantity}`} type="info" style={{ marginTop: '20px' }} showIcon />
                    </Col>
                    <Col lg={8} md={8} sm={24} xs={24}>
                      <button className="field-side-label-btn" type="button" onClick={() => this.setState({ onAccountModalVisible: true })}><i className="las la-th-large add_new_icon"></i> O/A Details</button>
                      <AntInput type="number" label="Quantity" name="cross_por_quantity" step={0} className="hide-arrow number-text-right" onChange={(e) => {
                        e = parseFloat(e)
                        this.onChangeField('cross_por_quantity', e);
                        this.setState({ totalQty: e }, async () => {
                          await fp.setFieldsValue({ amount: FloatNumber((e * st.detailData.selling_price), decimalDefault.floatDecimalPoint, decimalDefault.floatDecimalFixed) })
                          this.calculateBrokeryAndSukri(st.formValues.no_of_bags, st.formValues.isSukriEdit);
                          this.setOnAccountQtyAdjust();
                          // })
                        })
                      }}
                      // disabled={st.editTempDisabled}
                      />
                    </Col>
                  </Row>
                }


                {/* Godown Multi Fields */}
                {fp && (fp.getFieldValue('delivery_mode') === 'by_godown' && fp.getFieldValue('godown_ref_id')) &&
                  <MultipleLotFields
                    loadData={st.formValues.lot_details}
                    formProps={fp}
                    lotNumberList={st.data.lotNumber}
                    //godownList={st.data.godown}
                    //selectedGodown={fp.getFieldValue('godown_ref_id')}
                    getLotListLoader={st.getLotListLoader}
                    updateList={this.updateList}
                    totalQty={e => this.setState({ totalQty: e }, async () => {
                      await fp.setFieldsValue({ amount: FloatNumber((e * st.detailData.selling_price), decimalDefault.floatDecimalPoint, decimalDefault.floatDecimalFixed) });
                      this.calculateBrokeryAndSukri(st.formValues.no_of_bags, st.formValues.isSukriEdit);
                      this.setOnAccountQtyAdjust();
                      // });
                    })}
                    onChange={e => this.setState({ lotMultiFields: e })}
                    viewOnAccDetails={() => this.setState({ onAccountModalVisible: true })}
                    visibleOnAccountLink={st.detailData.on_acc_buyer_reduce_id.split(',').length > 1}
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
                            {/* {st.brokery.total ? <React.Fragment><button type="button" onClick={() => this.setState({ brokeryDetailModal: true })}><i className="las la-th-large" /> Details </button></React.Fragment> : ''} */}
                            {/* {!st.getLoader && <button type="button" onClick={() => this.setState({ editSukri: true }, () => { fp.setFieldsValue({ sukri: st.holdEditSukri }); this.onChangeField('sukri', st.holdEditSukri) })}><i className="las la-edit" /> Edit</button>} */}
                          </React.Fragment>
                        }
                      </div>
                      <AntInput type="number" label="Sukri" name="sukri" step={0} comma={true} className="hide-arrow number-text-right" onChange={(e) => this.onChangeField('sukri', e)} disabled={!st.editSukri} />
                    </Col>
                  }
                  <Col lg={8} md={8} sm={24} xs={24}>
                    <div className="field-side-label">
                      {(!allowSukri && st.brokery.total) ? <React.Fragment><button type="button" onClick={() => this.setState({ brokeryDetailModal: true })}><i className="las la-th-large" /> Brokery Details </button></React.Fragment> : ''}
                    </div>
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
              <ScreenLoader active={st.getLoader && !st.params.details} tip={<span>Loading SO Detail<br />Please wait...</span>}>
                {(st.getLoader && !st.params.details) ? <div className={`h-${sidePreviewHeight}`}></div> :
                  !st.detailData.id ?
                    <div className={`h-${sidePreviewHeight} flex-c-m`}>
                      <div className="text-center">
                        <i className="las la-exclamation-circle fs-80"></i>
                        <p>Please select SO Number view details</p>
                      </div>
                    </div>
                    :
                    <React.Fragment>
                      <ViewDetails data={st.detailData} offModal={true} height={`${sidePreviewHeight}px`} containerClassName="p-r-3" />
                      <Alert message={`Total Payable Quantity : ${this.state.data.payable_qty}`} type="info" style={{ marginTop: '20px' }} showIcon />
                    </React.Fragment>
                }
              </ScreenLoader>
            </div>
          </Col>
        </Row>
        <BrokeryDetailModal visible={st.brokeryDetailModal} onCancel={() => this.setState({ brokeryDetailModal: false })} brokeryState={st.brokery} isAllowSukri={allowSukri} />
        <OnAccountReceiveModal visible={st.onAccountModalVisible} onCancel={() => this.setState({ onAccountModalVisible: false })} details={st.onAccountQtyAdjustment} totalSelectedQuantity={st.totalQty} />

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
          this.state.params.sor_id ? this.state.params.sor_id : ''
        );
      });
    } else {
      this.getRemainingSOList();
    }//End if condition
  }//End componentDidMount
}//End class

export default connect(StoreGet)(SaleOrderDeliveryForm);