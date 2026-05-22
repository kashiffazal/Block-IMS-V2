import React, { Component } from 'react';
// import { AntDynamicField } from '../../../externalComponents/antd-fields';

class ItemMultiFields extends Component {
   constructor(props) {
      super(props);
      this.row = props.itemData.initialRow;
      this.state = {
         dynamicFieldsObject: {
            initial: {
               rows: this.row ? this.row.length : 1,
               className: "itemMultiFieldContainer",
            },
            action_config: {
               col_set: {
                  gutter: 20,
                  0: { lg: 22, md: 22, sm: 22, xs: 24 },
                  1: { lg: 2, md: 2, sm: 2, xs: 24 }
               },
               btn: true
            },
            col_set: {
               gutter: 20,
               0: { lg: 8, md: 8, sm: 8, xs: 24 },
               1: { lg: 8, md: 8, sm: 8, xs: 24 },
               2: { lg: 8, md: 8, sm: 8, xs: 24 }
            },
            fields: [
               {
                  field: "select",
                  name: "item_ref_id",
                  label: "Item",
                  options: this.props.itemData.itemList,
                  setOptionValueLabel: ['id', 'item_name'],
                  filter: true,
                  noRequired: true
               },
               {
                  field: "select",
                  name: "variety_ref_id",
                  label: "Variety",
                  setOptionValueLabel: ['id', 'variety_title'],
                  options: this.props.itemData.varietyList,
                  filter: true,
                  noRequired: true
               },
               {
                  field: "select",
                  name: "origin_ref_id",
                  label: "Origin",
                  setOptionValueLabel: ['id', 'origin'],
                  options: this.props.itemData.originList,
                  filter: true,
                  noRequired: true
               }
            ],
         }
    }//End state
  }//End constructor

   render() {
      // const st = this.state;
      // const fp = this.props.formProps;
      return (
         <div>
            {/* <AntDynamicField
               name="item_details"
               
               fieldRender={st.dynamicFieldsObject}
               getRowCount={e => this.props.itemRowCount ? this.props.itemRowCount(e) : 'null'}
            /> */}
            asdfasdf
         </div>
      );//End return
   }//End render
}//End class

export default ItemMultiFields;