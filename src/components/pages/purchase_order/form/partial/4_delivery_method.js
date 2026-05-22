import React, { Component } from 'react';
import { Button, Alert } from 'antd';
import MultipleDeliveryBy from './4_1_delivery_multiple';

class DeliveryMethod extends Component {
  render() {
    const fsh = this.props.sectionHeading;//Form section heading
    const qtyBtnDis = this.props.data.partialReceived && (this.props.data.por_rec_qty > this.props.formValues.quantity);
    return (
      <React.Fragment>
        <div className={fsh ? "form-section-container" : ""}>
          {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
          <MultipleDeliveryBy
            data={this.props.data}
            fp={this.props.formProps}
            onChange={(e) => this.props.onChangeField('delivery_details', e)}
            formValues={this.props.formValues}
            updateData={this.props.updateData}
          />
        </div>

        {!fsh && <span><hr className="hr-1" /><br /></span>}
        {/* {!this.props.hideBtn ? */}
        {/* <div className="flex-r-m">
            <span className="flex-m">
              {qtyBtnDis && <Alert message="Quantity can not be less then received quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
              <Button size="large" type="primary" htmlType="submit" loading={this.props.postLoader} onClick={() => this.props.submit()} disabled={qtyBtnDis}>
                {this.props.formValues.id ? 'Update' : 'Submit'}
              </Button>
            </span>
          </div> */}
        {/* : */}
        <div className="flex-sb">
          <Button size="large" type="primary" onClick={() => this.props.back()}><i className="las la-angle-double-left m-r-5 pos-relative top-1" /> Back</Button>
          <span className="flex-m">
            {qtyBtnDis && <Alert message="Quantity can not be less then received quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
            <Button size="large" type="primary" htmlType="submit" loading={this.props.postLoader} onClick={() => this.props.submit()} disabled={qtyBtnDis}>
              {this.props.formValues.id ? 'Update' : 'Submit'}
            </Button>
          </span>
        </div>
        {/* } */}
      </React.Fragment>
    );//End return
  }//End render
}//End class

export default DeliveryMethod;