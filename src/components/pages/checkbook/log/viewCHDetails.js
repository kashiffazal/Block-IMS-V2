import React, { useState, useEffect } from 'react';
import { Descriptions, Button } from 'antd';
import { HTTP, SaveArrLocalStorage } from '../../../services';
import ModalGeneral from '../../mutual/modalGeneral';

const ViewCHDetails = (pr) => {
   const [layout, setLayout] = useState('vertical');
   // const [descResponsiveDetails] = useState({ xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 });
   const [descResponsiveDetailsTwoCol] = useState({ xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 });
   const [descResponsiveDetailsThreeCol] = useState({ xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 });
   const [descResponsiveDetailsFourCol] = useState({ xxl: 4, xl: 4, lg: 4, md: 4, sm: 4, xs: 2 });
   const [getDetailLoader, setGetDetailLoader] = useState(false);
   const [data, setData] = useState({});

   const viewDetails = (id) => {
      setGetDetailLoader(true)
      HTTP('get', '/chequeBook/get/getDetails/' + id).then(res => {
         setGetDetailLoader(false);
         if (!res) { return false; }
         setData(res.data);
      });
   }//End function

   useEffect(() => { (pr.id && pr.id !== '') && viewDetails(pr.id); }, [pr.id])

   const trCode = pr.detailData && (pr.detailData.tr_code ? pr.detailData.tr_code : pr.detailData.gj_ref_no);
   const chId = pr.detailData && (pr.detailData.ch_ref_id ? pr.detailData.ch_ref_id : pr.detailData.id);
   return (
      <ModalGeneral
         show={pr.show}
         close={() => pr.close()}
         width={740}
         title="Cheque(s) Detail"
         subTitle={trCode}
         headerRightRender={
            <Button className="m-b-20" type="primary" size="small" ghost onClick={() => SaveArrLocalStorage(chId, "checkBookForm")}><i className="las la-edit pos-relative top-1 fs-17" />&nbsp;Want to Edit?</Button>
         }
         hideHeaderHr={true}
         loading={getDetailLoader}
         allowEscKey={true}//Esc button will not work
         render={
            <React.Fragment>

               <div className="circle-round-btn-container-view-modal">
                  <div className="circle-round-btn">
                     <button type="button" title="View Vertical" className={layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => setLayout('vertical')}><i className="las la-th-large" /></button>&nbsp;
                     <button type="button" title="View Horizontal" className={layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => setLayout('horizontal')}><i className="las la-th-list" /></button>
                  </div>
               </div>

               <div className="description-custom">
                  <h1>Main Details</h1>
                  <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsThreeCol} className={`three-col-${layout}`}>
                     <Descriptions.Item label="Tr Code">{data.tr_code}</Descriptions.Item>
                     <Descriptions.Item label="Tr Date">{data.tr_date}</Descriptions.Item>
                     <Descriptions.Item label="Cheque Received From">{data.cheque_from_name}</Descriptions.Item>
                  </Descriptions>

                  {data.received_against_json &&
                     <React.Fragment>
                        <h1>Received Against - Details</h1>
                        <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsThreeCol} className={`three-col-${layout}`}>
                           {Object.keys(data.received_against_json.so_im_number).map((item, i) => {
                              return (
                                 <React.Fragment key={i}>
                                    <Descriptions.Item label={`${data.received_against} Number`}>{data.received_against_json.so_im_number[i + 1]}</Descriptions.Item>
                                    <Descriptions.Item label="Cheque Date">{data.received_against_json.cheque_date[i + 1]}</Descriptions.Item>
                                    <Descriptions.Item label="Amount">{data.received_against_json.amount[i + 1]}</Descriptions.Item>
                                    <Descriptions.Item label="Cheque Number">{data.received_against_json.cheque_number ? data.received_against_json.cheque_number[i + 1] : '-'}</Descriptions.Item>
                                    <Descriptions.Item label="Cheque Bank" span={2}>{data.received_against_json.bank_name ? data.received_against_json.bank_name[i + 1] : '-'}</Descriptions.Item>
                                 </React.Fragment>
                              )
                           })}
                           <Descriptions.Item span={3} label="Cheque Paid To">{data.cheque_to_name ? data.cheque_to_name : '-'}</Descriptions.Item>
                        </Descriptions>
                     </React.Fragment>
                  }

                  {!data.received_against_json &&
                     <React.Fragment>
                        <h1>Cheque Details</h1>
                        <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsFourCol} className={`four-col-${layout}`}>
                           <Descriptions.Item label="Cheque Date">{data.cheque_date}</Descriptions.Item>
                           <Descriptions.Item label="Amount">{data.amount}</Descriptions.Item>
                           <Descriptions.Item label="Cheque Number">{data.cheque_number ? data.cheque_number : '-'}</Descriptions.Item>
                           <Descriptions.Item label="Cheque Bank">{data.bank_name ? data.bank_name : '-'}</Descriptions.Item>
                           <Descriptions.Item label="Cheque Paid To">{data.cheque_to_name ? data.cheque_to_name : '-'}</Descriptions.Item>
                        </Descriptions>
                     </React.Fragment>
                  }

                  {data.pay_against_json &&
                     <React.Fragment>
                        <h1>Pay Against - Details</h1>
                        <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsTwoCol} className={`two-col-${layout}`}>
                           {Object.keys(data.pay_against_json.po_im_number).map((item, i) => {
                              return (
                                 <React.Fragment key={i}>
                                    <Descriptions.Item label={`${data.pay_against} Number`}>{data.pay_against_json.po_im_number[i + 1]}</Descriptions.Item>
                                    <Descriptions.Item label="Amount">
                                       {data.pay_against_json.payAmountList[i + 1] === '-' ? data.amount :
                                          data.received_against_json.amount[(parseInt(data.pay_against_json.payAmountList[i + 1]) + 1)]
                                       }
                                    </Descriptions.Item>
                                 </React.Fragment>
                              )
                           })}
                        </Descriptions>
                     </React.Fragment>
                  }


                  <h1>Other Details</h1>
                  <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsThreeCol} className={`three-col-${layout}`}>
                     <Descriptions.Item label="Remarks">{data.remarks ? data.remarks : '-'}</Descriptions.Item>
                     <Descriptions.Item label="Posted Date">{data.posted_date ? data.posted_date : '-'}</Descriptions.Item>
                     <Descriptions.Item label="Returned Date">{data.return_date ? data.return_date : '-'}</Descriptions.Item>
                  </Descriptions>

                  <h1>Inserted Details</h1>
                  <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsTwoCol} className={`two-col-${layout}`}>
                     <Descriptions.Item label="Inserted Date">{data.inserted_date}, {data.inserted_time}</Descriptions.Item>
                     <Descriptions.Item label="Inserted By">{data.inserted_by_first_name} {data.inserted_by_last_name}</Descriptions.Item>
                     {data.updated_date &&
                        <React.Fragment>
                           <Descriptions.Item label="Updated Date">{data.updated_date}, {data.updated_time}</Descriptions.Item>
                           <Descriptions.Item label="Updated By">{data.updated_by_first_name} {data.updated_by_last_name}</Descriptions.Item>
                        </React.Fragment>
                     }
                  </Descriptions>

               </div>

            </React.Fragment>
         }//End render
      />

   )//End render
}//End function

export default ViewCHDetails;