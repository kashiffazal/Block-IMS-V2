import React, { Component } from 'react';
import { Row, Col, Button } from 'antd';
import PageTitle from '../../mutual/pageTitle';
import CheckForm from './cheque_form';
import CheckBookRecentHistory from './recent_entries';

class ChequeBookForm extends Component {
  constructor(props) {
    super(props);
    this.state = { insertedNewData: {} }//End state
  }//End constructor
  render() {
    return (
      <div>
        <PageTitle
          titleIcon="las la-money-check"
          titleSpan="Cheque Book"
          titleHeading="Form"
          titleDesc="Use lists to organize separate groups of subscribers e.g. customers and employees."
          breadcrumb={[
            { iconLas: 'las la-book', label: 'Cheque Book' },
            { iconLas: 'las la-money-check', label: 'Cheque Book Form' }
          ]}
          breadcrumbWithRender={
            <div className="formNumber">
              <Button size="small" ghost type="primary" className="rightButton" onClick={() => this.props.history.push(process.env.PUBLIC_URL + '/e/checkBookLog')}><i className="fs-18 las la-th-list pos-relative top-2" /> &nbsp;Cheque Book Log</Button>
            </div>
          }
        />
        <Row gutter={window.rowGutter} className="checkbook-container">
          <Col lg={12} md={24} sm={24} xs={24}>
            <div className="container">
              <CheckForm id={this.props.match.params.id} updateLog={(e) => this.setState({ insertedNewData: e })} />
            </div>
          </Col>
          <Col lg={12} md={24} sm={24} xs={24}>
            {!window.webviewMobile &&
              <div className="container">
                <CheckBookRecentHistory insertedNewData={this.state.insertedNewData} />
              </div>
            }
          </Col>
        </Row>
      </div>
    )//End Return statement
  }//end End Render
}//End class

export default ChequeBookForm;