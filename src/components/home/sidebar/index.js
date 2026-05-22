import React, { Component } from 'react';
import { NavLink } from 'react-router-dom';
import { Layout, Menu, Tooltip } from 'antd';
import { connect } from 'react-redux';
import StoreGet from '../../../store/get';
import { LoadArrLocalStorage } from '../../services';
// import NavigationHr from '../navigationHr';
// import ScreenLoader from '../../externalComponents/screen-loader';
import $ from 'jquery';
import './styles.less';

const { Sider } = Layout;
// const { SubMenu } = Menu;

class SiderMenu extends Component {
  constructor(props) {
    super(props);
    this.state = {
      collapsed: true,
      hideSideBar: false,
      collapseIcon: 'angle-double-left',
      menuArr: [
        {
          key: 1,
          link: 'importForm',
          icon: 'file-import',
          label: 'IMP Form',
          toolTip: 'Import Form'
        },
        {
          key: 2,
          link: 'importLog',
          icon: 'th-list',
          label: 'IMP Log',
          toolTip: 'Import Log'
        },
        {
          key: 3,
          link: 'purchaseOrderForm',
          icon: 'file-medical',
          label: 'PO Form',
          toolTip: 'Purchase Order Form'
        },
        {
          key: 4,
          link: 'purchaseOrderReceiveForm',
          icon: 'cart-plus',
          label: 'Rec Form',
          toolTip: 'Purchase Order Receive Form'
        },
        {
          key: 5,
          link: 'purchaseOrderLog',
          icon: 'th-list',
          label: 'PO Log',
          toolTip: 'Purchase Order Log'
        },
        {
          key: 6,
          link: 'saleOrderForm',
          icon: 'file-export',
          label: 'SO Form',
          toolTip: 'Sale Order Form'
        },
        {
          key: 7,
          link: 'saleOrderDeliveryForm',
          icon: 'truck',
          label: 'Delivery',
          toolTip: 'Sale Order Receive Form'
        },
        {
          key: 8,
          link: 'saleOrderLog',
          icon: 'th-list',
          label: 'SO Log',
          toolTip: 'Sale Order Log'
        },
        {
          key: 9,
          link: 'generalJournalForm',
          icon: 'file-signature',
          label: 'GJ Form',
          toolTip: 'General Journal Form'
        },
        {
          key: 10,
          link: 'generalJournalLog',
          icon: 'th-list',
          label: 'GJ Log',
          toolTip: 'General Journal Log'
        },
        {
          key: 11,
          link: 'paymentVoucherForm',
          icon: 'caret-square-right',
          label: 'PY Form',
          toolTip: 'Payment Voucher'
        },
        {
          key: 12,
          link: 'paymentVoucherLog',
          icon: 'th-list',
          label: 'PY Log',
          toolTip: 'Payment Voucher Log'
        },
        {
          key: 13,
          link: 'receiptVoucherForm',
          icon: 'caret-square-left',
          label: 'RE Form',
          toolTip: 'Receipt Voucher'
        },
        {
          key: 14,
          link: 'receiptVoucherLog',
          icon: 'th-list',
          label: 'RE Log',
          toolTip: 'Receipt Voucher Log'
        },
        {
          key: 14.1,
          link: 'expenseVoucherForm',
          icon: 'caret-square-right',
          label: 'EX Form',
          toolTip: 'Expense Voucher'
        },
        {
          key: 14.2,
          link: 'expenseVoucherLog',
          icon: 'th-list',
          label: 'EX Log',
          toolTip: 'Expense Voucher Log'
        },
        {
          key: 15,
          link: 'checkBookForm',
          icon: 'money-check',
          label: 'Form',
          toolTip: 'Cheque Book Form'
        },
        {
          key: 16,
          link: 'checkBookLog',
          icon: 'th-list',
          label: 'Log',
          toolTip: 'Cheque Book Log'
        },
        {
          key: 17,
          link: 'createAccountsList',
          icon: 'clipboard-list',
          label: 'Lists',
          toolTip: 'List Accounts Form'
        },
        {
          key: 18,
          link: 'chartOfAccounts',
          icon: 'address-book',
          label: 'COA',
          toolTip: 'Chart Of Accounts'
        },
        {
          key: 18.1,
          link: 'COAGroups',
          icon: 'object-ungroup',
          label: 'COAG',
          toolTip: 'Create COA Sub Group'
        },
        {
          key: 19,
          link: 'stockAdjustment',
          icon: 'cubes',
          label: 'Adjust',
          toolTip: 'Stock Adjustment'
        },
        {
          key: 19.1,
          link: 'companies',
          icon: 'industry',
          label: 'ANC',
          toolTip: 'Add New Company'
        },
        {
          key: 20,
          link: 'reporting',
          icon: 'file-pdf',
          label: 'Reports',
          toolTip: 'Reporting'
        }, {
          key: 20.1,
          link: 'reportingAssignGroup',
          icon: 'object-group',
          label: 'ASG',
          toolTip: 'Assign Reporting Group'
        }, {
          key: 20.2,
          link: 'reportingGroup',
          icon: 'object-ungroup',
          label: 'RPG',
          toolTip: 'Create Reporting Group'
        }, {
          key: 20.3,
          link: 'reportingColumnPresets',
          icon: 'columns',
          label: 'RPCP',
          toolTip: 'Create Column Presets'
        }, {
          key: 20.4,
          link: 'reportingColumnPresetsLog',
          icon: 'th-list',
          label: 'RPCPL',
          toolTip: 'Column Presets Log'
        }, {
          key: 21,
          link: 'createUser',
          icon: 'user-plus',
          label: 'Add',
          toolTip: 'Add new user'
        },
        {
          key: 22,
          link: 'usersLog',
          icon: 'list',
          label: 'Log',
          toolTip: 'User List'
        },
        {
          key: 23,
          link: 'usersPermission',
          icon: 'lock',
          label: 'Role',
          toolTip: 'User Permission'
        },
        {
          key: 24,
          link: 'importDB',
          icon: 'cloud-download-alt',
          label: 'Import',
          toolTip: 'Import DB Backup'
        },
        {
          key: 25,
          link: 'exportDB',
          icon: 'cloud-upload-alt',
          label: 'Export',
          toolTip: 'Export DB Backup'
        },
        //Mobile type app
        {
          key: 26,
          link: 'purchaseOrderFormM',
          icon: 'file-medical',
          label: 'PO Form',
          toolTip: 'Purchase Order Form'
        }, {
          key: 27,
          link: 'purchaseOrderLogM',
          icon: 'th-list',
          label: 'PO Log',
          toolTip: 'Purchase Order Log'
        },
        {
          key: 28,
          link: 'saleOrderFormM',
          icon: 'file-export',
          label: 'SO Form',
          toolTip: 'Sale Order Form'
        },
        {
          key: 29,
          link: 'saleOrderLogM',
          icon: 'th-list',
          label: 'SO Log',
          toolTip: 'Sale Order Log'
        },
      ]
    }//End state
  }//End constructor
  toggle = () => {
    this.setState({ collapsed: !this.state.collapsed, }, () => {
      $('.toggleIconContainer').toggleClass('sideToggleActive');
    });
  };
  // toggleMobile = () => {
  //   if ($(window).width() < 476) {
  //     alert('asdf');
  //     this.setState({ collapsed: !this.state.collapsed, });
  //     $('.toggleIconContainer').toggleClass('sideToggleActive');
  //   }
  // }//End function
  toggleToHide = () => {

    // if (!this.state.collapsed) {
    //   this.toggle();
    // } else {
    this.setState({ hideSideBar: !this.state.hideSideBar }, () => {
      $('.sider').toggleClass('siderToCollapse');
      $('.toggleIconContainer').toggleClass('sideToggleHideActive');

      if (this.state.collapseIcon === 'angle-double-left') {
        this.setState({ collapseIcon: 'angle-double-right' });
      } else {
        this.setState({ collapseIcon: 'angle-double-left' });
      }//End if condition
    })
    // }//End if condition

  };
  // showDrawer = () => { this.setState({ visible: true, }); };
  // onClose = () => { this.setState({ visible: false, }); };

