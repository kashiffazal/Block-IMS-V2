import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';

class SettingLogPartialPO extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>

            <AntInput type="switch" label="PO Table Individual Col Filter" name="po_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.po_table_filter_allow} onChange={(e) => onChangeField('po_table_filter_allow', e)} />
            {fv.po_table_filter_allow &&
               <AntInput type="select" label="PO Table Filter Type" containerClassName="labelHorizantal" name="po_table_filter_type" options={[
                  { 'label': 'Filter By Type', 'value': 'type' },
                  { 'label': 'Filter by Select', 'value': 'select' },
               ]} value={fv.po_table_filter_type} onChange={(e) => onChangeField('po_table_filter_type', e)} />
            }
            {fv.po_table_filter_type === 'type' &&
               <AntInput type="switch" label="Filter by Type on Runtime" name="po_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.po_table_filter_type_runtime} onChange={(e) => onChangeField('po_table_filter_type_runtime', e)} />
            }

            <AntInput type="switch" label="POR Table Individual Col Filter" name="por_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.por_table_filter_allow} onChange={(e) => onChangeField('por_table_filter_allow', e)} />
            {fv.por_table_filter_allow &&
               <AntInput type="select" label="POR Table Filter Type" containerClassName="labelHorizantal" name="por_table_filter_type" options={[
                  { 'label': 'Filter By Type', 'value': 'type' },
                  { 'label': 'Filter by Select', 'value': 'select' },
               ]} value={fv.por_table_filter_type} onChange={(e) => onChangeField('por_table_filter_type', e)} />
            }
            {fv.por_table_filter_type === 'type' &&
               <AntInput type="switch" label="Filter by Type on Runtime" name="por_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.por_table_filter_type_runtime} onChange={(e) => onChangeField('por_table_filter_type_runtime', e)} />
            }

         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingLogPartialPO;