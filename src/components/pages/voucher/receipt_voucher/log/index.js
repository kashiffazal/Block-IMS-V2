import React, { Component } from 'react';
import { Tabs, Button } from 'antd';
import PageTitle from '../../../mutual/pageTitle';
import RELogList from './reLogList';
import REPLogList from './repLogList';

const { TabPane } = Tabs;

class REList extends Component {
  render() {
    return (
      <React.Fragment>
        <PageTitle
          titleIcon="las la-th-list"
          titleSpan="Receipt Voucher"
          titleHeading="Log"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-retweet', label: 'Vouchers' },
            { iconLas: 'las la-money-bill-alt', label: 'Receipt' },
            { iconLas: 'las la-th-list', label: 'Receipt Log' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/receiptVoucherForm')}><i className="fs-18 las la-money-bill-alt pos-relative top-2" /> &nbsp;Add New Receipt</Button>
            </div>
          }
        />
        <div className="container">
          <Tabs type="card" defaultActiveKey="1">
            <TabPane tab={<span><i className="las la-table" /> RE List</span>} key={1}>
              <RELogList />
            </TabPane>
            <TabPane tab={<span><i className="las la-random" /> REP List</span>} key={2}>
              <REPLogList />
            </TabPane>
          </Tabs>
        </div>
      </React.Fragment>
    );//End return
  }//End render


}//End class

export default REList;