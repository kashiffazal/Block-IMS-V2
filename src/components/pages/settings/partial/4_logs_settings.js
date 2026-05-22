import React, { Component } from 'react';
import { Collapse } from 'antd';
import SettingLogPartialPO from './log_partials/1_po_log';
import SettingLogPartialSO from './log_partials/2_so_log';
import SettingLogPartialPY from './log_partials/3_py_log';
import SettingLogPartialRE from './log_partials/4_re_log';
import SettingLogPartialEX from './log_partials/5_ex_log';
import SettingLogPartialCH from './log_partials/6_ch_log';
import SettingLogPartialGJ from './log_partials/7_gj_log';
import SettingLogPartialUM from './log_partials/8_um_log';
import SettingLogPartialBKP from './log_partials/9_bkp_log';

const { Panel } = Collapse;

class SettingLogs extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>
            <Collapse accordion defaultActiveKey={['1']}>
               <Panel header="Purchase Order Log" key="1">
                  <SettingLogPartialPO onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Sale Order Log" key="2">
                  <SettingLogPartialSO onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Payment Voucher" key="3">
                  <SettingLogPartialPY onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Receipt Voucher" key="4">
                  <SettingLogPartialRE onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Expense Voucher" key="5">
                  <SettingLogPartialEX onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Cheque Book" key="6">
                  <SettingLogPartialCH onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="General Journal" key="7">
                  <SettingLogPartialGJ onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="User Management" key="8">
                  <SettingLogPartialUM onChangeField={onChangeField} formValues={fv} />
               </Panel>
               <Panel header="Backup Module" key="9">
                  <SettingLogPartialBKP onChangeField={onChangeField} formValues={fv} />
               </Panel>
            </Collapse>
            <br />
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingLogs;