import React, { Component } from 'react';
import { Tabs, Row, Col, Button } from 'antd';
import { HTTP, } from '../../services';
import PageTitle from '../mutual/pageTitle';
import ItemForm from './forms/item';
import ItemLog from './log/item';
import VarietyForm from './forms/variety';
import VarietyLog from './log/variety';

import ModelForm from './forms/model';
import ModelLog from './log/model';
import BrandForm from './forms/brand';
import BrandLog from './log/brand';

import OriginForm from './forms/origin';
import OriginLog from './log/origin';
import PackingForm from './forms/packing';
import PackingLog from './log/packing';
import SellerForm from './forms/seller';
import SellerLog from './log/seller';
import BuyerForm from './forms/buyer';
import BuyerLog from './log/buyer';
import BrokerForm from './forms/broker';
import BrokerLog from './log/broker';
import TransporterForm from './forms/transporter';
import TransporterLog from './log/transporter';
import LoaderForm from './forms/loader';
import LoaderLog from './log/loader';
import GodownForm from './forms/godown';
import GodownLog from './log/godown';
import BankForm from './forms/bank';
import BankLog from './log/bank';
import GeneralBankForm from './forms/generalBank';
import GeneralBankLog from './log/generalBank';
import EmployeeForm from './forms/employee';
import EmployeeLog from './log/employee';
import ExpenseForm from './forms/expense';
import ExpenseLog from './log/expense';
import ExpenseDropdownListForm from './forms/expense/partials/exp_dropdown_list';
import LotForm from './forms/lot';
import LotLog from './log/lot';


const { TabPane } = Tabs;

class Overview extends Component {
  constructor(props) {
    super(props);
  this.state = {
    loader: false,
    subGroupList: [],
    addItem: {},
    addVariety: {},
    addModel: {},
    addBrand: {},
    addOrigin: {},
    addPacking: {},
    addSeller: {},
    addBuyer: {},
    addBroker: {},
    addTransporter: {},
    addLoader: {},
    addGodown: {},
    addBank: {},
    addGeneralBank: {},
    addEmployee: {},
    addExpense: {},
    addExpenseCat: {},
    addExpenseCatRow: {},
    addLot: {},
    godownListForLot: null,
    godownSingleDataForLot: null
    //addGodownRow: {}
  }//End state
  }//End constructor

  geSubGroupData = () => {
    this.setState({ loader: true });
    HTTP('get', '/listCreation/get/get_sub_group_list').then(res => {
      this.setState({ loader: false });
      if (!res) { return false; }
      this.setState({ subGroupList: res.data });
    });
  }//End function

