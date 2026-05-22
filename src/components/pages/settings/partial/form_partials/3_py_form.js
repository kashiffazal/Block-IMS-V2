import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';


class SettingFormPartialPY extends Component {
  render() {
    // const fp = this.props.formProps
    const onChangeField = this.props.onChangeField;
    const fv = this.props.formValues;
    return (
      <React.Fragment>
        <AntInput type="switch" label="Reset Date On Submit" name="py_resetDateOnSubmit" containerClassName="labelHorizantal" noRequired={true} value={fv.py_resetDateOnSubmit} onChange={(e) => onChangeField('py_resetDateOnSubmit', e)} />
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default SettingFormPartialPY;