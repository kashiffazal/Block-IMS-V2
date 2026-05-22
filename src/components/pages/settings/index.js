import React, { Component } from 'react';
import { Form, Button, Row, Col, Collapse } from 'antd';
import Fade from 'react-reveal/Fade';
import { connect } from 'react-redux';
import StoreGet from '../../../store/get';
import StorePost from '../../../store/post';
import PageTitle from '../mutual/pageTitle';
import { HTTP, SetUserSetting } from '../../services';

import AppDefaultSetting from './partial/0_app_default_setting';
import SettingGeneral from './partial/1_general_setting';
import SettingCOA from './partial/2_coa_settings';
import SettingForms from './partial/3_forms_settings';
import SettingLogs from './partial/4_logs_settings';
import NarrationForm from './partial/gj_nar_partials/1_1_narrationForm';

import './styles.less';

const { Panel } = Collapse;

class Settings extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      currentStep: 1,
      defaultCurrentStep: null,
      formValues: null,
      globalLoader: false,
      transferData: null,
    }//End state
  }//End constructor
  formRef = React.createRef();

  handle_submit_coa = (values) => {
    values = { ...this.state.formValues, ...values };
    this.setState({ loader: true });
    // console.log(values);
    if (values.selectedTransactionYear && (typeof values.selectedTransactionYear === 'object')) {
      // console.log(values.selectedTransactionYear);
      values.selectedTransactionYear = values.selectedTransactionYear.join(',');
    }//End if condition
    HTTP('post', '/settingJSON/post/', values).then(res => {
      this.setState({ loader: false });
      if (!res) { return false };
      // console.log(res);
      SetUserSetting(res.data);
      this.props.post_stv('st', res.data);
    });
  }//End function

  onChangeField = (fieldName, fieldValue) => {
    let newValueObj = {};
    newValueObj[fieldName] = fieldValue;
    this.setState({ formValues: { ...this.state.formValues, ...newValueObj } });
    // console.log(fieldName, fieldValue);
  }//End function

  changeStep = (currentStep, defaultCurrentStep) => {
    if (typeof defaultCurrentStep !== 'undefined') {
      this.setState({ currentStep: currentStep, defaultCurrentStep: defaultCurrentStep })
    } else {
      this.setState({ currentStep: currentStep, defaultCurrentStep: null })
    }//End if condition
    this.setState({ transferData: null })
  }//End function

  render() {
    // const fp = this.formRef.current;
    const st = this.state;
    const fv = this.state.formValues;
    return (
      <div className="">
        <PageTitle
          titleIcon="las la-cog"
          titleSpan="Settings"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[{ iconLas: 'las la-cog', label: 'Settings' }]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/companies')}><i className="fs-18 las la-industry pos-relative top-2" /> &nbsp;Add Company(s)</Button>
            </div>
          }
        />
        <div className="container setting_container">
          <Row gutter={window.rowGutter}>
            <Col lg={8} md={8}>
              <Fade bottom cascade>
                <div className="custom_step_container">
                  <div className={st.currentStep === 1 ? "step active" : "step"} onClick={() => this.changeStep(1)}>
                    <i className="las la-cogs" />
                    <h2>General Settings</h2>
                    <p>Transaction year and GJ narration format etc.</p>
                  </div>
                  <div className={st.currentStep === 2 ? "step active" : "step"} onClick={() => this.changeStep(2)}>
                    <i className="las la-address-book" />
                    <h2>Chart of Account</h2>
                    <p>Contract prefix etc.</p>
                  </div>
                  <div className={st.currentStep === 3 ? "step active" : "step"} onClick={() => this.changeStep(3)}>
                    <i className="las la-folder-open" />
                    <h2>Forms</h2>
                    <p>Form steps for PO, SO etc.</p>
                  </div>
                  <div className={st.currentStep === 4 ? "step active" : "step"} onClick={() => this.changeStep(4)}>
                    <i className="las la-th-list" />
                    <h2>Logs</h2>
                    <p>Logs steps for PO, SO etc.</p>
                  </div>

                  <Collapse className="defaultSettingContainer">
                    <Panel header={
                      <div className={st.currentStep === 0 ? "step active" : "step"}>
                        <i className="las la-cog" />
                        <h2>Default Setting</h2>
                        <p>Application default setting for all users</p>
                      </div>
                    } key="1">
                      <div className={(st.currentStep === 0 && st.defaultCurrentStep === 0) ? "step active" : "step"} onClick={() => this.changeStep(0, 0)}>
                        <i className="las la-cogs" />
                        <h2>General Settings</h2>
                        <p>Set application default general settings.</p>
                      </div>
                      <div className={(st.currentStep === 0 && st.defaultCurrentStep === 1) ? "step active" : "step"} onClick={() => this.changeStep(0, 1)}>
                        <i className="las la-address-book" />
                        <h2>Chart Of Account</h2>
                        <p>Set default COA setting for all users.</p>
                      </div>
                      <div className={(st.currentStep === 0 && st.defaultCurrentStep === 2) ? "step active" : "step"} onClick={() => this.changeStep(0, 2)}>
                        <i className="las la-folder-open" />
                        <h2>Forms</h2>
                        <p>Set default setting for PO, SO, PY etc.</p>
                      </div>
                      <div className={(st.currentStep === 0 && st.defaultCurrentStep === 3) ? "step active" : "step"} onClick={() => this.changeStep(0, 3)}>
                        <i className="las la-book" />
                        <h2>GJ Narrations</h2>
                        <p>Set all narrations for PO, SO, PY etc.</p>
                      </div>
                      <div className={(st.currentStep === 0 && st.defaultCurrentStep === 4) ? "step active" : "step"} onClick={() => this.changeStep(0, 4)}>
                        <i className="las la-file-pdf" />
                        <h2>Reporting</h2>
                        <p>Set general reporting settings.</p>
                      </div>
                    </Panel>
                  </Collapse>

                </div>
              </Fade>
            </Col>
            <Col lg={8} md={8}>
              {st.currentStep === 0 && <AppDefaultSetting defaultCurrentStep={st.defaultCurrentStep} globalLoader={e => this.setState({ globalLoader: e })} data={e => this.setState({ transferData: e })} />}
              <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.handle_submit_coa}>
                {st.currentStep === 1 && fv && <SettingGeneral onChangeField={this.onChangeField} formValues={fv} />}
                {st.currentStep === 2 && fv && <SettingCOA onChangeField={this.onChangeField} formValues={fv} />}
                {st.currentStep === 3 && fv && <SettingForms onChangeField={this.onChangeField} formValues={fv} />}
                {st.currentStep === 4 && fv && <SettingLogs onChangeField={this.onChangeField} formValues={fv} />}
                {st.currentStep !== 0 &&
                  <div className="text-right">
                    <hr className="hr m-b-22" />
                    <Button htmlType="submit" type="primary" loading={st.loader}>Update Settings</Button>
                  </div>
                }
              </Form>
            </Col>
            <Col lg={8} md={8}>
              {(st.currentStep === 0 && st.defaultCurrentStep === 3) && <NarrationForm loader={st.globalLoader} data={st.transferData} />}
            </Col>
          </Row>
        </div>
      </div>
    );//return
  }//End render
  componentDidMount() {
    let dt = this.props.stv.st;
    // console.log(dt);
    // this.formRef.current.setFieldsValue({selectedTransactionYear : ['2023','2024']})
    this.setState({
      formValues: {
        //@ Form Settings
        //# Section 1
        'transactionYears': dt.transactionYears,
        'selectedTransactionYear': dt.general.selectedTransactionYear,
        'currentTransactionYear': dt.general.currentTransactionYear,
        'googleDocViewerForPDF': dt.general.googleDocViewerForPDF,
        //# Section 2
        'showItemFieldOnContPre': dt.addCOA.showItemFieldOnContPre,
        'contractPrefix': dt.addCOA.contractPrefix.join(','),
        'showItemFieldOnChange': dt.addCOA.showItemFieldOnChange.toString(),
        'treeviewCategoryAsParentGroup': dt.addCOA.treeviewCategoryAsParentGroup,
        'treeviewCategoryAsSuffix': dt.addCOA.treeviewCategoryAsSuffix,
        //# Section 3 - PO
        'po_resetDateOnSubmit': dt.formSetting.po.resetDateOnSubmit,
        'po_separateDelivery': dt.formSetting.po.separateDelivery,
        // 'po_step': dt.formSetting.po.step,
        // 'po_allowClickOnSteps': dt.formSetting.po.allowClickOnSteps,
        // 'po_setpAsSections': dt.formSetting.po.setpAsSections,
        //# Section 3 - PO Step Title and Desc
        'po_step_title1': dt.formSetting.po.stepOrSectionTitle.title1,
        'po_step_desc1': dt.formSetting.po.stepOrSectionTitle.desc1,
        'po_step_title2': dt.formSetting.po.stepOrSectionTitle.title2,
        'po_step_desc2': dt.formSetting.po.stepOrSectionTitle.desc2,
        'po_step_title3': dt.formSetting.po.stepOrSectionTitle.title3,
        'po_step_desc3': dt.formSetting.po.stepOrSectionTitle.desc3,
        'po_step_title4': dt.formSetting.po.stepOrSectionTitle.title4,
        'po_step_desc4': dt.formSetting.po.stepOrSectionTitle.desc4,
        //# Section 3 - SO
        'so_resetDateOnSubmit': dt.formSetting.so.resetDateOnSubmit,
        'so_separateDelivery': dt.formSetting.so.separateDelivery,
        // 'so_step': dt.formSetting.so.step,
        // 'so_allowClickOnSteps': dt.formSetting.so.allowClickOnSteps,
        // 'so_setpAsSections': dt.formSetting.so.setpAsSections,
        //# Section 3 - Step Titla and Desc
        'so_step_title1': dt.formSetting.so.stepOrSectionTitle.title1,
        'so_step_desc1': dt.formSetting.so.stepOrSectionTitle.desc1,
        'so_step_title2': dt.formSetting.so.stepOrSectionTitle.title2,
        'so_step_desc2': dt.formSetting.so.stepOrSectionTitle.desc2,
        'so_step_title3': dt.formSetting.so.stepOrSectionTitle.title3,
        'so_step_desc3': dt.formSetting.so.stepOrSectionTitle.desc3,
        'so_step_title4': dt.formSetting.so.stepOrSectionTitle.title4,
        'so_step_desc4': dt.formSetting.so.stepOrSectionTitle.desc4,
        //# Section 3 - PY
        'py_resetDateOnSubmit': dt.formSetting.py.resetDateOnSubmit,
        //# Section 3 - RE
        're_resetDateOnSubmit': dt.formSetting.re.resetDateOnSubmit,
        //# Section 3 - EX
        'ex_resetDateOnSubmit': dt.formSetting.ex.resetDateOnSubmit,
        //# Section 3 - CH
        'ch_resetDateOnSubmit': dt.formSetting.ch.resetDateOnSubmit,
        //# Section 3 - GJ
        'gj_resetDateOnSubmit': dt.formSetting.gj.resetDateOnSubmit,

        //@ Log Settings
        //# Section 4 - PO Log Setting
        'po_table_filter_allow': dt.logSetting.po.tableIndividualColFilter.allow,
        'po_table_filter_type': dt.logSetting.po.tableIndividualColFilter.filterByTypeOrSelect,
        'po_table_filter_type_runtime': dt.logSetting.po.tableIndividualColFilter.filterByTypeRunTime,
        'por_table_filter_allow': dt.logSetting.por.tableIndividualColFilter.allow,
        'por_table_filter_type': dt.logSetting.por.tableIndividualColFilter.filterByTypeOrSelect,
        'por_table_filter_type_runtime': dt.logSetting.por.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - SO Log Setting
        'so_table_filter_allow': dt.logSetting.so.tableIndividualColFilter.allow,
        'so_table_filter_type': dt.logSetting.so.tableIndividualColFilter.filterByTypeOrSelect,
        'so_table_filter_type_runtime': dt.logSetting.so.tableIndividualColFilter.filterByTypeRunTime,
        'sor_table_filter_allow': dt.logSetting.sor.tableIndividualColFilter.allow,
        'sor_table_filter_type': dt.logSetting.sor.tableIndividualColFilter.filterByTypeOrSelect,
        'sor_table_filter_type_runtime': dt.logSetting.sor.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - PY Log Setting
        'py_table_filter_allow': dt.logSetting.py.tableIndividualColFilter.allow,
        'py_table_filter_type': dt.logSetting.py.tableIndividualColFilter.filterByTypeOrSelect,
        'py_table_filter_type_runtime': dt.logSetting.py.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - RE Log Setting
        're_table_filter_allow': dt.logSetting.re.tableIndividualColFilter.allow,
        're_table_filter_type': dt.logSetting.re.tableIndividualColFilter.filterByTypeOrSelect,
        're_table_filter_type_runtime': dt.logSetting.re.tableIndividualColFilter.filterByTypeRunTime,
        'rep_table_filter_allow': dt.logSetting.rep.tableIndividualColFilter.allow,
        'rep_table_filter_type': dt.logSetting.rep.tableIndividualColFilter.filterByTypeOrSelect,
        'rep_table_filter_type_runtime': dt.logSetting.rep.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - EX Log Setting
        'ex_table_filter_allow': dt.logSetting.ex.tableIndividualColFilter.allow,
        'ex_table_filter_type': dt.logSetting.ex.tableIndividualColFilter.filterByTypeOrSelect,
        'ex_table_filter_type_runtime': dt.logSetting.ex.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - CH Log Setting
        'ch_table_filter_allow': dt.logSetting.ch.tableIndividualColFilter.allow,
        'ch_table_filter_type': dt.logSetting.ch.tableIndividualColFilter.filterByTypeOrSelect,
        'ch_table_filter_type_runtime': dt.logSetting.ch.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - GJ Log Setting
        'gj_table_filter_allow': dt.logSetting.gj.tableIndividualColFilter.allow,
        'gj_table_filter_type': dt.logSetting.gj.tableIndividualColFilter.filterByTypeOrSelect,
        'gj_table_filter_type_runtime': dt.logSetting.gj.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - User Management Log Setting
        'um_table_filter_allow': dt.logSetting.userManagement.tableIndividualColFilter.allow,
        'um_table_filter_type': dt.logSetting.userManagement.tableIndividualColFilter.filterByTypeOrSelect,
        'um_table_filter_type_runtime': dt.logSetting.userManagement.tableIndividualColFilter.filterByTypeRunTime,
        //# Section 4 - Backup Log Setting
        'bkp_table_filter_allow': dt.logSetting.backup.tableIndividualColFilter.allow,
        'bkp_table_filter_type': dt.logSetting.backup.tableIndividualColFilter.filterByTypeOrSelect,
        'bkp_table_filter_type_runtime': dt.logSetting.backup.tableIndividualColFilter.filterByTypeRunTime,
      }
    })
  }//End componentDidMount
}//End class

export default connect(StoreGet, StorePost)(Settings);