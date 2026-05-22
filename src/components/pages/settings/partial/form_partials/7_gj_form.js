import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';


class SettingFormPartialGJ extends Component {
  render() {
    // const fp = this.props.formProps
    const onChangeField = this.props.onChangeField;
    const fv = this.props.formValues;
    return (
      <React.Fragment>
        <AntInput type="switch" label="Reset Date On Submit" name="gj_resetDateOnSubmit" containerClassName="labelHorizantal" noRequired={true} value={fv.gj_resetDateOnSubmit} onChange={(e) => onChangeField('gj_resetDateOnSubmit', e)} />
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default SettingFormPartialGJ;