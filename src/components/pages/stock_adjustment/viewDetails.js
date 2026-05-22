import React, { Component } from 'react';
import { Descriptions, Modal } from 'antd';
import { HTTP } from '../../services';
import ScreenLoader from '../../externalComponents/screen-loader';

class ViewAdjustmentDetails extends Component {
  constructor(props) {
    super(props);
    this.state = {
      layout: 'vertical',
      descResponsiveDetails: { xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 },
      descResponsiveDetailsTwoCol: { xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 },
      descResponsiveDetailsThreeCol: { xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 },
      descResponsiveDetailsFourCol: { xxl: 4, xl: 4, lg: 4, md: 4, sm: 4, xs: 2 },
      loader: false,
      data: {}
    }//End state
  }//End constructor

  getData = () => {
    this.setState({ loader: true });
    HTTP('get', '/stockAdjustment/get/viewDetails/' + this.props.id).then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      // console.log(res.data)
      this.setState({ data: res.data });
    });
  }//End function

  render() {
    const st = this.state;;
    const pr = this.props;
    const data = st.data;
    // console.log(data);
    return (
      <Modal
        className="hide-header"
        footer={null}
        visible={pr.show}
        onCancel={() => pr.close()}
        width={(st.layout === 'vertical') ? 600 : 700}
        maskClosable={false}
        // keyboard={false}//Esc button will not work
        destroyOnClose={true}>
        <button type="button" className="hide-header-close-btn btnToLink" onClick={() => pr.close()}><i className="las la-times" /></button>
        <ScreenLoader active={st.loader}>
          <div className="circle-round-btn-container-view-modal">
            <div className="circle-round-btn">
              <button type="button" title="View Vertical" className={st.layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'vertical' })}><i className="las la-th-large" /></button>&nbsp;
              <button type="button" title="View Horizontal" className={st.layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'horizontal' })}><i className="las la-th-list" /></button>
            </div>
          </div>
          <div className="description-custom">
            <h1>Main Details</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsTwoCol} className={`three-col-${this.state.layout}`}>
              <Descriptions.Item label="Lot Number">{data.lot_number}</Descriptions.Item>
              <Descriptions.Item label="Godown">{data.godown_name}</Descriptions.Item>
              <Descriptions.Item label="PO Number">{data.po_number}</Descriptions.Item>
              <Descriptions.Item label="Purchase">{data.ac_name}</Descriptions.Item>
              <Descriptions.Item label="Increment (+)">
                <div className={data.quantity_in ? 'success-bg-color' : ''}
                  style={data.quantity_in ? {
                    margin: '-5px -10px',
                    padding: '5px 10px',
                    color: '#fff'
                  } : {}}>
                  {data.quantity_in ? data.quantity_in : '-'}
                </div>
              </Descriptions.Item>
              <Descriptions.Item label="Increment (-)">
                <div className={data.quantity_out ? 'pending-bg-color' : ''}
                  style={data.quantity_out ? {
                    margin: '-5px -10px',
                    padding: '5px 10px',
                    color: '#fff'
                  } : {}}>
                  {data.quantity_out ? data.quantity_out : '-'}
                </div>
              </Descriptions.Item>
            </Descriptions>
            <h1>Item Details</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsThreeCol} className={`three-col-${this.state.layout}`}>
              <Descriptions.Item label="Item Name">{data.item_name}</Descriptions.Item>
              <Descriptions.Item label="Variety">{data.variety_name}</Descriptions.Item>
              <Descriptions.Item label="Origin">{data.origin_name}</Descriptions.Item>
            </Descriptions>
            <h1>Inserted Details</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsTwoCol} className={`two-col-${this.state.layout}`}>
              <Descriptions.Item label="Inserted Date">{data.inserted_date}, {data.inserted_time}</Descriptions.Item>
              <Descriptions.Item label="Inserted By">{data.inserted_by}</Descriptions.Item>
            </Descriptions>
          </div>
        </ScreenLoader>
      </Modal>
    );//End return
  }//End render
  componentDidMount() {
    if (this.props.id) { this.getData(this.props.id); }//End if condition
  }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.id !== this.props.id)) { this.getData(this.props.id); }//End if condition
  }//End componentDidMount
}//End class

export default ViewAdjustmentDetails;