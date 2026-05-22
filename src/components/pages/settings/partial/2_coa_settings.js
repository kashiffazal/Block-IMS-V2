import React, { Component } from 'react';
import { AntInput } from '../../../externalComponents/antd-fields';

class SettingCOA extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>
            <div className="m-b-14">
               <AntInput type="switch" label="Show Item Field on Contract Prefix" containerClassName="labelHorizantal" name="showItemFieldOnContPre"  noRequired={true} value={fv.showItemFieldOnContPre} onChange={(e) => onChangeField('showItemFieldOnContPre', e)} />
            </div>
            {fv.showItemFieldOnContPre &&
               <React.Fragment>
                  <AntInput label="Contract Prefix" name="contractPrefix"  noRequired={true} value={fv.contractPrefix} onChange={(e) => onChangeField('contractPrefix', e)} />
                  {fv.contractPrefix &&
                     <AntInput
                        name="showItemFieldOnChange"
                        type="radio"
                        label="Show Item Field on Change"
                        vertical
                        radioOptions={[
                           { value: 'true', label: 'On Change' },
                           { value: 'false', label: 'On Blur' }
                        ]}
                        noRequired={true}
                        value={fv.showItemFieldOnChange}
                        onChange={(e) => onChangeField('showItemFieldOnChange', e.toString())}
                     />
                  }
               </React.Fragment>
            }
            <div className="m-t-14">
               <h3>Treeview</h3>
               <AntInput type="switch" label="Category as Parent Group" containerClassName="labelHorizantal" name="treeviewCategoryAsParentGroup"  noRequired={true} value={fv.treeviewCategoryAsParentGroup} onChange={(e) => onChangeField('treeviewCategoryAsParentGroup', e)} />
               <AntInput type="switch" label="Category/Group as Suffix" containerClassName="labelHorizantal" name="treeviewCategoryAsSuffix"  noRequired={true} value={fv.treeviewCategoryAsSuffix} onChange={(e) => onChangeField('treeviewCategoryAsSuffix', e)} />
            </div>
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingCOA;