import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Row, Col, Form, Steps, Tooltip, Button } from 'antd';
import { HTTP, InsertRowInList, GetCurrentDate, setFormStateValues, isJSON, LoadArrLocalStorage, GetObjectFromArr, arraySumByProperty, SetDatePicker } from '../../../services';
import { AntInput } from '../../../externalComponents/antd-fields';
import ItemDetails from './partial/1_item_details';
import BuyerOnAccount from './partial/2_buyer_on_account';
import SodaDetails from './partial/3_soda_details';
import DeliveryMethod from './partial/4_delivery_method';
import ScreenLoader from '../../../externalComponents/screen-loader';

import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import StorePost from '../../../../store/post';
import FormRefNumber from '../../mutual/formRefNo';

import '../styles.less';

const { Step } = Steps;

class SaleOrderForm extends Component {
  constructor(props) {
    super(props);
    this.state = {
      getLoader: false,
      postLoader: false,
      resetFormRefField: false,
      currentStep: 0,
      formNameState: false,
      formSubmit: false,
      data: {},
      formValues: {},
      formValuesHold: null,
      onAcc: [],
      setSellerObj: [],
      toggleEditAllowSukriSwitch: true,
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (e) => {
    // e.preventDefault();
    //Wait 0.5 sec to set state on submit btn
    setTimeout(() => {
      if (this.state.formNameState) {
        this.setState({ formNameState: false });
        // this.formRef.current.validateFields((err, values) => {
        // if (err) { return false }//End if condition
        if (this.state.formSubmit) {
          this.setState({ formSubmit: false });
          this.postData(this.state.formValues);
        } else {
          this.nextStep();
        }//End if condition
        // });
      }//End if condition
    }, 20);//End setTimeout to set form state on submit btn
  }//End function

  postData = (values) => {
    //console.log(values);
    this.setState({ postLoader: true });
    if (values.brokery_details && !isJSON(values.brokery_details)) { values.brokery_details = JSON.stringify(values.brokery_details) }
    if (values.on_account_details && !isJSON(values.on_account_details)) { values.on_account_details = JSON.stringify(values.on_account_details) }
    if (values.delivery_details && !isJSON(values.delivery_details)) { values.delivery_details = JSON.stringify(values.delivery_details) }
    //console.log(values);
    HTTP('post', '/saleOrder/post/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      this.formRef.current.resetFields();
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/saleOrderLog`);
      } else {
        //console.log(res);
        let new_so_number = res.new_so_number.so_number;
        let selectedDate = this.state.formValues.so_date;
        let formValues = { 'so_number_prifix': new_so_number.split('-')[0], 'so_number': new_so_number, 'so_number_edit_year': new_so_number.split('-')[this.state.bp ? 3 : 2], 'so_date': this.props.stv.st.formSetting.so.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate, 'allowPartialBrokery': this.props.stv.st.dst.form.so.allowPartialBrokery, user_br_ref_id: values.user_br_ref_id }
        //Set allow sukri or not by default setting
        let allowSukriInDefaultSetting = this.props.stv.st.dst.form.so.allowSukri;
        if (allowSukriInDefaultSetting) {
          formValues = {
            ...formValues,
            allowSukri: true,
            sukriType: this.props.stv.st.dst.form.so.sukriType,
            sukriRatio: this.props.stv.st.dst.form.so.sukriPercentage,
            sukriFixed: this.props.stv.st.dst.form.so.sukriFixed
          }
        } else { formValues = { ...formValues, allowSukri: false } };
        this.setState({ formValues: formValues }, () => {
          this.setState({ currentStep: 0 });
          this.formRef.current.setFieldsValue({ so_number: res.new_so_number.so_number, so_date: SetDatePicker(this.state.formValues.so_date), allowSukri: (formValues.allowSukri ? true : false), sukriType: formValues.sukriType, sukriRatio: formValues.sukriRatio, sukriFixed: formValues.sukriFixed, allowPartialBrokery: formValues.allowPartialBrokery, user_br_ref_id: this.state.formValues.user_br_ref_id })
          //console.log(this.state.formValues);
        });
      }//End if condition
      //alert('Hit');
      //console.log(res);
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

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    })
  }//End function

  setSellerObjForSideWidget = (obj) => {
    this.setState({ setSellerObj: obj });
    //console.log(obj);
  }//End function

  nextStep = () => { this.setState({ currentStep: (this.state.currentStep + 1) }) }//End function
  backStep = () => { this.setState({ currentStep: (this.state.currentStep - 1) }) }//End function

  render() {
    const devSOSetting = this.props.stv.st.dst.form.so;//Add default setting
    const st = this.state;
    const fp = this.formRef.current;
    const sofs = this.props.stv.st.formSetting.so;
    const sstd = this.props.stv.st.formSetting.so.stepOrSectionTitle;//Setp / Section title and description
    const dssomb = this.props.stv.st.dst.form.so.miltiBroker;//Default setting SO multi broker
    const fv = this.state.formValues;
    return (
      <div className="so-form-container">
        <PageTitle
          titleIcon="las la-file-export"
          titleSpan="Sale Order"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-up', label: 'Sale Order' },
            { iconLas: 'las la-file-export', label: 'Sale Order form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/saleOrderLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Go to SO Log</Button>
            </div>
          }
        />
        <div>
          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
            <Row gutter={window.rowGutter}>
              <Col lg={19} md={24} sm={24} xs={24}>
                <div className="container">
                  <ScreenLoader active={st.getLoader}>
                    <AntInput name="id" containerClassName="hidden-field" noRequired={true} />
                    <Row gutter={window.rowGutter}>
                      <Col lg={12} md={24} sm={24} xs={24}>
                        <FormRefNumber label="SO Number" name="so_number" placeholder="Please type SO Number" value={fv.so_number}
                          data={st.data.so_number}
                          onChange={(e) => this.onChangeField('so_number', e)}
                          onYearChange={(e) => this.onChangeField('so_number_edit_year', e)}
                          disableEdit={st.data.partialReceived}
                          closeEditTrigger={st.resetFormRefField}
                          formProps={fp}
                          onChangeBranch={(trCode, branchId) => {
                            this.setState({ formValues: { ...st.formValues, so_number: trCode } });
                            this.onChangeField('user_br_ref_id', branchId);
                          }}
                        />
                      </Col>
                      {/* <Col lg={6} md={0} sm={0} xs={0}></Col> */}
                      <Col lg={6} md={0} sm={0} xs={0}></Col>
                      <Col lg={6} md={12} sm={12} xs={24}>
                        <AntInput label="Date" type="datepicker" disabledNextDate name="so_date" placeholder="Please select date" value={fv.so_date} onChange={(e) => this.onChangeField('so_date', e)} />
                      </Col>
                    </Row>
                    <div className="step_container">
                      <Steps responsive={true} current={st.currentStep} onChange={(e) => (sofs.allowClickOnSteps ? this.setState({ currentStep: e }) : false)}>
                        <Step title={sstd.title1} description={sstd.desc1} />
                        <Step title={sstd.title2} description={sstd.desc2} />
                        <Step title={sstd.title3} description={sstd.desc3} />
                        {!sofs.separateDelivery && <Step title={sstd.title4} description={sstd.desc4} />}
                      </Steps>
                    </div>
                    {st.currentStep === 0 && <ItemDetails setSellerObj={this.setSellerObjForSideWidget} formProps={fp} data={st.data} updateData={this.updateListData} onChangeField={this.onChangeField} formValues={fv} storeGet={this.props.stv.poform1} storePost={(e) => { this.props.post_stv('poform1', e); this.setState({ formNameState: true }) }} miltiBroker={dssomb} updateAccountData={(e) => this.setState({ onAcc: e })} />}
                    {st.currentStep === 1 && <BuyerOnAccount formProps={fp} data={st.data} holdData={st.formValuesHold} setholdFvToSame={(e) => { this.setState({ formValuesHold: e }) }} onAccData={st.onAcc} onChangeField={this.onChangeField} formValues={fv} next={() => this.setState({ formNameState: true })} back={() => this.backStep()} />}
                    {st.currentStep === 2 && <SodaDetails formProps={fp} data={st.data} onChangeField={this.onChangeField} formValues={fv} next={() => this.setState({ formNameState: true })} submit={() => this.setState({ formSubmit: true, formNameState: true })} back={() => this.backStep()} postLoader={st.postLoader} separateDelivery={sofs.separateDelivery} />}
                    {st.currentStep === 3 && (!sofs.separateDelivery) && <DeliveryMethod formProps={fp} data={st.data} onChangeField={this.onChangeField} formValues={fv} submit={() => this.setState({ formSubmit: true, formNameState: true })} back={() => this.backStep()} postLoader={st.postLoader} />}
                  </ScreenLoader>
                </div>
              </Col>
              <Col lg={5} md={24} sm={24} xs={24}>
                <ScreenLoader active={st.getLoader}>
                  {st.getLoader ? <div className="h-210"></div> :
                    <React.Fragment>
                      <div className="container side_details">
                        <p className="heding">Total Quantity:</p>
                        <p className="value">{fv.quantity ? fv.quantity : '-'}</p>
                        {!st.data.singleCompany &&
                          <React.Fragment>
                            <p className="heding">Seller:</p>
                            <p className="value">{fv.seller_as_company_ref_id ? GetObjectFromArr(fv.seller_as_company_ref_id, 'id', st.setSellerObj).company_name : '-'}</p>
                          </React.Fragment>
                        }
                        <p className="heding">Buyer:</p>
                        <p className="value">{fv.buyer_ref_id ? GetObjectFromArr(fv.buyer_ref_id, 'id', st.data.buyer).ac_name : '-'}</p>

                        <div className="setting-side-section">
                          <h3 className="heading">
                            <div className="sec-1"><i className="las la-money-bill" /> Brokery Settings</div>
                            <div className="sec-2"></div>
                          </h3>
                          <div className="flex-sb-m m-b-10">
                            <div><label>Allow Partial Brokery</label></div>
                            <div><AntInput type="switch" size={'small'} noRequired={true} name="allowPartialBrokery" onChange={(e) => this.onChangeField('allowPartialBrokery', e)} disabled={!st.toggleEditAllowSukriSwitch || st.data.partialReceived} /></div>
                          </div>
                        </div>

                        {devSOSetting.allowSukri &&
                          <div className="setting-side-section">
                            <h3 className="heading">
                              <div className="sec-1"><i className="las la-hand-holding-usd" /> Sukri Settings</div>
                              <div className="sec-2">{!st.data.partialReceived &&
                                <React.Fragment>
                                  <Tooltip placement="top" title={`${fv.allowSukri ? 'Disable' : 'Enable'} Sukri`}>
                                    <span><AntInput type="switch" size={'small'} noRequired={true} name="allowSukri" onChange={(e) => this.onChangeField('allowSukri', e)} /></span>
                                  </Tooltip>
                                  {/* <button className="btnToLink link-color" type="button" onClick={() => this.setState({ toggleEditAllowSukriSwitch: !st.toggleEditAllowSukriSwitch })}><i className="las la-edit add_new_icon"></i> Edit</button> */}
                                </React.Fragment>
                              }</div>
                            </h3>
                            {/* <div className="form-field">
                              <div className="sec-1"><label>Allow Sukri</label></div>
                              <div className="sec-2"><AntInput type="switch" size={'small'} noRequired={true} name="allowSukri" onChange={(e) => this.onChangeField('allowSukri', e)} disabled={!st.toggleEditAllowSukriSwitch} /></div>
                            </div> */}
                            {fv.allowSukri ?
                              <React.Fragment>
                                <div className="form-field">
                                  <div className="sec-1"><label>Sukri Type</label></div>
                                  <div className="sec-2"><AntInput type="select" name="sukriType" options={[{ 'label': 'Percentage', 'value': '1' }, { 'label': 'Fixed Amount', 'value': '2' }]} onChange={(e) => this.onChangeField('sukriType', e)} disabled={!st.toggleEditAllowSukriSwitch || st.data.partialReceived} /></div>
                                </div>
                                {fv.sukriType === '1' &&
                                  <div className="form-field">
                                    <div className="sec-1"><label>Sukri Ratio</label></div>
                                    <div className="sec-2"><AntInput type="inputNumber" step={0} max={99} numPostFix={'%'} name="sukriRatio" className="hide-arrow number-text-right" onChange={(e) => this.onChangeField('sukriRatio', e)} disabled={!st.toggleEditAllowSukriSwitch || st.data.partialReceived} /></div>
                                  </div>
                                }
                                {fv.sukriType === '2' &&
                                  <div className="form-field">
                                    <div className="sec-1"><label>Sukri Amount</label></div>
                                    <div className="sec-2"><AntInput type="number" step={0} comma={true} name="sukriFixed" className="hide-arrow number-text-right" onChange={(e) => this.onChangeField('sukriFixed', e)} disabled={!st.toggleEditAllowSukriSwitch || st.data.partialReceived} /></div>
                                  </div>
                                }
                              </React.Fragment>
                              : <span className="disabled-label">Sukri Disabled</span>
                            }
                          </div>
                        }
                      </div>
                    </React.Fragment>
                  }
                </ScreenLoader>

                {((st.onAcc.length > 0) && fv.seller_as_company_ref_id) &&
                  <ScreenLoader active={st.getLoader}>
                    {st.getLoader ? <div className="h-210"></div> :
                      <div className="container side_details m-t-15">
                        <h3 className="main-heading">Available Buyer(s) Quantity</h3>
                        {st.onAcc.map((i, k) => {
                          return (
                            <React.Fragment key={k}>
                              <div className="flex-sb">
                                <p className="heding">{i.ac_name}</p>
                                <p className="m-0">{Number(i.quantity.toFixed(2))}</p>
                              </div>
                              <p className="value"></p>
                            </React.Fragment>
                          )
                        })}
                        {st.onAcc.length > 1 &&
                          <div className="flex-sb">
                            <p className="heding">Total</p>
                            <p className="m-0"><b>{arraySumByProperty(st.onAcc, 'quantity', 2)}</b></p>
                          </div>
                        }
                      </div>
                    }
                  </ScreenLoader>
                }
              </Col>
            </Row>
          </Form>
        </div>
      </div>
    )//End Return statement
  }//end End Render
  componentDidMount() {
    this.setState({ getLoader: true });
    let id = this.props.match.params.id ? LoadArrLocalStorage(this.props.match.params.id) : '';
    HTTP('get', '/saleOrder/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res);
      let formValues = res.formValues;
      if (id && res.formValues) {
        let fv = res.formValues;
        res.data.id = id;
        fv.brokery_details && (fv.brokery_details = JSON.parse(fv.brokery_details));
        fv.on_acc_buyer_reduce = fv.on_acc_buyer_reduce_json;
        fv.delivery_details && (fv.delivery_details = JSON.parse(fv.delivery_details));
        formValues = { ...formValues, 'so_number_prifix': res.formValues.so_number.split('-')[0], 'so_number': res.formValues.so_number, 'so_number_edit_year': res.formValues.so_number.split('-')[this.state.bp ? 3 : 2] }
        if (formValues.user_br_ref_id) { this.formRef.current.setFieldsValue({ user_br_ref_id: formValues.user_br_ref_id }); }
        this.setState({ formValuesHold: { ...formValues } });//It's for onAccount Changes check
      } else {
        formValues = { 'so_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set SO Number Essentials
        let so_number = res.data.so_number.so_number;
        formValues = {
          ...formValues,
          'so_number_prifix': so_number.split('-')[0],
          'so_number': so_number,
          'so_number_edit_year': so_number.split('-')[this.state.bp ? 3 : 2],
          'allowPartialBrokery': this.props.stv.st.dst.form.so.allowPartialBrokery
        }
        //Set allow sukri or not by default setting
        let allowSukriInDefaultSetting = this.props.stv.st.dst.form.so.allowSukri;
        if (allowSukriInDefaultSetting) {
          formValues = {
            ...formValues,
            allowSukri: true,
            sukriType: this.props.stv.st.dst.form.so.sukriType,
            sukriRatio: this.props.stv.st.dst.form.so.sukriPercentage,
            sukriFixed: this.props.stv.st.dst.form.so.sukriFixed,
          }
        } else { formValues = { ...formValues, allowSukri: false } };

        //Check company is single or multiple
        let bacl = parseInt(res.data.company_count);
        res.data.singleCompany = (bacl > 0 && bacl === 1) ? true : false;
      }//End if condition
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({ id: formValues.id, so_number: formValues.so_number, so_date: SetDatePicker(formValues.so_date), allowSukri: (formValues.allowSukri ? true : false), sukriType: formValues.sukriType, sukriRatio: formValues.sukriRatio, sukriFixed: formValues.sukriFixed, allowPartialBrokery: formValues.allowPartialBrokery })
      });
      //console.log(res);
    });
  }//End componentDidMount
}//End class

export default connect(StoreGet, StorePost)(SaleOrderForm);