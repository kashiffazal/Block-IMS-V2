import React, { Component } from 'react';
import { Modal } from 'antd';

class onAccountReceiveModal extends Component {
  render() {
    const data = this.props.details;
    //console.log(data);
    return (
      <Modal
        width={600}
        className="hide-footer"
        maskClosable={false}
        title="On Account Quantity Details"
        visible={this.props.visible}
        onCancel={() => this.props.onCancel()}
        footer={[]}
      >
        <div className="por_brokery_derail">
          <table border="1" className="table table-striped">
            <thead>
              <tr>
                <td width="60%"><b>Buyer Name</b></td>
                <td width="20%" align="center"><b>Percentage</b></td>
                <td width="20%" align="center"><b>Quantity</b></td>
              </tr>
            </thead>
            <tbody>
              {Object.keys(data).map((item, i) => {
                return (
                  <tr key={item}>
                    <td>{data[i].on_account_name}</td>
                    <td align="right">{Number(data[i].on_account_percentage.toFixed(2))}%</td>
                    <td align="right">{Number(data[i].qty_out.toFixed(2))}</td>
                  </tr>
                )
              })}
            </tbody>
            <tfoot>
              <tr>
                <td><b>Total Quantity</b></td>
                <td align="right" className="total">100%</td>
                <td align="right" className="total">{Number(this.props.totalSelectedQuantity.toFixed(2))}</td>
              </tr>
            </tfoot>
          </table>
        </div>
      </Modal>
    );//End return
  }//End render
}//End class

export default onAccountReceiveModal;