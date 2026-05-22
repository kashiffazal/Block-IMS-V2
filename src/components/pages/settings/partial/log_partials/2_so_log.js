import React, { Component } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';

class SettingLogPartialSO extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>

            <AntInput type="switch" label="SO Table Individual Col Filter" name="so_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.so_table_filter_allow} onChange={(e) => onChangeField('so_table_filter_allow', e)} />
            {fv.so_table_filter_allow &&
               <AntInput type="select" label="SO Table Filter Type" containerClassName="labelHorizantal" name="so_table_filter_type" options={[
                  { 'label': 'Filter By Type', 'value': 'type' },
                  { 'label': 'Filter by Select', 'value': 'select' },
               ]} value={fv.so_table_filter_type} onChange={(e) => onChangeField('so_table_filter_type', e)} />
            }
            {fv.so_table_filter_type === 'type' &&
               <AntInput type="switch" label="Filter by Type on Runtime" name="so_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.so_table_filter_type_runtime} onChange={(e) => onChangeField('so_table_filter_type_runtime', e)} />
            }


            <AntInput type="switch" label="SOR Table Individual Col Filter" name="sor_table_filter_allow" containerClassName="labelHorizantal" noRequired={true} value={fv.sor_table_filter_allow} onChange={(e) => onChangeField('sor_table_filter_allow', e)} />
            {fv.sor_table_filter_allow &&
               <AntInput type="select" label="SOR Table Filter Type" containerClassName="labelHorizantal" name="sor_table_filter_type" options={[
                  { 'label': 'Filter By Type', 'value': 'type' },
                  { 'label': 'Filter by Select', 'value': 'select' },
               ]} value={fv.sor_table_filter_type} onChange={(e) => onChangeField('sor_table_filter_type', e)} />
            }
            {fv.sor_table_filter_type === 'type' &&
               <AntInput type="switch" label="Filter by Type on Runtime" name="sor_table_filter_type_runtime" containerClassName="labelHorizantal" noRequired={true} value={fv.sor_table_filter_type_runtime} onChange={(e) => onChangeField('sor_table_filter_type_runtime', e)} />
            }

         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingLogPartialSO;