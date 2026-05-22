import React, { Component } from 'react';
import PageTitle from '../../mutual/pageTitle';
import { Row, Col, Form, Steps, Tooltip, Button } from 'antd';
import { HTTP, InsertRowInList, GetCurrentDate, setFormStateValues, isJSON, LoadArrLocalStorage, GetObjectFromArr, SetDatePicker } from '../../../services';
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

class PurchaseOrderForm extends Component {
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
      toggleEditAllowSukriSwitch: true,
      bp: window.userData.userBranchList[0] && window.userData.userBranchList[0].branchPrefix // User Branch Prefix
    }//End state
  }//End constructor
  formRef = React.createRef();
  submitForm = (values) => {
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
    HTTP('post', '/purchaseOrder/post/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) return false;
      this.setState({ resetFormRefField: true }, () => { this.setState({ resetFormRefField: false }) });
      this.formRef.current.resetFields();
      if (this.props.match.params.id) {
        this.props.history.push(`/${window.urlpk}/purchaseOrderLog`);
      } else {
        //console.log(res);
        let new_po_number = res.new_po_number.po_number;
        let selectedDate = this.state.formValues.po_date;
        let formValues = { 'po_number_prifix': new_po_number.split('-')[0], 'po_number': new_po_number, 'po_number_edit_year': new_po_number.split('-')[this.state.bp ? 3 : 2], 'po_date': this.props.stv.st.formSetting.po.resetDateOnSubmit ? GetCurrentDate('DD-MM-YYYY') : selectedDate, 'allowPartialBrokery': this.props.stv.st.dst.form.po.allowPartialBrokery, user_br_ref_id: values.user_br_ref_id }
        //Set allow sukri or not by default setting
        let allowSukriInDefaultSetting = this.props.stv.st.dst.form.po.allowSukri;
        if (allowSukriInDefaultSetting) {
          formValues = {
            ...formValues,
            allowSukri: true,
            sukriType: this.props.stv.st.dst.form.po.sukriType,
            sukriRatio: this.props.stv.st.dst.form.po.sukriPercentage,
            sukriFixed: this.props.stv.st.dst.form.po.sukriFixed
          }
        } else { formValues = { ...formValues, allowSukri: false } };
        this.setState({ formValues: formValues }, () => {
          this.setState({ currentStep: 0 });
          this.formRef.current.setFieldsValue({ po_number: res.new_po_number.po_number, po_date: SetDatePicker(this.state.formValues.po_date), allowSukri: (formValues.allowSukri ? true : false), sukriType: formValues.sukriType, sukriRatio: formValues.sukriRatio, sukriFixed: formValues.sukriFixed, allowPartialBrokery: formValues.allowPartialBrokery, user_br_ref_id: this.state.formValues.user_br_ref_id });
          //Toggle is sukri ratio is in edit mode
          // if (this.state.toggleEditAllowSukriSwitch) { this.setState({ toggleEditAllowSukriSwitch: false }); }
          //console.log(this.state.formValues);
        });
      }//End if condition
      //alert('Hit');
      //console.log(res);
    });
  }//End function

  updateListData = (newData, listName, fieldName, setOnChangeField = true) => {
    let data = this.state.data;
    data[listName] = InsertRowInList(newData, data[listName]);
    this.setState({ data });
    let fieldObj = {};
    fieldObj[fieldName] = newData.id;
    //console.log(fieldObj);
    this.formRef.current.setFieldsValue(fieldObj);
    setOnChangeField && this.onChangeField(fieldName, newData.id);
  }//End function

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    });
  }//End function

  nextStep = () => { this.setState({ currentStep: (this.state.currentStep + 1) }) }//End function
  backStep = () => { this.setState({ currentStep: (this.state.currentStep - 1) }) }//End function

  render() {
    const appSetting = this.props.stv.st;//App Setting
    const devPOSetting = appSetting.dst.form.po;//Add default setting
    const st = this.state;
    const fp = this.formRef.current;
    const pofs = appSetting.formSetting.po;
    const sstd = pofs.stepOrSectionTitle;//Setp / Section title and description
    const dspomb = devPOSetting.miltiBroker;//Default setting PO multi broker
    const dspooab = devPOSetting.miltiOnAccountOf || this.state.formValues.is_multi_on_account === 'true';//Default setting PO multi On Account of (Buyer)
    const fv = this.state.formValues;
    // console.log(fp)
    return (
      <div className="po-form-container">
        <PageTitle
          titleIcon="las la-file-medical"
          titleSpan="Purchase Order"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
            { iconLas: 'las la-file-medical', label: 'Purchase Order Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/purchaseOrderLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Go to PO Log</Button>
            </div>
          }
        />
        <div>
          <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
            <Row gutter={window.rowGutter}>
              <Col lg={19} md={24} sm={24} xs={24}>
                <div className="container">
                  <ScreenLoader active={st.getLoader}>
                    <AntInput type="text" name="id" containerClassName="hidden-field" noRequired={true} />
                    <Row gutter={window.rowGutter}>
                      <Col lg={12} md={24} sm={24} xs={24}>
                        <FormRefNumber label="PO Number" name="po_number" placeholder="Please type PO Number"
                          data={st.data.po_number}
                          onChange={(e) => this.onChangeField('po_number', e)}
                          onYearChange={(e) => this.onChangeField('po_number_edit_year', e)}
                          disableEdit={st.data.partialReceived}
                          closeEditTrigger={st.resetFormRefField}
                          formProps={fp}
                          onChangeBranch={(trCode, branchId) => {
                            this.setState({ formValues: { ...st.formValues, po_number: trCode } });
                            this.onChangeField('user_br_ref_id', branchId);
                          }}
                        />
                      </Col>
                      {/* <Col lg={6} md={0} sm={0} xs={0}></Col> */}
                      <Col lg={6} md={0} sm={0} xs={0}></Col>
                      <Col lg={6} md={12} sm={12} xs={24}>
                        <AntInput label="Date" type="datepicker" disabledNextDate name="po_date" placeholder="Please select date" onChange={(e) => this.onChangeField('po_date', e)} />
                      </Col>
                    </Row>
                    <div className="step_container">
                      <Steps responsive={true} current={st.currentStep} onChange={(e) => (pofs.allowClickOnSteps ? this.setState({ currentStep: e }) : false)}>
                        <Step title={sstd.title1} description={sstd.desc1} />
                        {dspooab && <Step title={sstd.title2} description={sstd.desc2} />}
                        <Step title={sstd.title3} description={sstd.desc3} />
                        {!pofs.separateDelivery && <Step title={sstd.title4} description={sstd.desc4} />}
                      </Steps>
                    </div>
                    {st.currentStep === 0 && <ItemDetails formProps={fp} data={st.data} updateData={this.updateListData} onChangeField={this.onChangeField} formValues={fv} storeGet={this.props.stv.poform1} storePost={(e) => { this.props.post_stv('poform1', e); this.setState({ formNameState: true }) }} miltiBroker={dspomb} />}
                    {(st.currentStep === 1 && dspooab) && <BuyerOnAccount formProps={fp} data={st.data} updateData={this.updateListData} onChangeField={this.onChangeField} formValues={fv} next={() => this.setState({ formNameState: true })} back={() => this.backStep()} />}
                    {(dspooab ? st.currentStep === 2 : st.currentStep === 1) && <SodaDetails formProps={fp} data={st.data} updateData={this.updateListData} onChangeField={this.onChangeField} formValues={fv} next={() => this.setState({ formNameState: true })} submit={() => this.setState({ formSubmit: true, formNameState: true })} back={() => this.backStep()} postLoader={st.postLoader} separateDelivery={pofs.separateDelivery} offMiltiOnAccount={dspooab} />}
                    {((dspooab ? st.currentStep === 3 : st.currentStep === 2) && !pofs.separateDelivery) && <DeliveryMethod formProps={fp} data={st.data} updateData={this.updateListData} onChangeField={this.onChangeField} formValues={fv} submit={() => this.setState({ formSubmit: true, formNameState: true })} back={() => this.backStep()} postLoader={st.postLoader} />}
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
                        <p className="heding">Seller:</p>
                        <p className="value">{fv.seller_ref_id ? GetObjectFromArr(fv.seller_ref_id, 'id', st.data.seller).ac_name : '-'}</p>
                        {!st.data.singleCompany &&
                          <React.Fragment>
                            <p className="heding">Buyer:</p>
                            <p className="value">{fv.buyer_as_company_ref_id ? GetObjectFromArr(fv.buyer_as_company_ref_id, 'id', st.data.buyer_as_company).company_name : '-'}</p>
                          </React.Fragment>
                        }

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

                        {devPOSetting.allowSukri &&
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
                                    <div className="sec-2"><AntInput type="number" step={0} comma={true} name="sukriFixed" className="hide-arrow number-text-right" onChange={(e) => this.onChangeField('sukriFixed', e)} disabled={!st.toggleEditAllowSukriSwitch} /></div>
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
    HTTP('get', '/purchaseOrder/get/index/' + id).then(res => {
      this.setState({ getLoader: false });
      if (!res) return false;
      //console.log(res)
      let formValues = res.formValues;
      if (id && res.formValues) {
        let fv = res.formValues;
        fv.brokery_details && (fv.brokery_details = JSON.parse(fv.brokery_details));
        fv.on_account_details && (fv.on_account_details = JSON.parse(fv.on_account_details));
        fv.delivery_details && (fv.delivery_details = JSON.parse(fv.delivery_details));
        formValues = { ...formValues, 'po_number_prifix': res.formValues.po_number.split('-')[0], 'po_number': res.formValues.po_number, 'po_number_edit_year': res.formValues.po_number.split('-')[this.state.bp ? 3 : 2] }
        if (formValues.user_br_ref_id) { this.formRef.current.setFieldsValue({ user_br_ref_id: formValues.user_br_ref_id }); }
        // alert('asf');
        // this.formRef.current.setFieldsValue({ id: formValues.id, po_number: formValues.po_number, po_date: SetDatePicker(formValues.po_date), sukriRatio: formValues.sukriRatio })
      } else {
        formValues = { 'po_date': GetCurrentDate('DD-MM-YYYY') };//Set current date id it new form
        //Set PO Number Essentials And Partial Brokery
        let po_number = res.data.po_number.po_number;
        formValues = {
          ...formValues,
          'po_number_prifix': po_number.split('-')[0],
          'po_number': po_number,
          'po_number_edit_year': po_number.split('-')[this.state.bp ? 3 : 2],
          'allowPartialBrokery': this.props.stv.st.dst.form.po.allowPartialBrokery
        }
        //Set allow sukri or not by default setting
        let allowSukriInDefaultSetting = this.props.stv.st.dst.form.po.allowSukri;
        if (allowSukriInDefaultSetting) {
          formValues = {
            ...formValues,
            allowSukri: true,
            sukriType: this.props.stv.st.dst.form.po.sukriType,
            sukriRatio: this.props.stv.st.dst.form.po.sukriPercentage,
            sukriFixed: this.props.stv.st.dst.form.po.sukriFixed
          }
        } else { formValues = { ...formValues, allowSukri: false } };
      }//End if condition
      //Check company is single or multiple
      let bacl = res.data.buyer_as_company.length;
      res.data.singleCompany = (bacl > 0 && bacl === 1) ? true : false;
      this.setState({ data: res.data, formValues: formValues }, () => {
        this.formRef.current.setFieldsValue({ id: formValues.id, po_number: formValues.po_number, po_date: SetDatePicker(formValues.po_date), allowSukri: (formValues.allowSukri ? true : false), sukriType: formValues.sukriType, sukriRatio: formValues.sukriRatio, sukriFixed: formValues.sukriFixed, allowPartialBrokery: formValues.allowPartialBrokery })
      });
      //console.log(res);
    });
  }//End componentDidMount
}//End class

export default connect(StoreGet, StorePost)(PurchaseOrderForm);