  showMenu = (drawer) => {
    let menu = null;
    if (this.props.stv.sideNavMenu) {
      menu = this.props.stv.sideNavMenu;
    } else {
      menu = LoadArrLocalStorage('sideMenu', false);//On refresh get from local storage
      menu = menu ? menu : 'overview';//On app first load set default
    }//End if condition

    //console.log(menu);
    const onMobileType = (window.appType === 'mobile') ? true : false;
    var menuKeys = [];
    if (menu === 'overview') {
      menuKeys = [3, 5, 6, 8];
    }//End if condition
    if (menu === 'import') {
      menuKeys = [1, 2];
    }//End if condition
    if (menu === 'po') {
      menuKeys = onMobileType ? [26, 27] : [3, 4, 5];
    }//End if condition
    if (menu === 'so') {
      menuKeys = onMobileType ? [28, 29] : [6, 7, 8];
    }//End if condition
    if (menu === 'gj') {
      menuKeys = [9, 10];
    }//End if condition
    if (menu === 'voucher') {
      menuKeys = [11, 12, 13, 14, 14.1, 14.2];
    }//End if condition
    if (menu === 'cb') {
      menuKeys = [15, 16];
    }//End if condition
    if (menu === 'coa') {
      menuKeys = [17, 18, 18.1];
    }//End if condition
    if (menu === 'rep') {
      menuKeys = [20, 20.1, 20.2, 20.3, 20.4];
    }//End if condition
    if (menu === 'others') {
      menuKeys = [19, 19.1];
    }//End if condition
    if (menu === 'userManagement') {
      menuKeys = [21, 22, 23];
    }//End if condition
    if (menu === 'dbBackup') {
      menuKeys = [24, 25];
    }//End if condition
    // if (drawer) {
    //   menuKeys = [1, 3, 6, 9, 11, 13, 15, 19];
    // }//End if condition

    return this.state.menuArr.map(item => {
      if (menuKeys.find(i => i === item.key)) {
        return (
          <Menu.Item key={item.link}>
            <Tooltip placement="right" title={this.state.collapsed ? item.toolTip : ''} >
              <NavLink exact to={`/${window.urlpk}/${item.link}`}>
                <i className={`las la-${item.icon}`} /> <span>{this.state.collapsed ? item.label : item.toolTip}</span>
              </NavLink>
            </Tooltip>
          </Menu.Item>
        )//End return
      } else {
        return false
      }//End if condition
    })//End map

  }//End function

