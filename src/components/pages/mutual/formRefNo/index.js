import React, { Component } from 'react';
import { Row, Col } from 'antd';
import { AntInput } from '../../../externalComponents/antd-fields';
import { HTTP } from '../../../services';

import './style.less';

class FormRefNumber extends Component {
  constructor(props) {
    super(props);
    this.state = {
      edit_ref_no: false,
      holdFieldValue: '',
      // branchPrefix: window.userData.hasUserBranch,
      getTrCodeByBranchLoader: false
    }//End state
  }//End constructor

  edit_ref = (closeEdit = false) => {
    let fpgf = this.props.formProps.getFieldValue;
    let form_ref_no = fpgf(this.props.name);
    // console.log(form_ref_no);
    this.setState({ edit_ref_no: (closeEdit ? false : !this.state.edit_ref_no) }, () => {
      var fbp = false;
      if (this.state.edit_ref_no) {
        this.setState({ holdFieldValue: form_ref_no });
        form_ref_no = form_ref_no.split('-');

        if (form_ref_no.length === 4) { fbp = true; }

        this.props.formProps.setFieldsValue({
          'ref_on_edit': form_ref_no[fbp ? 2 : 1],
          'form_ref_edit_year': form_ref_no[fbp ? 3 : 2]
        });
      } else {
        let obj = {};
        obj[this.props.name] = this.state.holdFieldValue;

        let holdFieldValue = this.state.holdFieldValue.split('-');
        if (holdFieldValue.length === 4) { fbp = true; }

        this.props.formProps.setFieldsValue(obj);
        this.props.onChange && this.props.onChange(this.state.holdFieldValue);
        this.props.onYearChange && this.props.onYearChange(holdFieldValue[fbp ? 3 : 2]);
      }//End if condition
    });
  }//End function

  changeBranch = (e) => {
    this.setState({ getTrCodeByBranchLoader: true });
    HTTP('get', '/mutual/get/getTrCodeByBranch/?brId=' + e + '&prefix=' + this.props.data.prefix).then(res => {
      this.setState({ getTrCodeByBranchLoader: false });
      if (!res) return false;
      // console.log(res);
      let newTrCode = res.data[this.props.name];
      this.props.onChangeBranch(newTrCode, e);
      let formObj = {};
      formObj[this.props.name] = newTrCode;
      // console.log(formObj);
      this.props.formProps.setFieldsValue(formObj);
    });
  }//End function

  branchField = (label = false) => {
    return (
      <AntInput type="select" label={label ? "Branches" : ''} name="user_br_ref_id" filter={true}
        onChange={(e) => this.changeBranch(e)} noRequired={true}
        options={window.userData.userBranchList}
        setValueLabel={['value', (label ? 'label' : 'branchPrefix')]}
      // mode={true}
      />
    )//End return
  }//End function

  render() {
    const dt = this.props.data ? this.props.data : {};
    const loader = this.props.loader;
    const prefix = dt.prefix;
    const label = this.props.label;
    const placeholder = this.props.placeholder;
    const yearOptions = dt.years;
    const name = this.props.name;
    const editLabel = this.props.editLabel;
    const value = this.props.value;
    const onChange = this.props.onChange;
    const onYearChange = this.props.onYearChange;
    const disableEdit = this.props.disableEdit;
    // const fp = this.props.formProps;
    const st = this.state;
    // console.log(window.userData);

    const branchList = window.userData.userCompanyList;
    const branchFieldCondition = (
      window.userData.st.dst.general['branchPrefixInTrCode' + prefix] &&
      window.userData.hasUserBranch &&
      branchList.length !== 1
    );
    // console.log(window.userData)
    // const branchField = <AntInput type="select" label="Branches" name="user_br_ref_id" options={window.userData.userBranchList} filter={true}
    //   onChange={(e) => this.changeBranch(e)} noRequired={true}
    // />

    return (
      <div className="editRefContainer">
        <Row gutter={window.rowGutter}>
          <Col lg={st.edit_ref_no ? 24 : 12} md={st.edit_ref_no ? 24 : 12} sm={st.edit_ref_no ? 24 : 12} xs={24} >
            {!disableEdit && <button className="link m-r-10" type="button" onClick={() => this.edit_ref()} disabled={loader}><i className={`las la-${st.edit_ref_no ? 'check-square' : 'pen'}`} /> {editLabel ? editLabel : 'Edit Ref No'}</button>}
            {st.edit_ref_no ?
              <AntInput className="joint_field" label={label}
                addonBefore={
                  <>
                    {branchFieldCondition ?
                      <div className="flex-m">
                        <span>{prefix}</span>
                        <span className="branch-field-container">{this.branchField(false)}</span>
                      </div> :
                      prefix + (branchList.length === 1 ? '-' + branchList[0]['branchPrefix'] : '')
                    }
                  </>
                }
                addonAfter={
                  <AntInput name="form_ref_edit_year" filter={false} type="select" style={{ width: '75px' }} options={yearOptions} mode={true} onChange={e => { onYearChange && onYearChange(e) }} />
                }
                name="ref_on_edit" onChange={e => { onChange && onChange(e) }} />
              :
              <AntInput label={label} name={name} placeholder={placeholder} feedback={loader ? "validating" : false} disabled={!st.edit_ref_no} value={value} loading={st.getTrCodeByBranchLoader} />
            }
          </Col>
          {!st.edit_ref_no &&
            <Col lg={12} md={12} sm={12} xs={24}>
              {branchFieldCondition && this.branchField(true)}
            </Col>
          }
        </Row>
      </div>
    );//End return
  }//End render
  componentDidUpdate(prevProps) {
    if (prevProps.closeEditTrigger !== this.props.closeEditTrigger) {
      !this.props.closeEditTrigger && this.edit_ref('close');
    }//End if condition
    //@ Set branch filed if it's just one
    if (prevProps.data !== this.props.data) {
      let ubrl = this.props.data.branchList;
      if (ubrl && ubrl.length === 1) {
        //? If there is no value set then set first one
        if (!this.props.formProps.getFieldValue('user_br_ref_id')) {
          this.props.formProps.setFieldsValue({ 'user_br_ref_id': ubrl[0].value });
          // alert('dd');
          //@It has some issue - when update old entry which has no branch, it,s start from 1
          //@ Have to solve it
          // this.changeBranch(ubrl[0].value);
        }//End if condition
      }//End if condition
    }//End if condition
  }//End componentDidUpdate

}//End class

export default FormRefNumber;