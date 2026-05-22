import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';


class SettingLogPartialCH extends Component {
  render() {
    // const fp = this.props.formProps
    const onChangeField = this.props.onChangeField;
    const fv = this.props.formValues;
    return (
      <React.Fragment>
        <AntInput type="switch" label="CH Table Individual Col Filter" name="ch_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.ch_table_filter_allow} onChange={(e) => onChangeField('ch_table_filter_allow', e)} />
        {fv.ch_table_filter_allow &&
          <AntInput type="select" label="CH Table Filter Type" containerClassName="labelHorizantal" name="ch_table_filter_type" options={[
            { 'label': 'Filter By Type', 'value': 'type' },
            { 'label': 'Filter by Select', 'value': 'select' },
          ]} value={fv.ch_table_filter_type} onChange={(e) => onChangeField('ch_table_filter_type', e)} />
        }
        {fv.ch_table_filter_type === 'type' &&
          <AntInput type="switch" label="Filter by Type on Runtime" name="ch_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.ch_table_filter_type_runtime} onChange={(e) => onChangeField('ch_table_filter_type_runtime', e)} />
        }
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default SettingLogPartialCH;