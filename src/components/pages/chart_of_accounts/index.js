import React, { Component } from 'react';
import { Button } from 'antd';
import PageTitle from '../mutual/pageTitle';
import COAForm from './form';
import COAList from './log';
import './styles.less';

class ChartOfAccount extends Component {
  constructor(props) {
    super(props)
    this.state = {
      updatedDataList: {},
      getListData: {},
      listLoader: false
    }//End state
  }//End constructor
  render() {
    return (
      <div className="coa_module">
        <PageTitle
          titleIcon="las la-address-book"
          titleSpan="Chart Of"
          titleHeading="Accounts"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-sitemap', label: 'Accounts' },
            { iconLas: 'las la-folder', label: 'Chart of Accounts' },
            { iconLas: 'las la-address-book', label: 'Create Chart of Accounts' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/createAccountsList')}><i className="fs-18 las la-clipboard-list pos-relative top-1" /> &nbsp;Create Account List</Button>
            </div>
          }
        />
        {/* <div className="add_new_ac_btn">
          <COAForm addCOAData={(e) => this.setState({ updatedDataList: e })} listData={this.state.getListData} listLoader={this.state.listLoader} />
        </div> */}
        <COAList
          updateList={this.state.updatedDataList}
          getListData={(e) => this.setState({ getListData: e })}
          getListLoader={(e) => this.setState({ listLoader: e })}
          tabBarExtraContent={
            <COAForm addCOAData={(e) => this.setState({ updatedDataList: e })} listData={this.state.getListData} listLoader={this.state.listLoader} />
          }
        />
      </div>
    )//End Return statement
  }//End End Render
}//End class

export default ChartOfAccount;
