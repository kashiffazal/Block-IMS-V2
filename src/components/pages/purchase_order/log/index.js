import React, { Component } from 'react';
import { Tabs, Button } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import POList from './partial/po_list';
import PORList from './partial/por_list';
import '../styles.less';
const { TabPane } = Tabs;

class PurchaseOrderLog extends Component {
  render() {
    return (
      <div>
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Purchase Order"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-arrow-alt-circle-down', label: 'Purchase Order' },
            { iconLas: 'las la-th-list', label: 'Purchase Order Log' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/purchaseOrderReceiveForm')}><i className="fs-18 las la-cart-plus pos-relative top-1"/> &nbsp;Go to PO Rec Form</Button>
            </div>
          }
        />
        <div className="container po_list_container pos-relative">
          {/* <div className="status flex-m status_label">
            <i className="pending las la-exclamation-circle m-r-3" /> Pending
            <i className="partial las la-minus-circle m-r-3 m-l-10" /> Partial
            <i className="received las la-check-circle m-r-3 m-l-10" /> Received
            <i className="deleted las la-times-circle m-r-3 m-l-10" /> Deleted
          </div> */}
          <Tabs type="card" defaultActiveKey="1" className="tabExtraBarMobileWebView" tabBarExtraContent={{
            right:
              <div className="status status_label">
                <span><i className="pending-color las la-exclamation-circle m-r-3" /> Pending</span>
                <span><i className="info-color las la-minus-circle m-r-3 m-l-10" /> Partial</span>
                <span><i className="success-color las la-check-circle m-r-3 m-l-10" /> Received</span>
                <span><i className="danger-color las la-times-circle m-r-3 m-l-10" /> Deleted</span>
              </div>
          }}>
            <TabPane tab={<span><i className="las la-file-medical" /> PO</span>} key="1">
              <POList />
            </TabPane>
            <TabPane tab={<span><i className="las la-cart-plus" /> PO Received</span>} key="2">
              <PORList />
            </TabPane>
          </Tabs>
        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default PurchaseOrderLog;