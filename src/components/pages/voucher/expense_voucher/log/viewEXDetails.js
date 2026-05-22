import React, { useState, useEffect } from 'react';
import { Descriptions, Button } from 'antd';
import { HTTP, SaveArrLocalStorage } from '../../../../services';
import ModalGeneral from '../../../mutual/modalGeneral';

const ViewEXDetails = (pr) => {
   const [layout, setLayout] = useState('vertical');
   // const [descResponsiveDetails] = useState({ xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 });
   const [descResponsiveDetailsTwoCol] = useState({ xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 });
   const [descResponsiveDetailsThreeCol] = useState({ xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 });
   const [descResponsiveDetailsFourCol] = useState({ xxl: 4, xl: 4, lg: 4, md: 4, sm: 4, xs: 2 });
   const [getDetailLoader, setGetDetailLoader] = useState(false);
   const [data, setData] = useState({});

   const viewDetails = (id) => {
      setGetDetailLoader(true)
      HTTP('get', '/expenseVoucher/get/getDetails/' + id).then(res => {
         setGetDetailLoader(false);
         if (!res) { return false; }
         setData(res.data);
      });
   }//End function

   useEffect(() => { (pr.id && pr.id !== '') && viewDetails(pr.id); }, [pr.id])

   const trCode = pr.detailData && (pr.detailData.tr_code ? pr.detailData.tr_code : pr.detailData.gj_ref_no);
   const exId = pr.detailData && (pr.detailData.ex_ref_id ? pr.detailData.ex_ref_id : pr.detailData.id);
   return (
      <ModalGeneral
         show={pr.show}
         close={() => pr.close()}
         width={740}
         title="Expense Details"
         subTitle={trCode}
         headerRightRender={
            <Button className="m-b-20" type="primary" size="small" ghost onClick={() => SaveArrLocalStorage(exId, "expenseVoucherForm")}><i className="las la-edit pos-relative top-1 fs-17" />&nbsp;Want to Edit?</Button>
         }
         hideHeaderHr={true}
         loading={getDetailLoader}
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
                  <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsTwoCol} className={`three-col-${layout}`}>
                     <Descriptions.Item label="Tr Code">{data.tr_code}</Descriptions.Item>
                     <Descriptions.Item label="Date">{data.ex_date}</Descriptions.Item>

                     {data.paid_to_multi ?
                        data.paid_to_multi.map((item, i) => {
                           return (
                              <React.Fragment key={i}>
                                 <Descriptions.Item label={`Paid To (${i + 1})`}>{item}</Descriptions.Item>
                                 <Descriptions.Item label="Amount">{data.paid_to_multi_amount.split(',')[i]}</Descriptions.Item>
                              </React.Fragment>
                           )
                        })
                        :
                        <>
                           <Descriptions.Item label="Paid To">{data.paid_to}</Descriptions.Item>
                           <Descriptions.Item label="Amount">{data.amount}</Descriptions.Item>
                        </>
                     }
                     <Descriptions.Item label="Paid From">{data.paid_from}</Descriptions.Item>
                     <Descriptions.Item label="Ref No.">{data.ref_no}</Descriptions.Item>
                     <Descriptions.Item label="Remarks">{data.remarks ? data.remarks : '-'}</Descriptions.Item>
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

export default ViewEXDetails;