import React, { useState, useEffect } from 'react';
import { Descriptions, Button } from 'antd';
import { HTTP, SaveArrLocalStorage } from '../../services';
import ModalGeneral from '../mutual/modalGeneral';

const ViewDetailsPOReceived = (pr) => {
   const [layout, setLayout] = useState('vertical');
   // const [descResponsiveDetails] = useState({ xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 });
   const [descResponsiveDetailsTwoCol] = useState({ xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 });
   const [descResponsiveDetailsThreeCol] = useState({ xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 });
   const [descResponsiveDetailsFourCol] = useState({ xxl: 4, xl: 4, lg: 4, md: 4, sm: 4, xs: 2 });
   const [getDetailLoader, setGetDetailLoader] = useState(false);
   const [data, setData] = useState({});

   const viewDetails = (id) => {
      setGetDetailLoader(true);
      HTTP('get', '/purchaseOrderReceive/get/getDetails/' + id).then(res => {
         setGetDetailLoader(false);
         if (!res) { return false; }
         setData(res.data);
      });
   }//End function

   useEffect(() => { (pr.id && pr.id !== '') && viewDetails(pr.id); }, [pr.id])

   const porId = pr.detailData.gj_ref_no ? pr.detailData.por_ref_id : pr.detailData.id;
   return (
      <ModalGeneral
         show={pr.show}
         close={() => pr.close()}
         width={740}
         title="Purchase Order Received Detail"
         subTitle={pr.detailData && (pr.detailData.po_number ? pr.detailData.po_number : pr.detailData.gj_ref_no)}
         headerRightRender={<Button className="m-b-20" type="primary" size="small" ghost onClick={() =>
            SaveArrLocalStorage({ id: pr.detailData.po_ref_id, por_id: porId }, 'purchaseOrderReceiveForm')
         }><i className="las la-edit pos-relative top-1 fs-17" />&nbsp;Want to Edit?</Button>}
         hideHeaderHr={true}
         loading={getDetailLoader}
         render={
            <>
               <div className="circle-round-btn-container-view-modal">
                  <div className="circle-round-btn">
                     <button type="button" title="View Vertical" className={layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => setLayout('vertical')}><i className="las la-th-large" /></button>&nbsp;
                     <button type="button" title="View Horizontal" className={layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => setLayout('horizontal')}><i className="las la-th-list" /></button>
                  </div>
               </div>
               <div className="description-custom">
                  <h1>Main Details</h1>
                  <Descriptions size="small" layout={layout} bordered column={data.so_number ? descResponsiveDetailsFourCol : descResponsiveDetailsThreeCol} className={`${data.so_number ? 'four-col-' : 'three-col-'}${layout}`}>
                     <Descriptions.Item label="PO Number">{data.po_number}</Descriptions.Item>
                     <Descriptions.Item label="Date">{data.por_date}</Descriptions.Item>
                     <Descriptions.Item label={data.receiving_mode === 'by_godown' ? 'Godown' : 'SO Number'}>{data.receiving_mode === 'by_godown' ? data.godown_name : data.so_number}</Descriptions.Item>
                     {data.so_number && <Descriptions.Item label="Quantity">{data.cross_sor_quantity}</Descriptions.Item>}
                  </Descriptions>

                  {data.lot_quantity &&
                     <React.Fragment>
                        <h1>Lot Details</h1>
                        <Descriptions size="small" layout={'horizontal'} bordered column={descResponsiveDetailsTwoCol} className={`three-col-horizontal`}>
                           {data.lot_quantity.split(',').map((item, i) => {
                              return (
                                 <React.Fragment key={i}>
                                    <Descriptions.Item label={`Lot Number ${data.lot_quantity.split(',').length > 1 ? (i + 1) : ''}`}>{data.lot_details_json.lot_number[i + 1]}</Descriptions.Item>
                                    <Descriptions.Item label={`Quantity ${data.lot_quantity.split(',').length > 1 ? (i + 1) : ''}`}>{data.lot_details_json.quantity[i + 1]}</Descriptions.Item>
                                 </React.Fragment>
                              )
                           })}
                        </Descriptions>
                     </React.Fragment>
                  }

                  <h1>Other Details</h1>
                  <Descriptions size="small" layout={layout} bordered column={descResponsiveDetailsFourCol} className={`four-col-${layout}`}>
                     <Descriptions.Item label="No of Bags">{data.no_of_bags ? data.no_of_bags : '0'}</Descriptions.Item>
                     <Descriptions.Item label="Truck Number">{data.truck_number}</Descriptions.Item>
                     <Descriptions.Item label="Loader">{data.loader_name}</Descriptions.Item>
                     <Descriptions.Item label="Transporter">{data.transporter_name}</Descriptions.Item>
                     <Descriptions.Item label="Brokery">{data.totalBrokery}</Descriptions.Item>
                     <Descriptions.Item label="Sukri">{data.sukri}</Descriptions.Item>
                     <Descriptions.Item label="Purchase Price">@{data.purchase_price}</Descriptions.Item>
                     <Descriptions.Item label="Amount">{data.amount}</Descriptions.Item>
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
            </>
         } />
   );//End return
}//End class

export default ViewDetailsPOReceived;