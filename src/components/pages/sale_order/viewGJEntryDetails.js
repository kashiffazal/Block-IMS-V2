import React, { Component } from 'react';
import { Row, Col } from 'antd';
// import { FormatNumber, arraySumByProperty } from '../../services';

class ViewGJEntryDetails extends Component {
   render() {
      const pr = this.props;
      const regularData = (pr.data.regularEntry && Object.keys(pr.data.regularEntry.data).length > 0) ? pr.data.regularEntry : false;
      const fbd = (pr.data.fixedBrokeryEntry && Object.keys(pr.data.fixedBrokeryEntry.data).length > 0) ? pr.data.fixedBrokeryEntry : false;
      const pbd = (pr.data.partialBrokeryEntry && Object.keys(pr.data.partialBrokeryEntry.data).length > 0) ? pr.data.partialBrokeryEntry : false;
      const extraBrokery = (fbd || pbd);
      // const totalRegular = this.props.data.total;
      // const totalRegular = this.props.data.total;
      const oData = pr.otherData;
      // console.log(data);
      // console.log(this.props.data);
      return (
         <React.Fragment>
            {regularData && Object.keys(regularData.data).length > 0 &&
               <React.Fragment>
                  <div className="gjEntryDetailsContainer">
                     <Row>
                        <Col md={extraBrokery ? 6 : 8} sm={extraBrokery ? 6 : 8} xs={24}><div><strong>Date:</strong><br />{oData.sor_date}</div></Col>
                        <Col md={extraBrokery ? 6 : 8} sm={extraBrokery ? 6 : 8} xs={24}><div><strong>SO No:</strong><br />{oData.so_number}</div></Col>
                        <Col md={extraBrokery ? 6 : 8} sm={extraBrokery ? 6 : 8} xs={24}><strong>Voucher No {extraBrokery && '(Regular Entry)'}:</strong><br />{regularData.data[0].voucher_no}</Col>
                        {extraBrokery &&
                           <Col md={extraBrokery ? 6 : 8} sm={extraBrokery ? 6 : 8} xs={24}><strong>Voucher No ({fbd ? 'Fixed' : 'Partial'} Brokery):</strong><br />{(fbd ? fbd : pbd).data[0].voucher_no}</Col>
                        }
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
                           {regularData.data.map(i => {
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
                              <td>{regularData.total.debit}</td>
                              <td>{regularData.total.credit}</td>
                              <td></td>
                           </tr>
                        </tfoot>
                     </table>
                  </div>
               </React.Fragment>
            }


            {
               (
               (fbd && Object.keys(fbd.data).length > 0)
               ||
               (pbd && Object.keys(pbd.data).length > 0)
               ) 
               &&
               <React.Fragment>
                  <hr className="hr-3 m-t-20 m-b-20" />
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
                           {(fbd ? fbd : pbd).data.map(i => {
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
                              <td>{(fbd ? fbd : pbd).total.debit}</td>
                              <td>{(fbd ? fbd : pbd).total.credit}</td>
                              <td></td>
                           </tr>
                        </tfoot>
                     </table>
                  </div>

               </React.Fragment>
            }
         </React.Fragment>
      );//End return
   }//End render
}//End class

export default ViewGJEntryDetails;