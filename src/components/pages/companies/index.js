import React, { Component } from 'react';
import { Button } from 'antd';
import PageTitle from '../mutual/pageTitle';
import CompanyForm from './form';
import CompanyLog from './log';


class Companies extends Component {
  acceptMethods(method) {
    // Parent stores the method that the child passed
    this.loadData = method;
  }
  render() {
    return (
      <div>
        <PageTitle
          titleIcon="las la-industry"
          titleSpan="Add"
          titleHeading="Company(s)"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-boxes', label: 'Others' },
            { iconLas: 'las la-industry', label: 'Add Company(s)' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/settings')}><i className="fs-18 las la-cog pos-relative top-2" /> &nbsp;Settings</Button>
            </div>
          }
        />
        <div className="container">
          <CompanyForm loadData={() => this.loadData()} />
          <CompanyLog shareMethods={this.acceptMethods.bind(this)} loadData={() => this.loadData()} />
        </div>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default Companies;
