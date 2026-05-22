import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';


class SettingLogPartialRE extends Component {
  render() {
    // const fp = this.props.formProps
    const onChangeField = this.props.onChangeField;
    const fv = this.props.formValues;
    return (
      <React.Fragment>

        <AntInput type="switch" label="RE Table Individual Col Filter" name="re_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.re_table_filter_allow} onChange={(e) => onChangeField('re_table_filter_allow', e)} />
        {fv.re_table_filter_allow &&
          <AntInput type="select" label="RE Table Filter Type" containerClassName="labelHorizantal" name="re_table_filter_type" options={[
            { 'label': 'Filter By Type', 'value': 'type' },
            { 'label': 'Filter by Select', 'value': 'select' },
          ]} value={fv.re_table_filter_type} onChange={(e) => onChangeField('re_table_filter_type', e)} />
        }
        {fv.re_table_filter_type === 'type' &&
          <AntInput type="switch" label="Filter by Type on Runtime" name="re_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.re_table_filter_type_runtime} onChange={(e) => onChangeField('re_table_filter_type_runtime', e)} />
        }

        <AntInput type="switch" label="REP Table Individual Col Filter" name="rep_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.rep_table_filter_allow} onChange={(e) => onChangeField('rep_table_filter_allow', e)} />
        {fv.rep_table_filter_allow &&
          <AntInput type="select" label="REP Table Filter Type" containerClassName="labelHorizantal" name="rep_table_filter_type" options={[
            { 'label': 'Filter By Type', 'value': 'type' },
            { 'label': 'Filter by Select', 'value': 'select' },
          ]} value={fv.rep_table_filter_type} onChange={(e) => onChangeField('rep_table_filter_type', e)} />
        }
        {fv.rep_table_filter_type === 'type' &&
          <AntInput type="switch" label="Filter by Type on Runtime" name="rep_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.rep_table_filter_type_runtime} onChange={(e) => onChangeField('rep_table_filter_type_runtime', e)} />
        }

      </React.Fragment>
    );//End return
  }//End render
}//End class

export default SettingLogPartialRE;