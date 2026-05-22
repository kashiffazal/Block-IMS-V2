import React, { Component } from 'react';
import { Tabs, Button } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import SOList from './partial/so_list';
import SORList from './partial/sor_list';
const { TabPane } = Tabs;

class SaleOrderLog extends Component {
  render() {
    return (
      <div>
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Sale Order"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-up', label: 'Sale Order' },
            { iconLas: 'las la-th-list', label: 'Sale Order Log' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/saleOrderDeliveryForm')}><i className="fs-18 las la-cart-plus pos-relative top-1"/> &nbsp;Go to Delivery Form</Button>
            </div>
          }
        />
        <div className="container so_list_container pos-relative">
          {/* <div className="status flex-m status_label">
            <i className="pending las la-exclamation-circle m-r-3" /> Pending
            <i className="partial las la-minus-circle m-r-3 m-l-10" /> Partial
            <i className="delivered las la-check-circle m-r-3 m-l-10" /> Delivered
            <i className="deleted las la-times-circle m-r-3 m-l-10" /> Deleted
          </div> */}
          <Tabs type="card" defaultActiveKey="1" className="tabExtraBarMobileWebView" tabBarExtraContent={{
            right:
              <div className="status status_label">
                <span><i className="pending-color las la-exclamation-circle m-r-3" /> Pending</span>
                <span><i className="info-color las la-minus-circle m-r-3 m-l-10" /> Partial</span>
                <span><i className="success-color las la-check-circle m-r-3 m-l-10" /> Delivered</span>
                <span><i className="danger-color las la-times-circle m-r-3 m-l-10" /> Deleted</span>
              </div>
          }}>
            <TabPane tab={<span><i className="las la-file-medical" /> SO</span>} key="1">
              <SOList />
            </TabPane>
            <TabPane tab={<span><i className="las la-cart-plus" /> SO Delivered</span>} key="2">
              <SORList />
            </TabPane>
          </Tabs>
        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default SaleOrderLog;