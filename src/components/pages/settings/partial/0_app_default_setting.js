import React, { Component } from 'react';
import { Form, Button } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import GJNarrations from './gj_nar_partials/1_0_gj_narrations';
import { HTTP, GetUserData, SetUserData, setFormStateValues, SetTimePicker } from '../../../services';
import { connect } from 'react-redux';
import StoreGet from '../../../../store/get';
import StorePost from '../../../../store/post';

class AppDefaultSetting extends Component {
  constructor(props) {
    super(props);
    this.state = {
      loader: false,
      formValues: {},
      timeFormat: 'h:mm a',
    }//End state
  }//End constructor
  formRef = React.createRef();

  onChangeField = (fieldName, fieldValue) => {
    this.setState({ formValues: setFormStateValues(this.state.formValues, fieldName, fieldValue) }, () => {
      //console.log(this.state.formValues);
    });
  }//End function


  submit = (values) => {
    //If you type 0 in 'floatDecimalPoint' field it's comes with empty value, that's way 0 is assign in empty value
    if (!values.floatDecimalPoint) { values.floatDecimalPoint = "0"; }
    values.defaultCurrentStep = this.props.defaultCurrentStep === 0 ? '0' : this.props.defaultCurrentStep;
    this.setState({ loader: true });
    HTTP('post', '/settingJSON/post/setDefaultSetting/', values).then(res => {
      this.setState({ loader: false });
      let userSetting = GetUserData();
      userSetting.st.dst = { ...userSetting.st.dst, ...res.data };
      SetUserData(userSetting);
      this.props.post_stv('st', userSetting.st);
    });
  }//End function

