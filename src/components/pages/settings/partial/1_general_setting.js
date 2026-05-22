import React, { Component } from 'react';
import { AntInput } from '../../../externalComponents/antd-fields';

class SettingGeneral extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>
            {/* {JSON.stringify(fv.selectedTransactionYear)} */}
            <AntInput type="select" mode="multiple" label="Get Transaction Year" name="selectedTransactionYear"
               value={
                  ((typeof fv.selectedTransactionYear) === 'object') ?
                     fv.selectedTransactionYear :
                     fv.selectedTransactionYear.split(',')
               }
               options={fv.transactionYears} onChange={(e) => onChangeField('selectedTransactionYear', e)} disabled={fv.currentTransactionYear} />


            <AntInput type="switch" label="Always set current year" containerClassName="labelHorizantal" name="currentTransactionYear" noRequired={true} value={fv.currentTransactionYear} onChange={(e) => onChangeField('currentTransactionYear', e)} />


            <AntInput type="switch" label="Allow Google Doc Viewer For PDF" containerClassName="labelHorizantal" name="googleDocViewerForPDF" noRequired={true} value={fv.googleDocViewerForPDF} onChange={(e) => onChangeField('googleDocViewerForPDF', e)} />
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingGeneral;