import React, { Component } from 'react';
import { Descriptions } from 'antd';
import ScreenLoader from '../../../externalComponents/screen-loader';
import { HTTP, FormatNumber } from '../../../services';

class COAViewDetails extends Component {
  constructor(props) {
    super(props);
    this.state = {
      layout: 'vertical',
      descResponsiveDetails: { xxl: 4, xl: 3, lg: 3, md: 3, sm: 2, xs: 1 },
      descResponsiveDetailsTwoCol: { xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 },
      getLoader: false,
      data: {}
    }//End state
  }//End constructor

  getData = (id, data) => {
    //@If data is given then do not get data from DB
    if (data) {
      this.setState({ data });
      return false;
    }//End if condition
    if (!id) { return false; }
    this.setState({ getLoader: true });
    this.props.getLoader && this.props.getLoader(true);
    HTTP('get', '/chartOfAccount/get/view_details/' + id).then(res => {
      this.setState({ getLoader: false });
      this.props.getLoader && this.props.getLoader(false);
      if (!res) { return false; }
      // console.log(res)
      this.setState({ data: res.data })
    });
  }//End function 

  render() {
    const st = this.state;
    const data = st.data;
    return (
      <div>
        <ScreenLoader active={st.getLoader}>
          {st.getLoader ? <div className="h-210"></div> :

            data.ac_name ?
              <React.Fragment>
                <div className="circle-round-btn-container-view-modal">
                  <div className="circle-round-btn">
                    <button type="button" title="View Vertical" className={st.layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'vertical' })}><i className="las la-th-large" /></button>&nbsp;
                    <button type="button" title="View Horizontal" className={st.layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'horizontal' })}><i className="las la-th-list" /></button>
                  </div>
                </div>
                <div className="description-custom">

                  <h1>Account Details {data.default_ac === 'true' && <span className="fs-12" style={{ color: '#717171' }}>- Default</span>}</h1>
                  <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails} className={`three-col-${this.state.layout}`}>
                    <Descriptions.Item label="Account Title" span={3}>{data.ac_name}</Descriptions.Item>
                    <Descriptions.Item label="Abbreviation">{data.ac_abbr}</Descriptions.Item>
                    <Descriptions.Item label="Type">{data.type}</Descriptions.Item>
                    <Descriptions.Item label="Category">
                      {data.category_name === 'z0' ? '-' : data.category_name}
                      {data.exp_cat_name && <span className="fs-11">&nbsp; ({data.exp_cat_name})</span>}
                    </Descriptions.Item>
                    <Descriptions.Item label="Group">{data.group_name === 'z0' ? '-' : data.group_name}</Descriptions.Item>
                    <Descriptions.Item label="Sub-Group" span={2}>
                      {(data.sub_group_name && data.sub_group_name !== '-') && data.sub_group_name !== 'z0' ?
                        data.sub_group_name.map((v, i) => {
                          return (
                            <span key={i}>{i !== 0 && <i className="las la-long-arrow-alt-right" />} {v}</span>
                          )
                        })
                        : '-'}
                    </Descriptions.Item>
                    {data.ac_category_ref_id === '4' && <Descriptions.Item label="Purchase Type">{data.purchase_type_name}</Descriptions.Item>}
                    {(data.ac_category_ref_id === '1' || data.ac_category_ref_id === '2' || data.ac_category_ref_id === '3') &&
                      <Descriptions.Item label="Join Categories">{data.ac_category_ref_id_joint_names}</Descriptions.Item>
                    }
                    <Descriptions.Item label="Remarks">{data.description ? data.description : '-'}</Descriptions.Item>
                  </Descriptions>

                  {data.itemData &&
                    <React.Fragment>
                      <h1>Purchase Opening Stock</h1>
                      {data.itemData.map((item, i) => {
                        var lengthCount = (data.itemData.length > 1 ? (i + 1) : '');
                        {/* var lengthCount = ''; */ }
                        return (
                          <React.Fragment key={i}>
                            <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails} className={`three-col-${this.state.layout}`}>
                              <Descriptions.Item label={`Item ${lengthCount}`}>{item.item_name}</Descriptions.Item>
                              <Descriptions.Item label={`Variety ${lengthCount}`}>{item.variety_title}</Descriptions.Item>
                              <Descriptions.Item label={`Origin ${lengthCount}`}>{item.origin}</Descriptions.Item>
                              <Descriptions.Item label={`Company ${lengthCount}`}>{item.company_name} {item.branch_name && <span className="fs-11">&nbsp; ({item.branch_name})</span>}</Descriptions.Item>
                              <Descriptions.Item label={`Godown ${lengthCount}`}>{item.godown_name}</Descriptions.Item>
                              <Descriptions.Item label={`Lot Number ${lengthCount}`}>{item.lot_number}</Descriptions.Item>
                              <Descriptions.Item label={`On Account Of ${lengthCount}`}>{item.on_account_name}</Descriptions.Item>
                              <Descriptions.Item label={`Stock Date ${lengthCount}`}>{item.op_stock_date}</Descriptions.Item>
                              <Descriptions.Item label={`Stock Qty ${lengthCount}`}>{item.op_stock_qty}</Descriptions.Item>
                            </Descriptions>
                            {data.itemData.length > (i + 1) && <hr />}
                          </React.Fragment>
                        )
                      })}

                    </React.Fragment>
                  }

                  {data.op_balance_date &&
                    <React.Fragment>
                      <h1>Account Opening Balance</h1>
                      <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetails} className={`three-col-${this.state.layout}`}>
                        <Descriptions.Item label='Balance Date'>{data.op_balance_date}</Descriptions.Item>
                        <Descriptions.Item label='Debit Balance'>{data.op_balance_dr ? FormatNumber(data.op_balance_dr, true) : '-'}</Descriptions.Item>
                        <Descriptions.Item label='Credit Balance'>{data.op_balance_cr ? FormatNumber(data.op_balance_cr, true) : '-'}</Descriptions.Item>
                      </Descriptions>
                    </React.Fragment>
                  }

                  {data.default_ac !== 'true' &&
                    <React.Fragment>
                      <h1>Inserted Details</h1>
                      <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsTwoCol} className={`two-col-${this.state.layout}`}>
                        <Descriptions.Item label="Inserted Date">{data.inserted_date}, {data.inserted_time}</Descriptions.Item>
                        <Descriptions.Item label="Inserted By">{data.inserted_by_first_name} {data.inserted_by_last_name}</Descriptions.Item>
                        {data.updated_date &&
                          <React.Fragment>
                            <Descriptions.Item label="Updated Date">{data.updated_date}, {data.updated_time}</Descriptions.Item>
                            <Descriptions.Item label="Updated By">{data.updated_by_first_name} {data.updated_by_last_name}</Descriptions.Item>
                          </React.Fragment>
                        }
                      </Descriptions>
                    </React.Fragment>
                  }
                </div>
              </React.Fragment>
              :
              <div className="detail-no-preview ">
                <div>
                  <i className="las la-exclamation-circle"></i>
                  <p>Please select account to view details</p>
                </div>
              </div>
          }
        </ScreenLoader>
      </div>
    );//End return
  }//End render
  componentDidMount() { this.getData(this.props.id, this.props.data); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if (prevProps.id !== this.props.id) {
      this.getData(this.props.id, false);
    } else if (prevProps.data !== this.props.data) {
      this.getData(false, this.props.data);
    }//End if condition
    // if (prevProps.data !== this.props.data) { this.getData(false, this.props.data);}//End if condition
  }//End componentDidUpdate
}//End class

export default COAViewDetails;