  setFormOnLoad = () => {
    let appSetting = GetUserData().st.dst;
    let formObj = {};
    // console.log(appSetting.general.backup.backupTime);
    // console.log(SetTimePicker(appSetting.general.backup.backupTime, this.state.timeFormat),'ss');
    if (this.props.defaultCurrentStep === 0) {
      formObj = {
        floatDecimalPoint: appSetting.general.floatDigit.floatDecimalPoint,
        floatDecimalFixed: appSetting.general.floatDigit.floatDecimalFixed,

        scheduleBackup: appSetting.general.backup.scheduleBackup,
        backupFor: appSetting.general.backup.backupFor,
        backupTime: SetTimePicker(appSetting.general.backup.backupTime, this.state.timeFormat),
        firstBackupTime: SetTimePicker(appSetting.general.backup.firstBackupTime, this.state.timeFormat),
        secondBackupTime: SetTimePicker(appSetting.general.backup.secondBackupTime, this.state.timeFormat),
        weekDay: appSetting.general.backup.weekDay,
        weekDayTime: SetTimePicker(appSetting.general.backup.weekDayTime, this.state.timeFormat),
        firstBackupDay: appSetting.general.backup.firstBackupDay,
        secondBackupDay: appSetting.general.backup.secondBackupDay,
        backupDay: appSetting.general.backup.backupDay,

        branchPrefixInTrCodeIM: appSetting.general.branchPrefixInTrCodeIM,
        branchPrefixInTrCodePO: appSetting.general.branchPrefixInTrCodePO,
        branchPrefixInTrCodeSO: appSetting.general.branchPrefixInTrCodeSO,
        branchPrefixInTrCodeGJ: appSetting.general.branchPrefixInTrCodeGJ,
        branchPrefixInTrCodePY: appSetting.general.branchPrefixInTrCodePY,
        branchPrefixInTrCodeRE: appSetting.general.branchPrefixInTrCodeRE,
        branchPrefixInTrCodeEX: appSetting.general.branchPrefixInTrCodeEX,
        branchPrefixInTrCodeCH: appSetting.general.branchPrefixInTrCodeCH
      }//End object
      this.onChangeField('scheduleBackup', appSetting.general.backup.scheduleBackup);
      this.onChangeField('backupFor', appSetting.general.backup.backupFor);
    }//End if condition
    if (this.props.defaultCurrentStep === 1) {
      formObj = {
        showDefaultAc: appSetting.coa.showDefaultAc,
        showSubGroupFieldInListCreation: appSetting.coa.showSubGroupFieldInListCreation,
      }//End option
    }//End if condition
    if (this.props.defaultCurrentStep === 2) {
      formObj = {
        allowPartialBrokeryPO: appSetting.form.po.allowPartialBrokery,
        allowSukriPO: appSetting.form.po.allowSukri,
        sukriTypePO: appSetting.form.po.sukriType,
        sukriPercentagePO: appSetting.form.po.sukriPercentage,
        sukriFixedPO: appSetting.form.po.sukriFixed,
        allowPartialBrokerySO: appSetting.form.so.allowPartialBrokery,
        allowSukriSO: appSetting.form.so.allowSukri,
        sukriTypeSO: appSetting.form.so.sukriType,
        sukriPercentageSO: appSetting.form.so.sukriPercentage,
        sukriFixedSO: appSetting.form.so.sukriFixed,
        singleRemarksRequiredPY: appSetting.form.py.singleRemarksRequired,
        allowPaymentByRef: appSetting.form.py.allowPaymentByRef,
        allowPOAmount: appSetting.form.py.allowPOAmount,
        allowReceiptByRef: appSetting.form.re.allowReceiptByRef,
        allowSOAmount: appSetting.form.re.allowSOAmount,

        allowMultiRemarksWithExpSelect: appSetting.form.ex.allowMultiRemarksWithExpSelect,
        singleRemarksRequiredEX: appSetting.form.ex.remarksRequired,
        allowExpenseByPOIMLOTRef: appSetting.form.ex.allowExpenseByPOIMLOTRef,
        formTransactionType: appSetting.form.ex.formTransactionType,

        allowCheckNumber: appSetting.form.ch.allowCheckNumber,
        allowCheckBank: appSetting.form.ch.allowCheckBank,
        allowMultiChequeOnSO: appSetting.form.ch.allowMultiChequeOnSO
      }//End option
      this.onChangeField('allowSukriPO', appSetting.form.po.allowSukri);
      this.onChangeField('sukriTypePO', appSetting.form.po.sukriType);
      this.onChangeField('allowSukriSO', appSetting.form.so.allowSukri);
      this.onChangeField('sukriTypeSO', appSetting.form.so.sukriType);
      this.onChangeField('allowPaymentByRef', appSetting.form.py.allowPaymentByRef);
      this.onChangeField('allowPOAmount', appSetting.form.py.allowPOAmount);
      this.onChangeField('allowReceiptByRef', appSetting.form.re.allowReceiptByRef);
      this.onChangeField('allowSOAmount', appSetting.form.re.allowSOAmount);
    }//End if condition
    if (this.props.defaultCurrentStep === 4) {
      formObj = {
        debitCreditOrInOut: appSetting.reporting.debitCreditOrInOut,
        showAccountType: appSetting.reporting.trailBalance.showAccountType,
        showDebitCreditLabelCol: appSetting.reporting.trailBalance.showDebitCreditLabelCol,
      }
      //@Trailer Balance
      let tb = ['negativeWithMinus', 'negativeToBracket', 'negativeToPositive'];
      tb.forEach(el => { if (appSetting.reporting.negativeValues[el]) { formObj['negativeValues'] = el; } });
      //@Trailer Balance Column
      let ac = ['debitCreditCol', 'debitCreditAndBalanceCol', 'balanceCol'];
      ac.forEach(el => { if (appSetting.reporting.trailBalance.amountCol[el]) { formObj['amountCol'] = el; } });
      //@Company Logo
      formObj['forInvoice'] = appSetting.reporting.companyLogoWidth.forInvoice;
      formObj['forReports'] = appSetting.reporting.companyLogoWidth.forReports;
    }//End if condition
    this.formRef.current.setFieldsValue(formObj);
    setTimeout(() => {
      if (this.props.defaultCurrentStep === 2) {
        formObj = {};
        if (appSetting.form.py.allowPaymentByRef) { formObj['allowPaymentByRefOnTerm'] = appSetting.form.py.allowPaymentByRefOnTerm; }
        if (appSetting.form.py.allowPOAmount) { formObj['allowPOAmountOnReceivingOrSoda'] = appSetting.form.py.allowPOAmountOnReceivingOrSoda; }
        if (appSetting.form.re.allowReceiptByRef) { formObj['allowReceiptByRefOnTerm'] = appSetting.form.re.allowReceiptByRefOnTerm; }
        if (appSetting.form.re.allowSOAmount) { formObj['allowSOAmountOnDeliveryOrSoda'] = appSetting.form.re.allowSOAmountOnDeliveryOrSoda; }
        this.formRef.current.setFieldsValue(formObj);
        // console.log(formObj);
      }//End if condition  
    }, 100);
  }//End function

