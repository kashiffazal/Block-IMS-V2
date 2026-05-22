import React, { useState, useEffect } from 'react';
import { Descriptions, Modal } from 'antd';
import { HTTP } from '../../services';
import ScreenLoader from '../../externalComponents/screen-loader';
import ModalGeneral from '../mutual/modalGeneral';


const ViewAdjustmentDetails = (props) => {
  // State declarations using useState hook
  const [Layout, setLayout] = useState('vertical');
  // const [DescResponsiveDetails] = useState({ xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 });
  const [DescResponsiveDetailsTwoCol] = useState({ xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 });
  const [DescResponsiveDetailsThreeCol] = useState({ xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 });
  // const [DescResponsiveDetailsFourCol] = useState({ xxl: 4, xl: 4, lg: 4, md: 4, sm: 4, xs: 2 });
  const [Loader, setLoader] = useState(false);
  const [Data, setData] = useState({});

  // Fetch data from API
  const getData = () => {
    setLoader(true);
    HTTP('get', `/stockTransfer/get/viewDetails/${props.id}`).then(res => {
      setLoader(false);
      if (!res) return;
      setData(res.data);
    });
  };

  // Effect hooks to manage component lifecycle
  useEffect(() => { if (props.id) { getData(); } }, [props.id]);

  return (
    <ModalGeneral
      width={Layout === 'vertical' ? 600 : 700}
      show={props.show}
      close={props.close}
      hideHeaderHr={true}
      title='View Detailed Information'
      subTitle='Comprehensive Transfer Details'
      render={
        <>
          <ScreenLoader active={Loader}>
            <div className="circle-round-btn-container-view-modal">
              <div className="circle-round-btn">
                <button
                  type="button"
                  title="View Vertical"
                  className={Layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'}
                  onClick={() => setLayout('vertical')}
                >
                  <i className="las la-th-large" />
                </button>&nbsp;
                <button
                  type="button"
                  title="View Horizontal"
                  className={Layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'}
                  onClick={() => setLayout('horizontal')}
                >
                  <i className="las la-th-list" />
                </button>
              </div>
            </div>
            <div className="description-custom">
              <h1>Transfer From</h1>
              <Descriptions
                size="small"
                layout={Layout}
                bordered
                column={DescResponsiveDetailsThreeCol}
                className={`three-col-${Layout}`}
              >
                <Descriptions.Item label="Godown Name">{Data.from_godown_name}</Descriptions.Item>
                <Descriptions.Item label="Lot Number" span={2}>{Data.from_lot_number}</Descriptions.Item>
                <Descriptions.Item label="Purchase Account" span={3}>{Data.ac_name}</Descriptions.Item>
                <Descriptions.Item label="Item">{Data.item_name}</Descriptions.Item>
                <Descriptions.Item label="Variety">{Data.variety}</Descriptions.Item>
                <Descriptions.Item label="Origin">{Data.origin}</Descriptions.Item>
                <Descriptions.Item label="PO Number">{Data.po_number ? Data.po_number : '-'}</Descriptions.Item>
                <Descriptions.Item label="Company">{Data.company_name}</Descriptions.Item>
              </Descriptions>
              
              <h1>Transfer To</h1>
              <Descriptions
                size="small"
                layout={Layout}
                bordered
                column={DescResponsiveDetailsThreeCol}
                className={`three-col-${Layout}`}
              >
                <Descriptions.Item label="Godown Name">{Data.to_godown_name}</Descriptions.Item>
                <Descriptions.Item label="Lot Number">{Data.to_lot_number}</Descriptions.Item>
                <Descriptions.Item label="Stock Transferred">
                  <span className='fs-18 fw-600 pos-relative top-2 lh-1-0' style={{ color: '#eb9d27' }}>{Data.transfer_stock}</span>
                </Descriptions.Item>
              </Descriptions>

              <h1>Inserted Details</h1>
              <Descriptions
                size="small"
                layout={Layout}
                bordered
                column={DescResponsiveDetailsTwoCol}
                className={`two-col-${Layout}`}
              >
                <Descriptions.Item label="Inserted Date">{Data.inserted_date}, {Data.inserted_time}</Descriptions.Item>
                <Descriptions.Item label="Inserted By">{Data.inserted_by}</Descriptions.Item>
              </Descriptions>
            </div>
          </ScreenLoader>
        </>
      } />
  );
};

export default ViewAdjustmentDetails;
