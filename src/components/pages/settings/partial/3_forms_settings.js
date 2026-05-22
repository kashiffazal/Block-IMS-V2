import React, { Component } from 'react';
import { Collapse } from 'antd';
import SettingFormPartialPO from './form_partials/1_po_form';
import SettingFormPartialSO from './form_partials/2_so_form';
import SettingFormPartialPY from './form_partials/3_py_form';
import SettingFormPartialRE from './form_partials/4_re_form';
import SettingFormPartialEX from './form_partials/5_ex_form';
import SettingFormPartialCH from './form_partials/6_ch_form';
import SettingFormPartialGJ from './form_partials/7_gj_form';

const { Panel } = Collapse;

class SettingForms extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>
            <Collapse accordion defaultActiveKey={['1']}>
               <Panel header="Purchase Order Form" key="1">
                  <SettingFormPartialPO onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Sale Order Form" key="2">
                  <SettingFormPartialSO onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Payment Voucher" key="3">
                  <SettingFormPartialPY onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Receipt Voucher" key="4">
                  <SettingFormPartialRE onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Expense Voucher" key="5">
                  <SettingFormPartialEX onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Cheque Book" key="6">
                  <SettingFormPartialCH onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="General Journal" key="7">
                  <SettingFormPartialGJ onChangeField={onChangeField} formValues={fv} />
               </Panel>
            </Collapse>
            <br />
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingForms;