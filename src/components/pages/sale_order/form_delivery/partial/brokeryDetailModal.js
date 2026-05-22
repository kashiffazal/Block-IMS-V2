import React, { Component } from 'react';
import { Modal } from 'antd';
import { FormatNumber, FloatNumber } from '../../../../services';

class BrokeryDetailModal extends Component {
   render() {
      const brokery = this.props.brokeryState;
      return (
         <Modal
            width={800}
            className="hide-footer"
            maskClosable={false}
            title={`Brokery ${this.props.isAllowSukri ? 'And Sukri' : ''} Details`}
            visible={this.props.visible}
            onCancel={() => this.props.onCancel()}
            footer={[]}
         >
            <div className="por_brokery_derail">
               <table border="1" className="table table-striped">
                  <thead>
                     <tr>
                        <td width="32%"><b>Broker Name</b></td>
                        <td width="17%"><b>Brokery Type</b></td>
                        <td width="12%" align="center"><b>Ratio</b></td>
                        <td width="14%" align="center"><b>Brokery</b></td>
                        {this.props.isAllowSukri && (
                           <React.Fragment>
                              <td width="15%" align="center"><b>{brokery.sukriType === '2' ? 'Fixed Sukri' : 'Sukri Ratio'}</b></td>
                              <td width="10%" align="center"><b>Sukri</b></td>
                           </React.Fragment>
                        )}
                     </tr>
                  </thead>
                  <tbody>
                     {brokery.broker_name && Object.keys(brokery.broker_name).map((item, i) => {
                        return (
                           <tr key={i}>
                              <td>{brokery.broker_name[item]}</td>
                              <td>{brokery.brokery_type[item]}</td>
                              <td align="center">{brokery.brokery[item]}</td>
                              <td align="right">{FormatNumber(brokery.broker_cal_decimal ? (brokery.broker_cal_decimal[item] ? brokery.broker_cal_decimal[item] : '0') : '0')}</td>
                              {this.props.isAllowSukri && (
                                 <React.Fragment>
                                    <td align="center">{brokery.sukriType === '2' ? brokery.sukriFixed : brokery.sukriRatio+'%'}</td>
                                    <td align="right">{FormatNumber(brokery.sukri_cal_decimal ? (brokery.sukri_cal_decimal[item] ? brokery.sukri_cal_decimal[item] : '0') : '0')}</td>
                                 </React.Fragment>
                              )}
                           </tr>
                        )
                     })}
                  </tbody>
                  <tfoot>
                     <tr>
                        <td colSpan="3"></td>
                        <td align="center" className="total">{FormatNumber(FloatNumber(brokery.totalDecimal))}</td>
                        {this.props.isAllowSukri && (
                           <React.Fragment>
                              <td></td>
                              <td align="center" className="total">{FormatNumber(FloatNumber(brokery.sukriDecimal))}</td>
                           </React.Fragment>
                        )}
                     </tr>
                  </tfoot>
               </table>
            </div>
         </Modal>
      );//End return
   }//End render
}//End class

export default BrokeryDetailModal;