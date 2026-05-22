import React, { Component } from 'react';
import { Button, Alert, Row, Col } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { arraySum, arraySumByProperty, multidimensionalArraySeparateInstance } from '../../../../services';

class BuyerOnAccount extends Component {

  quantityErrorMsg = () => {
    let cq = parseInt(arraySumByProperty(this.props.formValues.on_acc_buyer_reduce, 'reduceQty', false, true));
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

  setQuantityToBuyersOnLoad = (buyerQuantityData, buyerLength, soldQuantity) => {
    //If requce quantity is already set then set fields and ignore calculation
    //if (this.reduceQtyEqualToSold()) { this.setForm(); return false; }
    let perPercentage = 100 / buyerLength;
    let diffValues = [];
    for (var i = 0; i < buyerQuantityData.length; i++) {
      var reduceQty = ((soldQuantity * perPercentage) / 100);
      //Get negative/remain quantity
      let remainQty = buyerQuantityData[i].quantity - (buyerQuantityData[i].reduceQty || 0) - reduceQty;
      if (remainQty < 0) {//If it's negative (enough quantity is not available to reduce)
        //If reduce quantity is not available then push
        !buyerQuantityData[i].reduceQty && diffValues.push(Math.abs(remainQty));//Set remain qty in separate array (and convert negative to positive value)
        buyerQuantityData[i].reduceQty = buyerQuantityData[i].quantity;//set reduce qty as available qty (cannot be reduce more then available)
      } else {
        //Set reduced quantity
        buyerQuantityData[i].reduceQty = (buyerQuantityData[i].reduceQty || 0) + reduceQty;
      }//End if condition      
      //Get percentage (Current reduce quantity / Total Sold Quantity x 100)
      buyerQuantityData[i].reduceByPercentage = ((buyerQuantityData[i].reduceQty / this.props.formValues.quantity) * 100);
      buyerQuantityData[i].reduceType = '9';//Default is percentage
      buyerQuantityData[i].errorNotAvailable = false;

    }//End for loop
    this.props.onChangeField('on_acc_buyer_reduce', JSON.stringify(buyerQuantityData));
    //console.log(buyerQuantityData);

    //If quantity is available to reduce then call this function again
    if (diffValues.length > 0) {
      buyerLength = buyerQuantityData.length - diffValues.length;
      this.setQuantityToBuyersOnLoad(buyerQuantityData, buyerLength, (arraySum(diffValues)));
    }//End if condition
    this.setForm();
  }//End function

  setForm = () => {
    let arr = JSON.parse(this.props.formValues.on_acc_buyer_reduce);
    let setFormVal = {};
    for (var i = 0; i < arr.length; i++) {
      setFormVal['reduce_type_' + (i + 1)] = arr[i].reduceType;
      setFormVal['reduce_by_percent_or_quantity_' + (i + 1)] = arr[i].reduceByPercentage;
      setFormVal['reduce_qty_' + (i + 1)] = arr[i].reduceQty;
    }//End for loop
    this.props.formProps.setFieldsValue(setFormVal);
  }//End function

  onChangeQuantity = (reduceType, percentage, quantity, index) => {
    //console.log(reduceType, percentage, quantity, index);
    let formSet = {};
    let arr = JSON.parse(this.props.formValues.on_acc_buyer_reduce);
    if (reduceType) { arr[index]['reduceType'] = reduceType; }
    //When change on percentage
    if (percentage !== '') {
      arr[index]['reduceByPercentage'] = percentage;
      arr[index].reduceQty = (this.props.formValues.quantity * percentage) / 100;

      //If calculated qty is grather then available then show error
      if (arr[index].reduceQty > arr[index].quantity) {
        arr[index].errorNotAvailable = true;
        arr[index].errorQty = arr[index].reduceQty;
        arr[index].errorQtyMsg = 'Qty Not Available';
        arr[index].reduceQty = 0;
      } else {
        arr[index].errorNotAvailable = false;
      }//End if condition

      formSet['reduce_qty_' + (index + 1)] = arr[index].reduceQty;
    }//End if condition
    //When change on quantity
    if (quantity !== '') {
      arr[index]['reduceQty'] = quantity;
      arr[index].reduceByPercentage = ((arr[index].reduceQty / this.props.formValues.quantity) * 100);
      formSet['reduce_by_percent_or_quantity_' + (index + 1)] = arr[index].reduceByPercentage.toFixed(2);
    }//End if condition
    this.props.formProps.setFieldsValue(formSet);
    this.props.onChangeField('on_acc_buyer_reduce', JSON.stringify(arr));
  }//End function

  reduceQtyEqualToSold = () => {
    return (arraySumByProperty(this.props.formValues.on_acc_buyer_reduce, 'reduceQty', false, true) === parseInt(this.props.formValues.quantity)) ? true : false;
  }//End function

  checkMaxQty = (index) => {
    return (
      this.props.formValues.on_acc_buyer_reduce &&
      JSON.parse(this.props.formValues.on_acc_buyer_reduce) &&
      JSON.parse(this.props.formValues.on_acc_buyer_reduce)[index] &&
      JSON.parse(this.props.formValues.on_acc_buyer_reduce)[index].errorNotAvailable) ? true : false;
  }//End function

  render() {
    const fsh = this.props.sectionHeading;//Form section heading
    const fp = this.props.formProps;
    const data = this.props.data;
    return (
      <React.Fragment>
        <div className={fsh ? "form-section-container" : ""}>
          {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
          {this.props.onAccData.length === 0 ? <Alert message="No item is selected yet!" type="error" style={{ marginBottom: '20px' }} showIcon /> : ''}
          {this.props.onAccData.map((item, index) => {
            return (
              <span key={index}>
                <Row gutter={window.rowGutter}>
                  <Col lg={6} md={12} sm={24} xs={24}>
                    <label>Buyer # {index + 1}</label>
                    <div className="so_buyer_label_sold">{item.ac_name}</div>
                  </Col>
                  <Col lg={6} md={12} sm={24} xs={24}>
                    <AntInput type="select" label="Reduce Type" name={`reduce_type_${index + 1}`} options={data.on_account} filter={true}
                      onChange={(e) => { this.onChangeQuantity(e, '', '', index) }}
                    />
                  </Col>
                  <Col lg={6} md={12} sm={24} xs={24}>
                    {this.checkMaxQty(index) && <span className="field-side-label text-red-imp"><em>Qty: {JSON.parse(this.props.formValues.on_acc_buyer_reduce)[index].errorQty}</em></span>}
                    <AntInput
                      name={`reduce_by_percent_or_quantity_${index + 1}`}
                      type="number"
                      className="hide-arrow number-text-right"
                      step={0}

                      //Disabled on Empty or when quantity is selected
                      disabled={fp && ((!fp.getFieldValue(`reduce_type_${index + 1}`)) || (fp.getFieldValue(`reduce_type_${index + 1}`) === '10'))}
                      onChange={(e) => { this.onChangeQuantity('', e, '', index) }}
                      label={'Percentage (%)'}
                      placeholder={'Please type percentage'}
                    />
                  </Col>
                  <Col lg={6} md={12} sm={24} xs={24}>
                    {this.checkMaxQty(index) && <span className="errorReduceQty"><em>{JSON.parse(this.props.formValues.on_acc_buyer_reduce)[index].errorQtyMsg}</em></span>}
                    <span className="field-side-label"><em>AVW: {Number(item.quantity.toFixed(2))}</em></span>
                    <AntInput
                      name={`reduce_qty_${index + 1}`}
                      type="number"
                      className="hide-arrow number-text-right"
                      step={0}
                      max={item.quantity}

                      disabled={fp && fp.getFieldValue(`reduce_type_${index + 1}`) !== '10'}
                      onChange={(e) => { this.onChangeQuantity('', '', e, index) }}
                      label={fp && fp.getFieldValue(`reduce_type_${index + 1}`) ? 'Quantity' : 'Select On Reduce Type'}
                      placeholder={'Please ' +
                        (fp && fp.getFieldValue(`reduce_type_${index + 1}`) === '9' ? 'type percentage' :
                          (fp && fp.getFieldValue(`reduce_type_${index + 1}`) === '10' ? 'type quantity' : 'select On Reduce Type'))
                      }
                    />
                  </Col>
                </Row>
              </span>
            )
          })}
        </div>
        <div className="reduceQtyTotalContainer">
          <Row gutter={window.rowGutter}>
            <Col lg={6} md={12} sm={24} xs={24}>Total</Col>
            <Col lg={6} md={12} sm={24} xs={24}></Col>
            <Col lg={6} md={12} sm={24} xs={24}>{arraySumByProperty(this.props.formValues.on_acc_buyer_reduce, 'reduceByPercentage', false, true)}%</Col>
            <Col lg={6} md={12} sm={24} xs={24}>{arraySumByProperty(this.props.formValues.on_acc_buyer_reduce, 'reduceQty', false, true)}</Col>
          </Row>
        </div>

        <hr className="hr-1" /><br />
        <div className="flex-sb">
          <Button size="large" type="primary" onClick={() => this.props.back()}><i className="las la-angle-double-left m-r-5 pos-relative top-1" /> Back</Button>
          <div className="flex-m">
            {this.quantityErrorMsg()}
            <Button size="large" type="primary" htmlType="submit" onClick={() => this.props.next()} disabled={!this.reduceQtyEqualToSold()} >Next <i className="las la-angle-double-right m-l-5 pos-relative top-1" /></Button>
          </div>
        </div>
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() {
    let fv = this.props.formValues;
    let hfv = this.props.holdData;
    if (
      this.props.data.id &&
      (fv.ac_ref_id === hfv.ac_ref_id) &&
      (fv.item_ref_id === hfv.item_ref_id) &&
      (fv.variety_ref_id === hfv.variety_ref_id) &&
      (fv.origin_ref_id === hfv.origin_ref_id) &&
      (fv.seller_as_company_ref_id === hfv.seller_as_company_ref_id) &&
      (fv.quantity === hfv.quantity)
    ) {
      this.setForm();
    } else {
      const onAccData = multidimensionalArraySeparateInstance(this.props.onAccData);
      this.setQuantityToBuyersOnLoad(onAccData, onAccData.length, this.props.formValues.quantity);
      this.props.setholdFvToSame({ ...fv });
    }//End if condition
    //}, 10)
  }//End componentDidMount
  componentDidUpdate(prevProps) {
    const onAccData = multidimensionalArraySeparateInstance(this.props.onAccData);
    if ((prevProps.data !== this.props.data)) { this.setQuantityToBuyersOnLoad(onAccData, onAccData.length, this.props.formValues.quantity); }//End if condition
    // if ((prevProps.formValues !== this.props.holdData)) { this.props.setholdFvToSame({...this.props.formValues}); }//End if condition
  }//End componentDidMount
}//End class

export default BuyerOnAccount;