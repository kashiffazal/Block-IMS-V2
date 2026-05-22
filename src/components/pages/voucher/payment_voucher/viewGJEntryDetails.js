import React, { Component } from 'react';
import { Row, Col } from 'antd';
// import { FormatNumber, arraySumByProperty } from '../../../services';

class ViewGJEntryDetails extends Component {
   render() {
      const data = (Object.keys(this.props.data).length > 0) ? this.props.data.data : {};
      const total = this.props.data.total;
      const oData = this.props.otherData;
      // console.log(data);
      // console.log(this.props.data);
      return (
         Object.keys(data).length > 0 &&
         <React.Fragment>
            <div className="gjEntryDetailsContainer">
               <Row>
                  <Col md={8} sm={8} xs={24}>
                     <div><strong>Date:</strong><br />{oData.py_date}</div>
                  </Col>
                  <Col md={8} sm={8} xs={24}>
                     <div><strong>Tr Code:</strong><br />{oData.tr_code}</div>
                  </Col>
                  <Col md={8} sm={8} xs={24}>
                     <div>
                        <strong>Voucher No:</strong><br />{data[0].voucher_no}
                     </div>
                  </Col>
               </Row>
            </div>
            <div className="gjEntryTable">
               <table>
                  <thead>
                     <tr>
                        <td>Accounts</td>
                        <td>Debit</td>
                        <td>Credit</td>
                        <td>Description</td>
                     </tr>
                  </thead>
                  <tbody>
                     {data && data.map(i => {
                        return (
                           <tr key={i.id}>
                              <td>{i.ac_name}</td>
                              <td>{i.debit_decimal}</td>
                              <td>{i.credit_decimal}</td>
                              <td>{i.description}</td>
                           </tr>
                        )
                     })}
                  </tbody>
                  <tfoot>
                     <tr>
                        <td>Total</td>
                        <td>{total.debit}</td>
                        <td>{total.credit}</td>
                        <td></td>
                     </tr>
                  </tfoot>
               </table>
            </div>
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default ViewGJEntryDetails;