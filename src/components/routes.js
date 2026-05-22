import React, { Component } from "react";
import { withRouter } from "react-router";
import Loadable from 'react-loadable';
import { HashRouter, Route, Switch } from "react-router-dom";
import ScrollToTop from 'react-router-scroll-top'

import { connect } from 'react-redux';
import StoreGet from '../store/get';
import StorePost from '../store/post';

//Services Import
import { GetUserData, GetUserSetting } from './services';

//Importing Custom Components
import ScreenLoader from './externalComponents/screen-loader';
import SessionExpiredLoginScreen from './externalComponents/antd-session-expired-login-screen';


//Importing with loader
function Loading({ error }) { if (error) { console.log(error); return 'Oh nooess!'; } else { return <ScreenLoader loaderType="jellyBox" bgc="black" active={true} color="#fff" tip="Preparing Application" />; } }//End function

// //Importing Pages
const Overview = Loadable({ loader: () => import(/*webpackChunkName: 'overview'*/'./pages/overview'), loading: Loading });
const _404 = Loadable({ loader: () => import('./pages/404/404'), loading: Loading });

const CreateUser = Loadable({ loader: () => import('./pages/userManagement/create_user'), loading: Loading });
const UsersLog = Loadable({ loader: () => import('./pages/userManagement/log'), loading: Loading });
const UsersPermission = Loadable({ loader: () => import('./pages/userManagement/permission'), loading: Loading });
const CreateAccountsList = Loadable({ loader: () => import('./pages/create_accounts_list'), loading: Loading });
const ChartOfAccounts = Loadable({ loader: () => import('./pages/chart_of_accounts'), loading: Loading });
const StockAdjustment = Loadable({ loader: () => import('./pages/stock_adjustment'), loading: Loading });
const StockTransfer = Loadable({ loader: () => import('./pages/stock_transfer'), loading: Loading });
const PurchaseOrderForm = Loadable({ loader: () => import('./pages/purchase_order/form'), loading: Loading });
const PurchaseOrderReceiveMethods = Loadable({ loader: () => import('./pages/purchase_order/log/partial/receiveMethods'), loading: Loading });
const PurchaseOrderReceiveForm = Loadable({ loader: () => import('./pages/purchase_order/form_receive'), loading: Loading });
const PurchaseOrderLog = Loadable({ loader: () => import('./pages/purchase_order/log'), loading: Loading });
const SaleOrderForm = Loadable({ loader: () => import('./pages/sale_order/form'), loading: Loading });
const SaleOrderDeliveryMethods = Loadable({ loader: () => import('./pages/sale_order/log/partial/deliveryMethods'), loading: Loading });
const SaleOrderDeliveryForm = Loadable({ loader: () => import('./pages/sale_order/form_delivery'), loading: Loading });
const SaleOrderLog = Loadable({ loader: () => import('./pages/sale_order/log'), loading: Loading });
const GeneralJournalForm = Loadable({ loader: () => import('./pages/general_journal/form'), loading: Loading });
const GeneralJournalLog = Loadable({ loader: () => import('./pages/general_journal/log'), loading: Loading });
const PaymentVoucherForm = Loadable({ loader: () => import('./pages/voucher/payment_voucher/form'), loading: Loading });
const PaymentVoucherLog = Loadable({ loader: () => import('./pages/voucher/payment_voucher/log'), loading: Loading });
const ReceiptVoucherForm = Loadable({ loader: () => import('./pages/voucher/receipt_voucher/form'), loading: Loading });
const ReceiptVoucherLog = Loadable({ loader: () => import('./pages/voucher/receipt_voucher/log'), loading: Loading });
const ExpenseVoucherForm = Loadable({ loader: () => import('./pages/voucher/expense_voucher/form'), loading: Loading });
const ExpenseVoucherLog = Loadable({ loader: () => import('./pages/voucher/expense_voucher/log'), loading: Loading });
const CheckBookForm = Loadable({ loader: () => import('./pages/checkbook/form'), loading: Loading });
const CheckBookLog = Loadable({ loader: () => import('./pages/checkbook/log'), loading: Loading });
const ImportForm = Loadable({ loader: () => import('./pages/import/form'), loading: Loading });
const ImportLog = Loadable({ loader: () => import('./pages/import/log'), loading: Loading });
const Reporting = Loadable({ loader: () => import('./pages/reporting'), loading: Loading });
const ReportingGroup = Loadable({ loader: () => import('./pages/reporting/create_groups'), loading: Loading });
const ReportingAssignGroup = Loadable({ loader: () => import('./pages/reporting/assign_groups'), loading: Loading });
const ReportingColumnPresetsForm = Loadable({ loader: () => import('./pages/reporting/column_presets'), loading: Loading });
const ReportingColumnPresetsLog = Loadable({ loader: () => import('./pages/reporting/column_presets/log'), loading: Loading });
const DataBackup = Loadable({ loader: () => import('./pages/data_backup/'), loading: Loading });
// const ExportDB = Loadable({ loader: () => import('./pages/12_import_export_db/2_export'), loading: Loading });
const ViewProfile = Loadable({ loader: () => import('./pages/profile/view_profile'), loading: Loading });
const ResetPassword = Loadable({ loader: () => import('./pages/reset_password'), loading: Loading });
const Companies = Loadable({ loader: () => import('./pages/companies'), loading: Loading });
const Settings = Loadable({ loader: () => import('./pages/settings'), loading: Loading });
const COAGroups = Loadable({ loader: () => import('./pages/coa_groups'), loading: Loading });


