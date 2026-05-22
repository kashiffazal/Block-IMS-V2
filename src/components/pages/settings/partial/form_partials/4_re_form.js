import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';


class SettingFormPartialRE extends Component {
  render() {
    // const fp = this.props.formProps
    const onChangeField = this.props.onChangeField;
    const fv = this.props.formValues;
    return (
      <React.Fragment>
        <AntInput type="switch" label="Reset Date On Submit" name="re_resetDateOnSubmit" containerClassName="labelHorizantal" noRequired={true} value={fv.re_resetDateOnSubmit} onChange={(e) => onChangeField('re_resetDateOnSubmit', e)} />
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default SettingFormPartialRE;