  render() {
    const step = this.props.defaultCurrentStep;
    const st = this.state;
    const fv = this.state.formValues;
    const ocf = this.onChangeField;
    const backupDayDropdown = [{ 'label': '1st' }, { 'label': '2nd' }, { 'label': '3rd' }, { 'label': '4th' }, { 'label': '5th' }, { 'label': '6th' }, { 'label': '7th' }, { 'label': '8th' }, { 'label': '9th' }, { 'label': '10th' }, { 'label': '11th' }, { 'label': '12th' }, { 'label': '13th' }, { 'label': '14th' }, { 'label': '15th' }, { 'label': '16th' }, { 'label': '17th' }, { 'label': '18th' }, { 'label': '19th' }, { 'label': '20th' }, { 'label': '21st' }, { 'label': '22nd' }, { 'label': '23rd' }, { 'label': '24th' }, { 'label': '25th' }, { 'label': '26th' }, { 'label': '27th' }, { 'label': '28th' }, { 'label': '29th' }, { 'label': '30th' }];

    const backupWeekDay = [{ label: 'Monday' }, { label: 'Tuesday' }, { label: 'Wednesday' }, { label: 'Thursday' }, { label: 'Friday' }, { label: 'Saturday' }, { label: 'Sunday' }];
    return (
      <React.Fragment>
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submit}>
          {step === 0 &&
            <React.Fragment>
              <h3 className="m-b-10-imp"><i className="lab la-creative-commons-zero" /> Float Digit (Decimal Point)</h3>
              <AntInput type="number" step={0} className="hide-arrow" label="Decimal Point" name="floatDecimalPoint" />
              <AntInput type="switch" label="Fixed Decimal Point" containerClassName="labelHorizantal" name="floatDecimalFixed" noRequired={true} />

              {/*//@ Backup Settings*/}
              <h3 className="m-b-10-imp"><i className="lab la-creative-commons-zero" /> Backup</h3>
              <AntInput type="switch" label="Schedule Backup" containerClassName="labelHorizantal" name="scheduleBackup" noRequired={true} onChange={(e) => ocf('scheduleBackup', e)} />
              {fv.scheduleBackup &&
                <>
                  <AntInput type="select" label="Backup for" containerClassName="labelHorizantal" name="backupFor" options={[
                    { 'label': 'Once Per Day', 'value': 'oncePerDay' },
                    { 'label': 'Twice Per Day', 'value': 'twicePerDay' },
                    { 'label': 'Once Per Week', 'value': 'oncePerWeek' },
                    { 'label': 'Twice Per Week', 'value': 'twicePerWeek' },
                    { 'label': 'Once Per Month', 'value': 'oncePerMonth' },
                  ]} onChange={(e) => ocf('backupFor', e)} />

                  {fv.backupFor === 'oncePerDay' && <AntInput type="timepicker" timeFormat={st.timeFormat} label="Backup Time" containerClassName="labelHorizantal" name="backupTime" />}

                  {fv.backupFor === 'twicePerDay' &&
                    <>
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="First Backup Time" containerClassName="labelHorizantal" name="firstBackupTime" />
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="Second Backup Time" containerClassName="labelHorizantal" name="secondBackupTime" />
                    </>
                  }

                  {fv.backupFor === 'oncePerWeek' &&
                    <>
                      <AntInput type="select" label="Backup Day" containerClassName="labelHorizantal" name="weekDay" options={[{ label: 'Monday' }, { label: 'Tuesday' }, { label: 'Wednesday' }, { label: 'Thursday' }, { label: 'Friday' }, { label: 'Saturday' }, { label: 'Sunday' }]} />
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="Backup Time" containerClassName="labelHorizantal" name="weekDayTime" />
                    </>
                  }

                  {fv.backupFor === 'twicePerWeek' &&
                    <>
                      <AntInput type="select" label="First Backup Day" containerClassName="labelHorizantal" name="firstBackupDay" options={backupWeekDay} />
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="First Backup Time" containerClassName="labelHorizantal" name="firstBackupTime" />
                      <AntInput type="select" label="Second Backup Day" containerClassName="labelHorizantal" name="secondBackupDay" options={backupWeekDay} />
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="Second Backup Time" containerClassName="labelHorizantal" name="secondBackupTime" />
                    </>
                  }

                  {fv.backupFor === 'oncePerMonth' &&
                    <>
                      <AntInput type="select" label="Backup Day" containerClassName="labelHorizantal" name="backupDay" options={backupDayDropdown} />
                      <AntInput type="timepicker" timeFormat={st.timeFormat} label="Backup Time" containerClassName="labelHorizantal" name="backupTime" />
                    </>
                  }

                </>
              }



              {/*//@ Branch Prefix in Tr Code*/}
              <h3 className="m-b-10-imp"><i className="lab la-creative-commons-zero" /> Branch Prefix in Tr Code</h3>
              <AntInput type="switch" label="Import" containerClassName="labelHorizantal" name="branchPrefixInTrCodeIM" noRequired={true} />
              <AntInput type="switch" label="Purchase Order" containerClassName="labelHorizantal" name="branchPrefixInTrCodePO" noRequired={true} />
              <AntInput type="switch" label="Sale Order" containerClassName="labelHorizantal" name="branchPrefixInTrCodeSO" noRequired={true} />
              <AntInput type="switch" label="General Journal" containerClassName="labelHorizantal" name="branchPrefixInTrCodeGJ" noRequired={true} />
              <AntInput type="switch" label="Receipt Voucher" containerClassName="labelHorizantal" name="branchPrefixInTrCodeRE" noRequired={true} />
              <AntInput type="switch" label="Payment Voucher" containerClassName="labelHorizantal" name="branchPrefixInTrCodePY" noRequired={true} />
              <AntInput type="switch" label="Expense Voucher" containerClassName="labelHorizantal" name="branchPrefixInTrCodeEX" noRequired={true} />
              <AntInput type="switch" label="Cheque Book" containerClassName="labelHorizantal" name="branchPrefixInTrCodeCH" noRequired={true} />



              {fv.sukri &&
                <AntInput type="select" label="Sukri Type" containerClassName="labelHorizantal" name="sukriType" options={[
                  { 'label': 'Percentage', 'value': '1' },
                  { 'label': 'Fixed Amount', 'value': '2' },
                ]} value={'1'} onChange={(e) => ocf('sukriType', e)} />
              }


              {(fv.sukriType === '1') && <AntInput type="inputNumber" step={0} max={99} numPostFix={'%'} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Ratio (SO)" name="sukriPercentageSO" />}
              {(fv.sukriType === '2') && <AntInput type="number" step={0} comma={true} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Fixed (SO)" name="sukriPercentageSO" />}
            </React.Fragment>
          }
          {step === 1 &&
            <React.Fragment>
              <AntInput type="switch" label="Show Default Accounts" containerClassName="labelHorizantal" name="showDefaultAc" noRequired={true} />
              <AntInput type="switch" label="Show Sub-Group Field in List Creation" containerClassName="labelHorizantal" name="showSubGroupFieldInListCreation" noRequired={true} />
            </React.Fragment>
          }
          {step === 2 &&
            <React.Fragment>
              <h3><i className="las la-file-medical" /> Purchase Order</h3>
              <AntInput type="switch" label="Allow Partial Brokery" containerClassName="labelHorizantal" name="allowPartialBrokeryPO" onChange={(e) => ocf('allowPartialBrokeryPO', e)} noRequired={true} />
              <AntInput type="switch" label="Allow Sukri Switch On PO Form" containerClassName="labelHorizantal" name="allowSukriPO" onChange={(e) => ocf('allowSukriPO', e)} noRequired={true} />
              {fv.allowSukriPO &&
                <AntInput type="select" label="Sukri Type" containerClassName="labelHorizantal" name="sukriTypePO" options={[
                  { 'label': 'Percentage', 'value': '1' },
                  { 'label': 'Fixed Amount', 'value': '2' },
                ]} onChange={(e) => ocf('sukriTypePO', e)} />
              }
              {(fv.allowSukriPO && fv.sukriTypePO === '1') && <AntInput type="inputNumber" step={0} max={99} numPostFix={'%'} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Ratio (PO)" name="sukriPercentagePO" />}
              {(fv.allowSukriPO && fv.sukriTypePO === '2') && <AntInput type="number" step={0} comma={true} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Fixed (PO)" name="sukriFixedPO" />}

              <h3><i className="las la-file-export" /> Sale Order</h3>
              <AntInput type="switch" label="Allow Partial Brokery" containerClassName="labelHorizantal" name="allowPartialBrokerySO" onChange={(e) => ocf('allowPartialBrokerySO', e)} noRequired={true} />
              <AntInput type="switch" label="Allow Sukri Switch On SO Form" containerClassName="labelHorizantal" name="allowSukriSO" onChange={(e) => ocf('allowSukriSO', e)} noRequired={true} />
              {fv.allowSukriSO &&
                <AntInput type="select" label="Sukri Type" containerClassName="labelHorizantal" name="sukriTypeSO" options={[
                  { 'label': 'Percentage', 'value': '1' },
                  { 'label': 'Fixed Amount', 'value': '2' },
                ]} onChange={(e) => ocf('sukriTypeSO', e)} />
              }
              {(fv.allowSukriSO && fv.sukriTypeSO === '1') && <AntInput type="inputNumber" step={0} max={99} numPostFix={'%'} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Ratio (SO)" name="sukriPercentageSO" />}
              {(fv.allowSukriSO && fv.sukriTypeSO === '2') && <AntInput type="number" step={0} comma={true} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label="Sukri Fixed (SO)" name="sukriFixedSO" />}

              <h3><i className="las la-caret-square-right" /> Payment Voucher</h3>
              <AntInput type="switch" label="Make Remarks as Required Field" containerClassName="labelHorizantal" name="singleRemarksRequiredPY" noRequired={true} />
              <AntInput type="switch" label="Allow Payments by Reference as PO/IM" containerClassName="labelHorizantal" name="allowPaymentByRef" onChange={(e) => ocf('allowPaymentByRef', e)} noRequired={true} />
              {fv.allowPaymentByRef &&
                <AntInput type="switch" label="Allow Payments by Reference on Term" containerClassName="labelHorizantal" name="allowPaymentByRefOnTerm" noRequired={true} />
              }
              <AntInput type="switch" label="Show Balance Amount with PO List" containerClassName="labelHorizantal" name="allowPOAmount" onChange={(e) => ocf('allowPOAmount', e)} noRequired={true} />
              {fv.allowPOAmount &&
                <AntInput type="select" label="PO Balance Upon" containerClassName="labelHorizantal" name="allowPOAmountOnReceivingOrSoda" options={[
                  { 'label': 'Soda', 'value': '1' },
                  { 'label': 'Receiving', 'value': '2' },
                ]} value={'1'} />
              }

              <h3><i className="las la-caret-square-left" /> Receipt Voucher</h3>
              <AntInput type="switch" label="Allow Receipts by Reference as SO/IM" containerClassName="labelHorizantal" name="allowReceiptByRef" onChange={(e) => ocf('allowReceiptByRef', e)} noRequired={true} />
              {fv.allowReceiptByRef &&
                <AntInput type="switch" label="Allow Receipts by Reference on Term" containerClassName="labelHorizantal" name="allowReceiptByRefOnTerm" noRequired={true} />
              }
              <AntInput type="switch" label="Show Balance Amount with SO List" containerClassName="labelHorizantal" name="allowSOAmount" onChange={(e) => ocf('allowSOAmount', e)} noRequired={true} />
              {fv.allowSOAmount &&
                <AntInput type="select" label="SO Balance Upon" containerClassName="labelHorizantal" name="allowSOAmountOnDeliveryOrSoda" options={[
                  { 'label': 'Soda', 'value': '1' },
                  { 'label': 'Delivery', 'value': '2' },
                ]} value={'1'} />
              }

              <h3><i className="las la-caret-square-right" /> Expense Voucher</h3>
              <AntInput type="switch" label="Allow Multi Remarks With Select" containerClassName="labelHorizantal" name="allowMultiRemarksWithExpSelect" noRequired={true} />
              <AntInput type="switch" label="Make Remarks as Required Field" containerClassName="labelHorizantal" name="singleRemarksRequiredEX" noRequired={true} />
              <AntInput type="switch" label="Allow Expenses by PO/IM/LOT" containerClassName="labelHorizantal" name="allowExpenseByPOIMLOTRef" noRequired={true} />
              <AntInput type="radio" label="Form Transaction Type" containerClassName="labelHorizantal"
                radioOptions={[{ label: 'Single', value: 'single' }, { label: 'Multi', value: 'multi' }, { label: 'Group', value: 'group' },]}
                optionType="button" buttonStyle="solid" name="formTransactionType"
              />

              {/* <AntInput type="switch" label="Allow multi accounts on single Transaction" containerClassName="labelHorizantal" name="allowMultipleAccount" noRequired={true} /> */}
              {/* <AntInput type="switch" label="Allow Expenses by Group" containerClassName="labelHorizantal" name="allowExpenseByGroup" noRequired={true} /> */}

              <h3><i className="las la-book" /> Cheque Book</h3>
              <AntInput type="switch" label="Show Cheque Number Field" containerClassName="labelHorizantal" name="allowCheckNumber" noRequired={true} />
              <AntInput type="switch" label="Show Bank Name Field" containerClassName="labelHorizantal" name="allowCheckBank" noRequired={true} />
              <AntInput type="switch" label="Allow Multiple Cheque Receive on SO" containerClassName="labelHorizantal" name="allowMultiChequeOnSO" noRequired={true} />

            </React.Fragment>
          }
          {step === 3 &&
            <GJNarrations onChangeField={this.props.onChangeField} globalLoader={e => this.props.globalLoader(e)} data={e => this.props.data(e)} />
          }
          {step === 4 &&
            <React.Fragment>
              <h3><i className="las la-file-medical" /> General</h3>
              <AntInput type="select" label="Debit/Credit or In/Out Concept?" containerClassName="labelHorizantal" name="debitCreditOrInOut" options={[
                { 'label': 'Debit/Credit', 'value': '1' },
                { 'label': 'In/Out', 'value': '2' },
              ]} value={'1'} />

              <div className="radio_container" style={{ 'borderTop': 'unset', 'marginTop': '-5px' }}>
                <label className="dis-block m-b--5">How to show Negative Values?</label>
                <AntInput type="radio" name="negativeValues" vertical={true} radioOptions={[
                  { 'label': 'Negative with minus (-)', 'value': 'negativeWithMinus' },
                  { 'label': 'Negative value into Bracket', 'value': 'negativeToBracket' },
                  { 'label': 'Negative to Positive', 'value': 'negativeToPositive' }
                ]} />
              </div>


              <h3><i className="las la-file-medical" /> Trail Balance</h3>
              <div className="radio_container">
                <AntInput type="switch" label='Show Column "Account Type"' containerClassName="labelHorizantal" name="showAccountType" noRequired={true} />
                <AntInput type="switch" label='Show Column "Debit/Credit" Label' containerClassName="labelHorizantal" name="showDebitCreditLabelCol" noRequired={true} />
                <label className="dis-block m-t-15 m-b--5">How to show Amount Columns?</label>
                <AntInput type="radio" name="amountCol" vertical={true} radioOptions={[
                  { 'label': 'Debit Credit Column', 'value': 'debitCreditCol' },
                  { 'label': 'Debit Credit Column & Balance Column', 'value': 'debitCreditAndBalanceCol' },
                  { 'label': 'Balance Column', 'value': 'balanceCol' }
                ]} />
              </div>

              <h3><i className="las la-file-medical" /> Company Logo</h3>
              <AntInput type="inputNumber" step={0} min={120} max={300} numPostFix={'px'} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label={<span>Width on Invoices <span className='fs-11'>(120px - 300px)</span></span>} name="forInvoice" />
              <AntInput type="inputNumber" step={0} min={120} max={300} numPostFix={'px'} containerClassName="labelHorizantal" className="hide-arrow number-text-right" label={<span>Width on Reports <span className='fs-11'>(120px - 300px)</span></span>} name="forReports" />


              {/* <AntInput type="switch" label="Convert Negative values to Bracket" containerClassName="labelHorizantal" name="negativeToBracket" noRequired={true} /> */}
            </React.Fragment>
          }
          {step !== 3 &&
            <div className="text-right">
              <hr className="hr m-b-22" />
              <Button htmlType="submit" type="primary" loading={st.loader}>Update Settings</Button>
            </div>
          }
        </Form>
      </React.Fragment>
    );//End return
  }//End render
  componentDidMount() { this.setFormOnLoad(); }
  componentDidUpdate(prevProps) {
    if (prevProps.defaultCurrentStep !== this.props.defaultCurrentStep) {
      this.setFormOnLoad();
    }//End if condition
  }//End componentDidUpdate


}//End class

export default connect(StoreGet, StorePost)(AppDefaultSetting);