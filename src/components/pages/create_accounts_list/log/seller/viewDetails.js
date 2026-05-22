import React, { Component } from 'react';
import { Descriptions } from 'antd';
import { GetUserData } from '../../../../services';


class ViewDetails extends Component {
  constructor(props) {
    super(props);
  this.state = {
    data: {},
    layout: 'vertical',
    descResponsiveDetailsTwoCol: { xxl: 2, xl: 2, lg: 2, md: 2, sm: 2, xs: 1 },
    allowSubGroup : GetUserData().st.dst.coa.showSubGroupFieldInListCreation
  }//End state
  }//End constructor

  subGroupNameByIds = (data, ids) => {
    let nameArr = [];
    ids.forEach(id => {
      data.forEach(sg => {
        if (id === sg.value) { nameArr.push(sg.label); }
      })
    })
    return nameArr.join(' > ');
  }//End function

  render() {
    const st = this.state;;
    const data = this.state.data;
    return (
      <React.Fragment>
        <div className="circle-round-btn-container-view-modal">
          <div className="circle-round-btn">
            <button type="button" title="View Vertical" className={st.layout === 'vertical' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'vertical' })}><i className="las la-th-large" /></button>&nbsp;
            <button type="button" title="View Horizontal" className={st.layout === 'horizontal' ? 'btnToLink btnRound activeBtnRound' : 'btnToLink btnRound'} onClick={() => this.setState({ layout: 'horizontal' })}><i className="las la-th-list" /></button>
          </div>
        </div>
        <div className="description-custom">
          <Descriptions size="small" layout={this.state.layout} bordered column={st.descResponsiveDetailsTwoCol}>
            <Descriptions.Item label="Seller Name" >{data.ac_name}</Descriptions.Item>
            <Descriptions.Item label="Abbreviation" >{data.ac_abbr}</Descriptions.Item>
            <Descriptions.Item label="Phone Number" >{data.phone_number ? data.phone_number : '-'}</Descriptions.Item>
            <Descriptions.Item label="Email Address">{data.email ? data.email : '-'}</Descriptions.Item>
            <Descriptions.Item label="Business Address">{data.address ? data.address : '-'}</Descriptions.Item>
            <Descriptions.Item label="Join Categories">{data.ac_category_ref_id_joint_names ? data.ac_category_ref_id_joint_names : '-'}</Descriptions.Item>
            {st.allowSubGroup && <Descriptions.Item label="Sub Group (COA Hierarchy)" span={2}>{data.subGroupNames ? data.subGroupNames : '-'}</Descriptions.Item>}
            <Descriptions.Item label="Description" span={2}>{data.description ? data.description : '-'}</Descriptions.Item>
          </Descriptions>
        </div>
      </React.Fragment>
    );//End return
  }//End render
  componentDidMount() {
    this.setState({ data: { ...this.props.data, subGroupNames: this.subGroupNameByIds(this.props.subGroupList, this.props.data.sub_group_ref_id) } });
  }//End componentDidMount
  componentDidUpdate(prevProps) {
    if (prevProps.data !== this.props.data) {
      this.setState({ data: { ...this.props.data, subGroupNames: this.subGroupNameByIds(this.props.subGroupList, this.props.data.sub_group_ref_id) } });
    }//end if condition
  }//End componentDidUpdate
}//End class

export default ViewDetails;