import React, { Component } from 'react';
import { Descriptions } from 'antd';
// import { FormatNumber } from '../../../services';

class ViewDetails extends Component {
  constructor(props) {
    super(props);
  this.state = {
    layout: 'vertical',
    descResponsiveDetails: { xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 },
    descResponsiveDetailsTwoCol: { xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 },
    descResponsiveDetailsThreeCol: { xxl: 3, xl: 3, lg: 3, md: 3, sm: 3, xs: 1 },
    descResponsiveDetailsFourCol: { xxl: 4, xl: 4, lg: 4, md: 2, sm: 2, xs: 1 }
  }//End state
  }//End constructor

  render() {
    const st = this.state;;
    const data = this.props.data;
    const height = this.props.height ? this.props.height : 'auto';
    const containerClassName = this.props.containerClassName;
    //console.log(data);
    return (
      <React.Fragment>

        <div className="circle-round-btn-container-view-modal">
          <div className="circle-round-btn">
            <button type="button" title="View Vertical" className={st.layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'vertical' })}><i className="las la-th-large" /></button>&nbsp;
            <button type="button" title="View Horizontal" className={st.layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'horizontal' })}><i className="las la-th-list" /></button>
          </div>
        </div>

        <div style={{ height: height }} id="scroll-style-1" className={containerClassName}>

          <div className="description-custom">
            <h1>Main Details</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails}>
              <Descriptions.Item label="PO Number">{data.po_number}</Descriptions.Item>
              <Descriptions.Item label="Date">{data.po_date}</Descriptions.Item>
              <Descriptions.Item label="Account Title">{data.ac_name}</Descriptions.Item>
            </Descriptions>


            <h1>Item Details</h1>
            <Descriptions size="small" className={st.layout === 'vertical' ? 'item-img-side-detail-desc' : ''} layout={this.state.layout} bordered column={st.layout === 'vertical' ? st.descResponsiveDetailsFourCol : st.descResponsiveDetailsTwoCol}>
              {data.quantity && data.quantity.split(',').map((item, i) => {
                return (
                  <React.Fragment key={i}>
                    <Descriptions.Item label={`Item Image ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>
                      <img className="item-img-side-detail" src={`${window.domainPath}/files/uploads/items/${data.item_ref_id.split(',')[i]}-${data.model_ref_id.split(',')[i]}-${data.variety_ref_id.split(',')[i]}-${data.brand_ref_id.split(',')[i]}.jpg`} alt="" />
                    </Descriptions.Item>
                    <Descriptions.Item label={`Item Details ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>
                      <strong>Name:</strong> {data.multi_item_json.item_name[i + 1]}<br />
                      <strong>Model:</strong> {data.multi_item_json.model_name[i + 1]}<br />
                      <strong>Variety:</strong> {data.multi_item_json.variety_name[i + 1]}<br />
                      <strong>Brand:</strong> {data.multi_item_json.brand_name[i + 1]}<br />
                      <strong>Purchase Price</strong>:@{data.purchase_price.split(',')[i]}<br />
                      <strong>Quantity:</strong> {item}<br />
                      <strong>Description:</strong> {data.item_desc.split(',')[i]}
                    </Descriptions.Item>
                  </React.Fragment>
                )
              })}
            </Descriptions>
{/* 
            <h1>Item Details 2</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails}>
              {data.quantity && data.quantity.split(',').map((item, i) => {
                return (
                  <React.Fragment key={i}>
                    <Descriptions.Item label={`Item ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>{data.multi_item_json.item_name[i + 1]}</Descriptions.Item>
                    <Descriptions.Item label={`Model ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>{data.multi_item_json.model_name[i + 1]}</Descriptions.Item>
                    <Descriptions.Item label={`Variety ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>{data.multi_item_json.variety_name[i + 1]}</Descriptions.Item>
                    <Descriptions.Item label={`Brand ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>{data.multi_item_json.brand_name[i + 1]}</Descriptions.Item>
                    <Descriptions.Item label={`Purchase Price ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>@{data.purchase_price.split(',')[i]}</Descriptions.Item>
                    <Descriptions.Item label={`Quantity ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`}>{item}</Descriptions.Item>
                    <Descriptions.Item label={`Item Description ${data.quantity.split(',').length > 1 ? `# ${(i + 1)}` : ''}`} span={3}>{data.item_desc.split(',')[i]}</Descriptions.Item>
                  </React.Fragment>
                )
              })}
            </Descriptions> */}


            {data.remarks &&
              <React.Fragment>
                <h1>Other Details</h1>
                <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails}>
                  <Descriptions.Item label="Remarks">{data.remarks}</Descriptions.Item>
                </Descriptions>
              </React.Fragment>
            }

            <h1>Inserted Details</h1>
            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsTwoCol}>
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
        </div>
      </React.Fragment >
    );//End return
  }//End render
}//End class

export default ViewDetails;