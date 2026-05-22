import React, { Component } from 'react';
import { Button, Alert } from 'antd';
import MultipleOnAccountBuyer from './2_1_multiple_onAccountBuyer';

class BuyerOnAccount extends Component {
  constructor(props) {
    super(props);
    this.state = {
      allowNext: false,
      calculatedQuantity: 0
    }//End state
  }//End constructor

  quantityErrorMsg = () => {
    let cq = parseInt(this.state.calculatedQuantity);
    let fq = parseInt(this.props.formValues.quantity);
    if (cq === 0) { return false; }
    if (fq) {
      if (cq > fq) { return <Alert message="More then quantity" type="warning" style={{ marginRight: '10px' }} showIcon />; }
      if (cq < fq) { return <Alert message="Less then quantity" type="error" style={{ marginRight: '10px' }} showIcon />; }
      //if (parseInt(cq) === parseInt(fq)) { return <Alert message="Share total are less then given quantity" type="success" style={{marginRight : '10px'}} showIcon />; }
    } else {
      return <Alert message="Quantity is not defined" type="info" style={{ marginRight: '10px' }} showIcon />
    }//End if condition
  }//End function

  render() {
    const fsh = this.props.sectionHeading;//Form section heading
    return (
      <React.Fragment>
        <div className={fsh ? "form-section-container" : ""}>
          {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
          <MultipleOnAccountBuyer
            data={this.props.data}
            fp={this.props.formProps}
            onChange={(e) => this.props.onChangeField('on_account_details', e)}
            formValues={this.props.formValues}
            allowNext={e => this.setState({ allowNext: e[0], calculatedQuantity: e[1] })}
            updateData={this.props.updateData}
          />
        </div>
        <hr className="hr-1" /><br />
        <div className="flex-sb">
          <Button size="large" type="primary" onClick={() => this.props.back()}><i className="las la-angle-double-left m-r-5 pos-relative top-1" /> Back</Button>
          <div className="flex-m">
            {this.quantityErrorMsg()}
            <Button size="large" type="primary" htmlType="submit" onClick={() => this.props.next()} disabled={!this.state.allowNext}>Next <i className="las la-angle-double-right m-l-5 pos-relative top-1" /></Button>
          </div>
        </div>
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default BuyerOnAccount;