const PurchaseOrderFormMobile = Loadable({ loader: () => import('./pages/purchase_order_mobile/form'), loading: Loading });
const PurchaseOrderLogMobile = Loadable({ loader: () => import('./pages/purchase_order_mobile/log'), loading: Loading });
const SaleOrderFormMobile = Loadable({ loader: () => import('./pages/sale_order_mobile/form'), loading: Loading });
const SaleOrderLogMobile = Loadable({ loader: () => import('./pages/sale_order_mobile/log'), loading: Loading });

const Test = Loadable({ loader: () => import('./pages/test'), loading: Loading });
const Test2 = Loadable({ loader: () => import('./pages/test2'), loading: Loading });

class Routes extends Component {

  componentDidMount() {
    if (!localStorage.getItem(window.appLocalStorage)) {
      this.props.history.push(process.env.PUBLIC_URL + '/login');
    } else {
      let getUserData = GetUserData();
      if (!getUserData) {
        this.props.history.push(process.env.PUBLIC_URL + '/login');
        return false;
      }//End if condition
      this.props.post_stv('ud', GetUserData());
      this.props.post_stv('st', GetUserSetting());
      //console.log(GetUserData());
    }//End if condition
    this.interval = setInterval(() => {
      if (!localStorage.getItem(window.appLocalStorage)) {
        clearInterval(this.interval);
        this.props.history.push(process.env.PUBLIC_URL + '/login');
      }//End if condition
      if (window.sessionExpire === true) {
        this.props.post_stv('showLoginScreen', true);
      } else {
        this.props.post_stv('showLoginScreen', false);
      }//End if condition
    }, 1000);
  }//End componentDidMount

