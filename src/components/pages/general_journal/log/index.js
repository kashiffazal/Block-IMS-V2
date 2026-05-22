import React from 'react';
import { Tabs, Button } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import GJLog from './partial/gjLog';
import PORLog from './partial/porLog';
import SODLog from './partial/sodLog';
import PYLog from './partial/pyLog';
import RELog from './partial/reLog';
import CHLog from './partial/chLog';
import EXLog from './partial/exLog';

const GJEntries = (pr) => {
  const items = [
    { label: <span><i className="las la-book-open" /> Journal Entries</span>, key: 'GJ', children: <GJLog /> }, // remember to pass the key prop
    { label: <span><i className="las la-cart-plus" /> PO Entries</span>, key: 'PO', children: <PORLog /> },
    { label: <span><i className="las la-truck" /> SO Entries</span>, key: 'SO', children: <SODLog /> },
    { label: <span><i className="las la-money-bill" /> PY Entries</span>, key: 'PY', children: <PYLog /> },
    { label: <span><i className="las la-money-bill-alt" /> RE Entries</span>, key: 'RE', children: <RELog /> },
    { label: <span><i className="las la-money-check" /> CH Entries</span>, key: 'CH', children: <CHLog /> },
    { label: <span><i className="las la-wallet" /> EX Entries</span>, key: 'EX', children: <EXLog /> },
  ];
  return (
    <>
      <PageTitle
        titleIcon="las la-th-list"
        titleSpan="General Journal"
        titleHeading="Log"
        titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
        breadcrumb={[
          { iconLas: 'las la-book-open', label: 'GJ Entries' },
          { iconLas: 'las la-th-list', label: 'General Journal Log' }
        ]}
        breadcrumbWithRender={
          <div className="formNumber">
            <Button size="small" ghost type="primary" className="rightButton" onClick={() => pr.history.push(process.env.PUBLIC_URL + '/e/generalJournalForm')}><i className="fs-18 las la-book-open pos-relative top-1" /> &nbsp;Add New GJ Entries</Button>
          </div>
        }
      />
      <div className="container">
        <Tabs type="card" items={items} />
      </div>
    </>
  )//End return
}//End function

export default GJEntries;