  render() {
    const st = this.state;
    const stv_d = this.props.stv.brand;
    // const stv_ad = this.props.stv.app_data;
    return (
      <React.Fragment>
        {/* <div className="mobile-drawer-mask">asdf</div> */}
        <span className="toggleIconContainer">
          {/* <span className="iconContainer"> */}
          {st.collapsed && <i className={`toggleIconHide las la-${this.state.collapseIcon}`} onClick={this.toggleToHide} />}
          {/* <i className={`siderMenuTrigger las ${this.state.collapsed ? 'la-angle-double-right' : 'la-angle-double-left'}`} onClick={this.toggle} /> */}
          {!st.hideSideBar && <i className={`siderMenuTrigger trigger-desktop las ${this.state.collapsed ? 'la-angle-double-right' : 'la-angle-double-left'}`} onClick={this.toggle} />}
          {/* <i className="siderMenuTrigger trigger-mobile las la-bars" onClick={this.toggle} /> */}
          {/* <i className="siderMenuTrigger trigger-mobile las la-bars" onClick={() => this.setState({ mobileDrawerVisible: true })} /> */}
          {/* </span> */}
        </span>

        <Sider theme="light" className="sider" id="scroll-style-3" trigger={null} collapsible collapsed={this.state.collapsed}>
          {/* {($(window).width() <= 576) ? */}
          {/* <span className="mobileNavMenu"><NavigationHr mobileMenu={true} /></span> */}
          {/* : */}
          <div className="flexTopBottom">
            {/* <button onClick={() => this.setState({ mobileDrawerVisible: true })}>asdf</button> */}
            <div className="text-center">
              {/* <i className={`siderMenuTrigger las ${this.state.collapsed ? 'la-angle-double-right' : 'la-angle-double-left'}`} onClick={this.toggle} /> */}
              {/* <div className={(ud.current_level === '1' && ud.rec_btn_toggle_at_bar !== 'true') ? 'disabled-on-start' : ''}> */}
              {/* <div className="disabled-on-start"> */}
              <Menu theme="light" key={0} mode="inline">{this.showMenu()}</Menu>
              {/* </div> */}
            </div>
            {/* <i className={`siderMenuTrigger las ${this.state.collapsed ? 'la-angle-double-right' : 'la-angle-double-left'}`} onClick={this.toggle} /> */}
            <div>
              {/* <i className="siderMenuTrigger las la-search" onClick={this.showDrawer} /> */}
              <a href={stv_d.url} target="_blank" rel="noopener noreferrer">
                <img className="brand-icon" src={`${process.env.PUBLIC_URL}/img/${stv_d.icon}`} alt="Logo" />
              </a>
            </div>
          </div>
          {/* } */}
        </Sider>
      </React.Fragment>
    );
  }//End render
}//End class

export default connect(StoreGet)(SiderMenu);