  render() {
    return (
      <div>
        <SessionExpiredLoginScreen show={this.props.stv.showLoginScreen} />
        <HashRouter>
          <div>
            <header>
              {/* Header */}
            </header>
            <div className="app-container">
              <ScrollToTop>
                <Switch>
                  <Route key="i1" exact path={`${process.env.PUBLIC_URL}/`} component={Overview} />
                  <Route key="i2" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/overview`} component={Overview} />

                  {/** User Management */}
                  <Route key="i3" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/createUser`} component={CreateUser}></Route>
                  <Route key="i4" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/createUser/:id`} component={CreateUser}></Route>
                  <Route key="i5" path={`${process.env.PUBLIC_URL}/${window.urlpk}/usersLog`} component={UsersLog}></Route>
                  <Route key="i6" path={`${process.env.PUBLIC_URL}/${window.urlpk}/usersPermission`} component={UsersPermission}></Route>

                  {/*Purchase order and sale order*/}
                  {/*Mobile app type and Import*/}
                  {(window.appType === 'mobile') ?
                    [
                      <Route key="i7" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderFormM`} component={PurchaseOrderFormMobile}></Route>,
                      <Route key="i8" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderFormM/:id`} component={PurchaseOrderFormMobile}></Route>,
                      <Route key="i9" path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderLogM`} component={PurchaseOrderLogMobile}></Route>,
                      <Route key="i10" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderFormM`} component={SaleOrderFormMobile}></Route>,
                      <Route key="i11" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderFormM/:id`} component={SaleOrderFormMobile}></Route>,
                      <Route key="i12" path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderLogM`} component={SaleOrderLogMobile}></Route>
                    ]
                    :
                    [
                      <Route key="i13" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderForm`} component={PurchaseOrderForm}></Route>,
                      <Route key="i14" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderForm/:id`} component={PurchaseOrderForm}></Route>,
                      <Route key="i15" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderReceiveMethods/:id`} component={PurchaseOrderReceiveMethods}></Route>,
                      <Route key="i16" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderReceiveForm`} component={PurchaseOrderReceiveForm}></Route>,
                      <Route key="i17" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderReceiveForm/:id`} component={PurchaseOrderReceiveForm}></Route>,
                      <Route key="i18" path={`${process.env.PUBLIC_URL}/${window.urlpk}/purchaseOrderLog`} component={PurchaseOrderLog}></Route>,
                      <Route key="i19" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderForm`} component={SaleOrderForm}></Route>,
                      <Route key="i20" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderForm/:id`} component={SaleOrderForm}></Route>,
                      <Route key="i21" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderDeliveryMethods/:id`} component={SaleOrderDeliveryMethods}></Route>,
                      <Route key="i22" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderDeliveryForm`} component={SaleOrderDeliveryForm}></Route>,
                      <Route key="i23" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderDeliveryForm/:id`} component={SaleOrderDeliveryForm}></Route>,
                      <Route key="i24" path={`${process.env.PUBLIC_URL}/${window.urlpk}/saleOrderLog`} component={SaleOrderLog}></Route>
                    ]
                  }

                  <Route key="i25" path={`${process.env.PUBLIC_URL}/${window.urlpk}/createAccountsList`} component={CreateAccountsList}></Route>
                  <Route key="i26" path={`${process.env.PUBLIC_URL}/${window.urlpk}/chartOfAccounts`} component={ChartOfAccounts}></Route>

                  {/*Avoid some route on Mobile app type*/}
                  {!(window.appType === 'mobile') &&
                    [
                      <Route key="ia27" path={`${process.env.PUBLIC_URL}/${window.urlpk}/stockAdjustment`} component={StockAdjustment}></Route>,
                      <Route key="ib27" path={`${process.env.PUBLIC_URL}/${window.urlpk}/stockTransfer`} component={StockTransfer}></Route>,
                      <Route key="i28" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/generalJournalForm`} component={GeneralJournalForm}></Route>,
                      <Route key="i29" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/generalJournalForm/:id`} component={GeneralJournalForm}></Route>,
                      <Route key="i30" path={`${process.env.PUBLIC_URL}/${window.urlpk}/generalJournalLog`} component={GeneralJournalLog}></Route>,
                      <Route key="i31" path={`${process.env.PUBLIC_URL}/${window.urlpk}/companies`} component={Companies}></Route>,
                    ]
                  }

                  <Route key="i32" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/paymentVoucherForm`} component={PaymentVoucherForm}></Route>
                  <Route key="i33" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/paymentVoucherForm/:id`} component={PaymentVoucherForm}></Route>
                  <Route key="i34" path={`${process.env.PUBLIC_URL}/${window.urlpk}/paymentVoucherLog`} component={PaymentVoucherLog}></Route>
                  <Route key="i35" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/receiptVoucherForm`} component={ReceiptVoucherForm}></Route>
                  <Route key="i36" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/receiptVoucherForm/:id`} component={ReceiptVoucherForm}></Route>
                  <Route key="i37" path={`${process.env.PUBLIC_URL}/${window.urlpk}/receiptVoucherLog`} component={ReceiptVoucherLog}></Route>
                  <Route key="i38" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/expenseVoucherForm`} component={ExpenseVoucherForm}></Route>
                  <Route key="i39" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/expenseVoucherForm/:id`} component={ExpenseVoucherForm}></Route>
                  <Route key="i40" path={`${process.env.PUBLIC_URL}/${window.urlpk}/expenseVoucherLog`} component={ExpenseVoucherLog}></Route>
                  <Route key="i41" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/checkBookForm`} component={CheckBookForm}></Route>
                  <Route key="i42" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/checkBookForm/:id`} component={CheckBookForm}></Route>
                  <Route key="i43" path={`${process.env.PUBLIC_URL}/${window.urlpk}/checkBookLog`} component={CheckBookLog}></Route>
                  <Route key="i44" path={`${process.env.PUBLIC_URL}/${window.urlpk}/importForm`} component={ImportForm}></Route>
                  <Route key="i45" path={`${process.env.PUBLIC_URL}/${window.urlpk}/importLog`} component={ImportLog}></Route>
                  <Route key="i46" path={`${process.env.PUBLIC_URL}/${window.urlpk}/reporting`} component={Reporting}></Route>
                  <Route key="i47.1" path={`${process.env.PUBLIC_URL}/${window.urlpk}/reportingGroup`} component={ReportingGroup}></Route>
                  <Route key="i47.2" path={`${process.env.PUBLIC_URL}/${window.urlpk}/reportingAssignGroup`} component={ReportingAssignGroup}></Route>
                  <Route key="i47.3" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/reportingColumnPresets`} component={ReportingColumnPresetsForm}></Route>
                  <Route key="i47.4" exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/reportingColumnPresets/:id`} component={ReportingColumnPresetsForm}></Route>
                  <Route key="i47.5" path={`${process.env.PUBLIC_URL}/${window.urlpk}/reportingColumnPresetsLog`} component={ReportingColumnPresetsLog}></Route>
                  <Route key="i48.1" path={`${process.env.PUBLIC_URL}/e/dataBackup`} component={DataBackup}></Route>
                  {/* <Route key="i48.2" path={`${process.env.PUBLIC_URL}/${window.urlpk}/exportDB`} component={ExportDB}></Route> */}
                  <Route key="i50" path={`${process.env.PUBLIC_URL}/${window.urlpk}/viewProfile`} component={ViewProfile}></Route>
                  <Route key="i51" path={`${process.env.PUBLIC_URL}/${window.urlpk}/resetPassword`} component={ResetPassword}></Route>
                  <Route key="i52" path={`${process.env.PUBLIC_URL}/${window.urlpk}/settings`} component={Settings}></Route>
                  <Route key="i53" path={`${process.env.PUBLIC_URL}/${window.urlpk}/COAGroups`} component={COAGroups}></Route>
                  {/* {AccessControl(12) && <Route exact path={`${process.env.PUBLIC_URL}/${window.urlpk}/subscribers`} component={Subscribers}></Route>} */}

                  <Route key="test" path={`${process.env.PUBLIC_URL}/${window.urlpk}/test`} component={Test}></Route>
                  <Route key="test2" path={`${process.env.PUBLIC_URL}/${window.urlpk}/test2`} component={Test2}></Route>
                  <Route key="i50404" path={`${process.env.PUBLIC_URL}/${window.urlpk}/*`} component={_404}></Route>
                </Switch>
              </ScrollToTop>
            </div>
            {/* Footer */}
          </div>
        </HashRouter>
      </div>
    )//End render
  }//End Render
}//End class

export default connect(StoreGet, StorePost)(withRouter(Routes));
