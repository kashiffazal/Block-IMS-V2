import React, { Component } from 'react';
import { Tabs } from 'antd';
// import Fade from 'react-reveal/Fade';
import { AntInput } from '../../../../externalComponents/antd-fields';

const { TabPane } = Tabs;

class SettingFormPartialSO extends Component {
   render() {
      // const fp = this.props.formProps
      const onChangeField = this.props.onChangeField;
      const fv = this.props.formValues;
      return (
         <React.Fragment>

            <AntInput type="switch" label="Reset Date On Submit" name="so_resetDateOnSubmit" containerClassName="labelHorizantal" noRequired={true} value={fv.so_resetDateOnSubmit} onChange={(e) => onChangeField('so_resetDateOnSubmit', e)} />
            <AntInput type="switch" label="Separate Delivery" name="so_separateDelivery" containerClassName="labelHorizantal" noRequired={true} value={fv.so_separateDelivery} onChange={(e) => onChangeField('so_separateDelivery', e)} />
            {/* <AntInput type="switch" label="Step" name="so_step" containerClassName="labelHorizantal" noRequired={true} value={fv.so_step} onChange={(e) => onChangeField('so_step', e)} /> */}
            {/* {fv.so_step && <AntInput type="switch" label="Allow Click on Steps" name="so_allowClickOnSteps" containerClassName="labelHorizantal" noRequired={true} value={fv.so_allowClickOnSteps} onChange={(e) => onChangeField('so_allowClickOnSteps', e)} />} */}
            {/* {!fv.so_step && <AntInput type="switch" label="Show Sections" name="so_setpAsSections" containerClassName="labelHorizantal" noRequired={true} value={fv.so_setpAsSections} onChange={(e) => onChangeField('so_setpAsSections', e)} />} */}

            {/* <Fade collapse when={fv.so_step || fv.so_setpAsSections}> */}
               <Tabs defaultActiveKey="1" size="small">
                  <TabPane tab="Step 1" key="1">
                     <div className="form-title-container">
                        <AntInput label="Title 1" name="so_step_title1" value={fv.so_step_title1} onChange={(e) => onChangeField('so_step_title1', e)} />
                        <AntInput label="Description 1" name="so_step_desc1" value={fv.so_step_desc1} onChange={(e) => onChangeField('so_step_desc1', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 2" key="2">
                     <div className="form-title-container">
                        <AntInput label="Title 2" name="so_step_title2" value={fv.so_step_title2} onChange={(e) => onChangeField('so_step_title2', e)} />
                        <AntInput label="Description 2" name="so_step_desc2" value={fv.so_step_desc2} onChange={(e) => onChangeField('so_step_desc2', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 3" key="3">
                     <div className="form-title-container">
                        <AntInput label="Title 3" name="so_step_title3" value={fv.so_step_title3} onChange={(e) => onChangeField('so_step_title3', e)} />
                        <AntInput label="Description 3" name="so_step_desc3" value={fv.so_step_desc3} onChange={(e) => onChangeField('so_step_desc3', e)} />
                     </div>
                  </TabPane>
                  <TabPane tab="Step 4" key="4">
                     <div className="form-title-container">
                        <AntInput label="Title 4" name="so_step_title4" value={fv.so_step_title4} onChange={(e) => onChangeField('so_step_title4', e)} />
                        <AntInput label="Description 4" name="so_step_desc4" value={fv.so_step_desc4} onChange={(e) => onChangeField('so_step_desc4', e)} />
                     </div>
                  </TabPane>
               </Tabs>
            {/* </Fade> */}

         </React.Fragment>
      );//End return
   }//End render
}//End class

export default SettingFormPartialSO;