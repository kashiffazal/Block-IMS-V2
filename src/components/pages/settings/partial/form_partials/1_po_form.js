import React, { Component } from 'react';
import { Tabs } from 'antd';
// import Fade from 'react-reveal/Fade';
import { AntInput } from '../../../../externalComponents/antd-fields';

const { TabPane } = Tabs;

class SettingFormPartialPO extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>

            <AntInput type="switch" label="Reset Date On Submit" name="po_resetDateOnSubmit" containerClassName="labelHorizantal" noRequired={true} value={fv.po_resetDateOnSubmit} onChange={(e) => onChangeField('po_resetDateOnSubmit', e)} />
            <AntInput type="switch" label="Separate Delivery" name="po_separateDelivery" containerClassName="labelHorizantal" noRequired={true} value={fv.po_separateDelivery} onChange={(e) => onChangeField('po_separateDelivery', e)} />
            {/* <AntInput type="switch" label="Step" name="po_step" containerClassName="labelHorizantal" noRequired={true} value={fv.po_step} onChange={(e) => onChangeField('po_step', e)} /> */}
            {/* {fv.po_step && <AntInput type="switch" label="Allow Click on Steps" name="po_allowClickOnSteps" containerClassName="labelHorizantal" noRequired={true} value={fv.po_allowClickOnSteps} onChange={(e) => onChangeField('po_allowClickOnSteps', e)} />} */}
            {/* {!fv.po_step && <AntInput type="switch" label="Show Sections" name="po_setpAsSections" containerClassName="labelHorizantal" noRequired={true} value={fv.po_setpAsSections} onChange={(e) => onChangeField('po_setpAsSections', e)} />} */}

            {/* <Fade collapse when={fv.po_step || fv.po_setpAsSections}> */}
               <Tabs defaultActiveKey="1" size="small">
                  <TabPane tab="Step 1" key="1">
                     <div className="form-title-container">
                        <AntInput label="Title 1" name="po_step_title1" value={fv.po_step_title1} onChange={(e) => onChangeField('po_step_title1', e)} />
                        <AntInput label="Description 1" name="po_step_desc1" value={fv.po_step_desc1} onChange={(e) => onChangeField('po_step_desc1', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 2" key="2">
                     <div className="form-title-container">
                        <AntInput label="Title 2" name="po_step_title2" value={fv.po_step_title2} onChange={(e) => onChangeField('po_step_title2', e)} />
                        <AntInput label="Description 2" name="po_step_desc2" value={fv.po_step_desc2} onChange={(e) => onChangeField('po_step_desc2', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 3" key="3">
                     <div className="form-title-container">
                        <AntInput label="Title 3" name="po_step_title3" value={fv.po_step_title3} onChange={(e) => onChangeField('po_step_title3', e)} />
                        <AntInput label="Description 3" name="po_step_desc3" value={fv.po_step_desc3} onChange={(e) => onChangeField('po_step_desc3', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 4" key="4">
                     <div className="form-title-container">
                        <AntInput label="Title 4" name="po_step_title4" value={fv.po_step_title4} onChange={(e) => onChangeField('po_step_title4', e)} />
                        <AntInput label="Description 4" name="po_step_desc4" value={fv.po_step_desc4} onChange={(e) => onChangeField('po_step_desc4', e)} />
                     </div>
                  </TabPane>
               </Tabs>
            {/* </Fade> */}
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingFormPartialPO;