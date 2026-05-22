import React, { useState, useEffect } from 'react';
import ModalGeneral from '../mutual/modalGeneral';
import { HTTP } from '../../services';

const InvoiceModal = (pr) => {
  const [viewBillLoader, setViewBillLoader] = useState(false);
  const [invoicePdf, setInvoicePdf] = useState(false);

  const getInvoice = (id, provisionalInvoice) => {
    setViewBillLoader(true);
    setInvoicePdf(false);
    let postData = { id: id };
    let url = provisionalInvoice ? '/purchaseOrder/post/createProvisionalInvoice/' : '/purchaseOrder/post/createInvoice/';
    HTTP('post', url, postData).then(res => {
      setViewBillLoader(false);
      if (!res) { return false; }
      setInvoicePdf(res.filePath);
      // console.log(res);
    });
  }//End function

  useEffect(() => { (pr.id && pr.id !== '') && getInvoice(pr.id, pr.provisionalInvoice); }, [pr.id, pr.provisionalInvoice])

  return (
    <ModalGeneral
      width={870}
      show={pr.show}
      close={() => pr.close()}
      title={`Purchase Invoice ${pr.provisionalInvoice ? '(Provisional)' : ''}`}
      subTitle={pr.poNumber}
      pdfPath={invoicePdf}
      hideHeaderHr={true}
      loading={viewBillLoader}
      loadingTitle={<span>Loading invoice,<br /> Please wait...</span>}
    />
  )//End return
}//End function

export default InvoiceModal;