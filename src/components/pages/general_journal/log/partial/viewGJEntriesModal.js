import React, { useState, useEffect } from 'react';
import { Row, Col, Button, Modal } from 'antd';
import { HTTP, FormatDate } from '../../../../services';
// import ScreenLoader from '../../../../externalComponents/screen-loader';
import ModalGeneral from '../../../mutual/modalGeneral';

const ViewGJEntriesModal = (pr) => {
  const [loaderEntries, setLoaderEntries] = useState(false);
  const [listEntries, setListEntries] = useState([]);
  const [listEntriesTotal, setListEntriesTotal] = useState([]);

  const getEntries = (id) => {
    setLoaderEntries(true);
    setListEntries([]);
    setListEntriesTotal([]);
    HTTP('get', '/generalJournal/get/get_entries/id/' + id).then(res => {
      // console.log(res);
      setLoaderEntries(false);
      if (!res) { return false; }
      setListEntries(res.data.data);
      setListEntriesTotal(res.data.total);
    });
  }//End function

  useEffect(() => { pr.id !== '' && getEntries(pr.id) }, [pr.id]);

  return (
    <ModalGeneral
      show={pr.show}
      close={() => pr.close()}
      width={840}
      title={pr.title}
      subTitle={pr.selectedVoucher.gj_ref_no}
      hideHeaderHr={true}
      loading={loaderEntries}
      headerRightRender={
        <div className="text-right">
          <span className="title-right">Voucher No</span>
          <span className="sub-title-right">{pr.selectedVoucher.voucher_no}</span>
        </div>
      }
      render={
        <>
          {loaderEntries ? <div className="h-200"></div> :
            <React.Fragment>
              <div className="showEntriesDetailContainer">
                <Row>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>Date:</strong><br />
                      {FormatDate(pr.selectedVoucher.gj_date)}
                    </div>
                  </Col>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>Voucher No.:</strong><br />
                      {pr.selectedVoucher.voucher_no}
                    </div>
                  </Col>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>GJ No.:</strong><br />
                      {pr.selectedVoucher.gj_ref_no}
                    </div>
                  </Col>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>Entry Name:</strong><br />
                      {pr.selectedVoucher.entry_name ? pr.selectedVoucher.entry_name : '-'}
                    </div>
                  </Col>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>Inserted Date:</strong><br />
                      {pr.selectedVoucher.inserted_date}
                    </div>
                  </Col>
                  <Col md={8} sm={12}>
                    <div>
                      <strong>Inserted By:</strong><br />
                      {pr.selectedVoucher.inserted_by}
                    </div>
                  </Col>
                  {(listEntries[0] && listEntries[0]['updated_date']) &&
                    <React.Fragment>
                      <Col md={8} sm={12}>
                        <div><strong>Updated Date:</strong><br />{listEntries[0]['updated_date']}, {listEntries[0]['updated_time']}</div>
                      </Col>
                      <Col md={8} sm={12}>
                        <div><strong>Updated By:</strong><br />{listEntries[0]['updated_by_first_name']} {listEntries[0]['updated_by_last_name']}</div>
                      </Col>
                      <Col md={8} sm={12}></Col>
                    </React.Fragment>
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
                    {listEntries.map(item => {
                      return (
                        <tr key={item.id}>
                          <td>{item.ac_name}</td>
                          <td>{item.debit_decimal}</td>
                          <td>{item.credit_decimal}</td>
                          <td>{item.description}</td>
                        </tr>
                      )
                    })}
                  </tbody>
                  <tfoot>
                    <tr>
                      <td>Total</td>
                      <td>{listEntriesTotal.debit}</td>
                      <td>{listEntriesTotal.credit}</td>
                      <td></td>
                    </tr>
                  </tfoot>
                </table>
              </div>
            </React.Fragment>
          }{/*End Screen Loader condition*/}
        </>
      }//End render
    />
  )//End return
}//End function

export default ViewGJEntriesModal;