import React, { Component } from 'react';
import { NavLink } from 'react-router-dom';
import { Menu } from 'antd';
import { connect } from 'react-redux';
import StoreGet from '../../../store/get';
import StorePost from '../../../store/post';
import { SaveArrLocalStorage } from '../../services';
import './styles.css';

const { SubMenu } = Menu;

class NavigationHr extends Component {
  constructor(props) {
    super(props)
    this.state = { current: 'overview', };
  }//End constructor
  handleClick = e => {
    //console.log(e);
    let key = e.key.split('_')[0];
    SaveArrLocalStorage(key, false, 'sideMenu');
    this.props.post_stv('sideNavMenu', key);
    this.setState({ current: e.key });
  };

  render() {
    const onMobileType = (window.appType === 'mobile' ? true : false);
    const mobileMenu = this.props.mobileMenu;
    const cd = this.props.closeDrawer ? () => this.props.closeDrawer() : undefined;
    return (
      <div>
        {/* <Menu className="box-nav" onClick={this.handleClick} defaultSelectedKeys={['1']} mode="horizontal"> */}
        <Menu key="main" className={mobileMenu ? "" : "box-nav"} onClick={this.handleClick} mode={mobileMenu ? "inline" : "horizontal"}>
          <Menu.Item key="overview">
            <NavLink onClick={cd} exact to={`/${window.urlpk}/overview`}><i className="las la-home" /> <span>Overview</span></NavLink>
          </Menu.Item>
          {!onMobileType &&
            <SubMenu key="import" title={<span><i className="las la-ship" /><span>Import</span></span>}>
              <Menu.Item key="import_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/importForm`}><i className="las la-file-import" /> <span>IMP Form</span></NavLink></Menu.Item>
              <Menu.Item key="import_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/importLog`}><i className="las la-th-list" /> <span>Log</span></NavLink></Menu.Item>
            </SubMenu>
          }
          <SubMenu key="po" title={<span><i className="las la-arrow-alt-circle-down" /><span>Purchase Order</span></span>}>
            <Menu.Item key="po_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/${onMobileType ? "purchaseOrderFormM" : "purchaseOrderForm"}`}><i className="las la-file-medical" /> <span>PO Form</span></NavLink></Menu.Item>
            {!onMobileType && <Menu.Item key="po_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/purchaseOrderReceiveForm`}><i className="las la-cart-plus" /> <span>PO Receive Form</span></NavLink></Menu.Item>}
            <Menu.Item key="po_3"><NavLink onClick={cd} exact to={`/${window.urlpk}/${onMobileType ? "purchaseOrderLogM" : "purchaseOrderLog"}`}><i className="las la-th-list" /> <span>Log</span></NavLink></Menu.Item>
          </SubMenu>
          <SubMenu key="so" title={<span><i className="las la-arrow-alt-circle-up" /><span>Sale Order</span></span>}>
            <Menu.Item key="so_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/${onMobileType ? "saleOrderFormM" : "saleOrderForm"}`}><i className="las la-file-export" /> <span>SO Form</span></NavLink></Menu.Item>
            {!onMobileType && <Menu.Item key="so_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/saleOrderDeliveryForm`}><i className="las la-truck" /> <span>SO Delivery Form</span></NavLink></Menu.Item>}
            <Menu.Item key="so_3"><NavLink onClick={cd} exact to={`/${window.urlpk}/${onMobileType ? "saleOrderLogM" : "saleOrderLog"}`}><i className="las la-th-list" /> <span>Log</span></NavLink></Menu.Item>
          </SubMenu>
          {!onMobileType &&
            <SubMenu key="gj" title={<span><i className="las la-book-open" /><span>GJ Entries</span></span>}>
              <Menu.Item key="gj_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/generalJournalForm`}><i className="las la-file-signature" /> <span>General Journal</span></NavLink></Menu.Item>
              <Menu.Item key="gj_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/generalJournalLog`}><i className="las la-th-list" /> <span>Log</span></NavLink></Menu.Item>
            </SubMenu>
          }
          <SubMenu key="voucher" title={<span><i className="las la-retweet" /><span>Vouchers</span></span>}>
            <SubMenu key="voucher_p" title={<span><i className="las la-money-bill" /> <span>Payment</span></span>}>
              <Menu.Item key="voucher_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/paymentVoucherForm`}><i className="las la-caret-square-right" /> <span>Payment Form</span></NavLink></Menu.Item>
              <Menu.Item key="voucher_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/paymentVoucherLog`}><i className="las la-th-list" /> <span>Payment Log</span></NavLink></Menu.Item>
            </SubMenu>
            <SubMenu key="voucher_r" title={<span><i className="las la-money-bill-alt" /> <span>Receipt</span></span>}>
              <Menu.Item key="voucher_3"><NavLink onClick={cd} exact to={`/${window.urlpk}/receiptVoucherForm`}><i className="las la-caret-square-left" /> <span>Receipt Form</span></NavLink></Menu.Item>
              <Menu.Item key="voucher_4"><NavLink onClick={cd} exact to={`/${window.urlpk}/receiptVoucherLog`}><i className="las la-th-list" /> <span>Receipt Log</span></NavLink></Menu.Item>
            </SubMenu>
            <SubMenu key="voucher_e" title={<span><i className="las la-wallet" /> <span>Expense</span></span>}>
              <Menu.Item key="voucher_5"><NavLink onClick={cd} exact to={`/${window.urlpk}/expenseVoucherForm`}><i className="las la-caret-square-right" /> <span>Expense Form</span></NavLink></Menu.Item>
              <Menu.Item key="voucher_6"><NavLink onClick={cd} exact to={`/${window.urlpk}/expenseVoucherLog`}><i className="las la-th-list" /> <span>Expense Log</span></NavLink></Menu.Item>
            </SubMenu>
          </SubMenu>
          <SubMenu key="cb" title={<span><i className="las la-book" /><span>Cheque Book</span></span>}>
            <Menu.Item key="cb_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/checkBookForm`}><i className="las la-money-check" /> <span>Cheque Form</span></NavLink></Menu.Item>
            <Menu.Item key="cb_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/checkBookLog`}><i className="las la-th-list" /> <span>Log</span></NavLink></Menu.Item>
          </SubMenu>
          <SubMenu key="coa" title={<span><i className="las la-sitemap" /><span>Accounts</span></span>}>
            <Menu.Item key="coa_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/createAccountsList`}><i className="las la-clipboard-list" /> <span>Create Account List</span></NavLink></Menu.Item>
            <SubMenu key="coa_p" title={<span><i className="las la-folder" /> <span>Chart of Accounts</span></span>}>
              <Menu.Item key="coa_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/chartOfAccounts`}><i className="las la-address-book" /> <span>Create Chart of Accounts</span></NavLink></Menu.Item>
              <Menu.Item key="coa_3"><NavLink onClick={cd} exact to={`/${window.urlpk}/COAGroups`}><i className="las la-object-ungroup" /> <span>Create COA Sub Groups</span></NavLink></Menu.Item>
            </SubMenu>
          </SubMenu>
          <SubMenu key="rep" title={<span><i className="las la-folder-open" /><span>Report</span></span>}>
            <Menu.Item key="rep_1"><NavLink onClick={cd} exact to={`/${window.urlpk}/reporting`}><i className="las la-file-pdf" /> <span>Reporting</span></NavLink></Menu.Item>
            <SubMenu key="rep_p1" title={<span><i className="las la-layer-group" /> <span>Groups</span></span>}>
              <Menu.Item key="rep_2"><NavLink onClick={cd} exact to={`/${window.urlpk}/reportingGroup`}><i className="las la-object-ungroup" /> <span>Create Group</span></NavLink></Menu.Item>
              <Menu.Item key="rep_3"><NavLink onClick={cd} exact to={`/${window.urlpk}/reportingAssignGroup`}><i className="las la-object-group" /> <span>Assign Group</span></NavLink></Menu.Item>
            </SubMenu>
            <SubMenu key="rep_p2" title={<span><i className="las la-table" /> <span>Column Presets</span></span>}>
              <Menu.Item key="rep_4"><NavLink onClick={cd} exact to={`/${window.urlpk}/reportingColumnPresets`}><i className="las la-columns" /> <span>Create Column Presets</span></NavLink></Menu.Item>
              <Menu.Item key="rep_5"><NavLink onClick={cd} exact to={`/${window.urlpk}/reportingColumnPresetsLog`}><i className="las la-th-list" /> <span>Column Presets Log</span></NavLink></Menu.Item>
            </SubMenu>
          </SubMenu>
          <SubMenu key="others" title={<span><i className="las la-boxes" /><span>Others</span></span>}>
            {!onMobileType && <Menu.Item key="others_4"><NavLink onClick={cd} exact to={`/${window.urlpk}/stockAdjustment`}><i className="las la-cubes" /> <span>Stock Adjustment</span></NavLink></Menu.Item>}
            {!onMobileType && <Menu.Item key="others_5"><NavLink onClick={cd} exact to={`/${window.urlpk}/stockTransfer`}><i className="las la-exchange-alt" /> <span>Stock Transfer</span></NavLink></Menu.Item>}
            {!onMobileType && <Menu.Item key="others_6"><NavLink onClick={cd} exact to={`/${window.urlpk}/companies`}><i className="las la-industry" /> <span>Add Company(s)</span></NavLink></Menu.Item>}
          </SubMenu>
        </Menu>
      </div>
    );//End return
  }//End render
}//End class

export default connect(StoreGet, StorePost)(NavigationHr);