  render() {
    const st = this.state;
    const onMobileType = (window.appType === 'mobile' ? true : false);
    return (
      <div>
        <PageTitle
          titleIcon="las la-clipboard-list"
          titleSpan="Create"
          titleHeading="Account List"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-sitemap', label: 'Accounts' },
            { iconLas: 'las la-clipboard-list', label: 'Create Account List' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/chartOfAccounts')}><i className="fs-18 las la-address-book pos-relative top-1"/> &nbsp;Create Chart of Accounts</Button>
            </div>
          }
        />
        <div className="container">
          <Tabs type="card" defaultActiveKey="1" >
            <TabPane tab={<span><i className="las la-cubes" /> Item</span>} key="1">
              <ItemForm addItemData={(e) => this.setState({ addItem: e })} />
              <ItemLog updateList={this.state.addItem} />
            </TabPane>

            {onMobileType &&
              <TabPane tab={<span><i className="lab la-apple" /> Model</span>} key="2.1">
                <ModelForm addModelData={(e) => this.setState({ addModel: e })} updatedItemList={this.state.addItem} />
                <ModelLog updateList={this.state.addModel} />
              </TabPane>
            }
            {onMobileType &&
              <TabPane tab={<span><i className="lab la-gg-circle" /> Brand</span>} key="2.2">
                <BrandForm addBrandData={(e) => this.setState({ addBrand: e })} />
                <BrandLog updateList={this.state.addBrand} />
              </TabPane>
            }


            <TabPane tab={<span><i className="lab la-codepen" /> Variety</span>} key="2">
              <VarietyForm addVarietyData={(e) => this.setState({ addVariety: e })} updatedItemList={this.state.addItem} />
              <VarietyLog updateList={this.state.addVariety} />
            </TabPane>

            {!onMobileType &&
              <TabPane tab={<span><i className="las la-ship" /> Origin</span>} key="3">
                <OriginForm addOriginData={(e) => this.setState({ addOrigin: e })} />
                <OriginLog updateList={this.state.addOrigin} />
              </TabPane>
            }
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-cube" /> Packing</span>} key="4">
                <PackingForm addPackingData={(e) => this.setState({ addPacking: e })} />
                <PackingLog updateList={this.state.addPacking} />
              </TabPane>
            }
            <TabPane tab={<span><i className="las la-users" /> Seller</span>} key="5">
              <SellerForm addSellerData={(e) => this.setState({ addSeller: e })} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
              <SellerLog updateList={this.state.addSeller} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
            </TabPane>
            <TabPane tab={<span><i className="las la-shopping-cart" /> Buyer</span>} key="6">
              <BuyerForm addBuyerData={(e) => this.setState({ addBuyer: e })} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
              <BuyerLog updateList={this.state.addBuyer} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
            </TabPane>
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-suitcase" /> Broker</span>} key="7">
                <BrokerForm addBrokerData={(e) => this.setState({ addBroker: e })} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
                <BrokerLog updateList={this.state.addBroker} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
              </TabPane>
            }
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-truck" /> Transporter</span>} key="8">
                <TransporterForm addTransporterData={(e) => this.setState({ addTransporter: e })} />
                <TransporterLog updateList={this.state.addTransporter} />
              </TabPane>
            }
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-people-carry" /> Loader</span>} key="9">
                <LoaderForm addLoaderData={(e) => this.setState({ addLoader: e })} />
                <LoaderLog updateList={this.state.addLoader} />
              </TabPane>
            }
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-warehouse" /> Godown</span>} key="10">
                <GodownForm addGodownData={(e) => this.setState({ addGodown: e })} />
                <GodownLog updateList={this.state.addGodown} getGodownList={(list, singleData) => this.setState({ godownListForLot: list, godownSingleDataForLot: singleData })} />
              </TabPane>
            }
            {!onMobileType &&
              <TabPane tab={<span><i className="las la-dolly" /> Lot Number</span>} key="11">
                <LotForm addLotData={(e) => this.setState({ addLot: e })} godownList={this.state.godownListForLot} />
                <LotLog updateList={this.state.addLot} godownList={this.state.godownListForLot} updateGodownSingleData={this.state.godownSingleDataForLot} />
              </TabPane>
            }
            <TabPane tab={<span><i className="las la-money-check" /> Company Bank</span>} key="12">
              <BankForm addBankData={(e) => this.setState({ addBank: e })} />
              <BankLog updateList={this.state.addBank} />
            </TabPane>
            <TabPane tab={<span><i className="las la-money-check" /> General Bank</span>} key="13">
              <GeneralBankForm addGeneralBankData={(e) => this.setState({ addGeneralBank: e })} />
              <GeneralBankLog updateList={this.state.addGeneralBank} />
            </TabPane>
            <TabPane tab={<span><i className="las la-user-friends" /> Employee</span>} key="14">
              <EmployeeForm addEmployeeData={(e) => this.setState({ addEmployee: e })} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
              <EmployeeLog updateList={this.state.addEmployee} geSubGroupData={this.geSubGroupData} getSubGroupLoader={st.loader} subGroupList={st.subGroupList} />
            </TabPane>
            <TabPane tab={<span><i className="las la-money-bill" /> Expense</span>} key="15">
              <Row gutter={10}>
                <Col lg={10} md={24}><ExpenseDropdownListForm addExpenseCatData={(list, singleRow) => this.setState({ addExpenseCat: list, addExpenseCatRow: singleRow })} /><br /></Col>
                <Col lg={14} md={24}>
                  <ExpenseForm addExpenseData={(e) => this.setState({ addExpense: e })} updatedEpCatList={this.state.addExpenseCat} />
                  <ExpenseLog updateList={this.state.addExpense} updatedEpCatListRow={this.state.addExpenseCatRow} updatedEpCatList={this.state.addExpenseCat} />
                </Col>
              </Row>
            </TabPane>
          </Tabs>
        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default Overview;
