import React, { Component } from 'react';
import { Row, Col, Modal, Button, Alert } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP, GetObjectFromArr } from '../../../../services';
import BuyerForm from '../../../create_accounts_list/forms/buyer';
import MultipleBroker from './1_1_multiple_broker';

import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';

class ItemDetails extends Component {
  constructor(props) {
    super(props);
    this.state = {
      vbm: false,//Visible Add Buyer modal
      gil: false,//Get Item Loader
      gval: false, //Get Variety Loader
      gorl: false, //Get Origin Loader
      gcol: false, //Get Origin Loader,
      goa: false,//Get On Account Loader
      it: [],//Item data got my contract if available,
      vd: [],//Variety data
      or: [],//Origin data
      co: [],//Company data as seller,
      totalAvlQuantity: 0,
    }//End state
  }//End constructor

  getItemByContract = (id, callBack = false) => {
    //When contract is selected or changed then reset all relatid fields
    this.props.formProps.setFieldsValue({ item_ref_id: '', variety_ref_id: '', origin_ref_id: '', quantity: '' });
    if (!this.props.data.singleCompany) { this.props.formProps.setFieldsValue({ seller_as_company_ref_id: '' }); }
    this.setState({ it: [], vd: [], or: [], co: [], totalAvlQuantity: 0 });
    let item_ref_id_hold = this.props.formValues.item_ref_id;
    let quantity_hold = this.props.formValues.quantity;

    this.props.onChangeField('item_ref_id', '');
    this.props.onChangeField('variety_ref_id', '');
    //this.props.onChangeField('origin_ref_id', '');
    //this.props.onChangeField('seller_as_company_ref_id', '');
    //this.props.onChangeField('quantity', '');

    //If there is no id then just ignore ferther execution
    if (!id) { return false; }
    this.setState({ gil: true });

    let data = GetObjectFromArr(id, 'id', this.props.data.contract);
    HTTP('get', '/saleOrder/get/getItemByContract/' + data.id).then(res => {
      //console.log(res);
      this.setState({ gil: false });
      if (!res) return false;
      this.setState({ it: res.data ? res.data : res.single_data.item_single_data }, () => {
        //If it's has single item then set ferther list
        if (res.single_data) {
          this.setListSingleItem(res, 'item');
        } else {
          //If same item id is available in new object then set it (For next and Back Btn) 
          let item_ref_id = GetObjectFromArr(item_ref_id_hold, 'id', res.data).id;
          if (item_ref_id) {
            this.props.onChangeField('item_ref_id', item_ref_id);
            this.props.onChangeField('quantity', quantity_hold);
          }//End if condition
        }//End if condition
        if (callBack) { callBack(); }
      });
    });
  }//End function

  getVarietyByItem = (e, callBack = false) => {
    //When item is selected or changed then reset all relatid fields
    this.props.formProps.setFieldsValue({ variety_ref_id: '', origin_ref_id: '' });
    if (!this.props.data.singleCompany) { this.props.formProps.setFieldsValue({ seller_as_company_ref_id: '' }); }
    this.setState({ vd: [], or: [], co: [], totalAvlQuantity: 0 });

    //If there is no id then just ignore ferther execution
    if (!e) { return false; }
    this.setState({ gval: true });

    let ac_id = this.props.formProps.getFieldValue('ac_ref_id');
    HTTP('get', '/saleOrder/get/getVarietyByItem/itemid/' + e + '/acid/' + ac_id).then(res => {
      //console.log(res);
      this.setState({ gval: false });
      if (!res) return false;
      this.setState({ vd: res.data ? res.data : res.single_data.variety_single_data }, () => {
        //If it's has single item then set ferther list
        if (res.single_data) { this.setListSingleItem(res, 'variety'); }//End if condition
        if (callBack) { callBack(); }
      });
    });
  }//End function

  getOriginByVariety = (e, callBack = false) => {
    //When variety is selected or changed then reset all relatid fields
    this.props.formProps.setFieldsValue({ origin_ref_id: '' });
    if (!this.props.data.singleCompany) { this.props.formProps.setFieldsValue({ seller_as_company_ref_id: '' }); }

    this.setState({ or: [], co: [], totalAvlQuantity: 0 });

    //If there is no id then just ignore ferther execution
    if (!e) { return false; }
    this.setState({ gorl: true });

    let ac_id = this.props.formProps.getFieldValue('ac_ref_id');
    let it_id = this.props.formProps.getFieldValue('item_ref_id') || this.props.formValues.item_ref_id;
    //console.log(ac_id, it_id, e);
    if (!e) { return false };
    HTTP('get', '/saleOrder/get/getOriginByVariety/itemid/' + it_id + '/acid/' + ac_id + '/vrid/' + e).then(res => {
      //console.log(res);
      this.setState({ gorl: false });
      if (!res) return false;
      this.setState({ or: res.data ? res.data : res.single_data.origin_single_data }, () => {
        //If it's has single item then set ferther list
        if (this.state.or.length === 1) {
          this.setListSingleItem(res, 'origin');
        } else if (this.props.formValues.origin_ref_id) {
          this.getCompanyByOrigin(this.props.formValues.origin_ref_id)
        }//End if condition
        if (callBack) { callBack(); }
      });
    });
  }//End function

  getCompanyByOrigin = (e, manualChange = false) => {
    //If there is a single company then get 'on Account' data directly
    if (this.props.data.singleCompany) {
      if (!e) {
        this.setState({ totalAvlQuantity: 0 });
      } else { this.getOnAccountByCompany('1', e); }//End if condition
      return false
    }//End if condition

    //When origin is selected or changed then reset all relatid fields
    this.props.formProps.setFieldsValue({ seller_as_company_ref_id: '' });

    this.setState({ co: [], totalAvlQuantity: 0 });

    //If there is no id then just ignore ferther execution
    if (!e) { return false; }
    this.setState({ gcol: true });

    let ac_id = this.props.formProps.getFieldValue('ac_ref_id');
    let it_id = this.props.formProps.getFieldValue('item_ref_id') || this.props.formValues.item_ref_id;
    let vr_id = this.props.formProps.getFieldValue('variety_ref_id');
    //console.log(ac_id, it_id, vr_id, e);
    HTTP('get', '/saleOrder/get/getCompanyByOribin/itemid/' + it_id + '/acid/' + ac_id + '/vrid/' + vr_id + '/orid/' + e).then(res => {
      //console.log(res);
      this.setState({ gcol: false });
      if (!res) return false;
      this.setState({ co: res.data ? res.data : res.single_data.company_data }, () => {
        this.props.setSellerObj(this.state.co);
        if (manualChange) { this.props.onChangeField('seller_as_company_ref_id', ''); }
        //If it's has single item then set as default and call related on Account data
        if (this.state.co.length === 1) {

          this.props.formProps.setFieldsValue({ seller_as_company_ref_id: this.state.co[0].id });
          this.getOnAccountByCompany(this.state.co[0].id);
          this.props.onChangeField('seller_as_company_ref_id', this.state.co[0].id);

        } else if (this.props.formValues.seller_as_company_ref_id && !manualChange) {

          this.props.formProps.setFieldsValue({ seller_as_company_ref_id: this.props.formValues.seller_as_company_ref_id });
          this.getOnAccountByCompany(this.props.formValues.seller_as_company_ref_id);

        }//End if condition
      });
    });
  }//End function

  getOnAccountByCompany = (e, originId = false, callBack = false) => {
    //(Second params 'originId' is used when this function call in 'getCompanyByOrigin' in single company condition)
    //If there is no id then just ignore ferther execution
    if (!e) { return false; }
    this.setState({ goa: true });
    let ac_id = this.props.formProps.getFieldValue('ac_ref_id');
    let it_id = this.props.formProps.getFieldValue('item_ref_id');
    let vr_id = this.props.formProps.getFieldValue('variety_ref_id');
    let or_id = originId || this.props.formProps.getFieldValue('origin_ref_id');
    if (!or_id) {
      this.props.onChangeField('seller_as_company_ref_id', '');
      this.props.formProps.setFieldsValue({ 'seller_as_company_ref_id': '' });
      this.setState({ goa: false });
      return false;
    }//End if condition
    //console.log(ac_id, it_id, vr_id, or_id, e);
    //console.log(this.props.data.id);
    HTTP('get', '/saleOrder/get/getOnAccountByCompany/itemid/' + it_id + '/acid/' + ac_id + '/vrid/' + vr_id + '/orid/' + or_id + '/coid/' + e.split('=>')[0] + '/brid/' + (e.split('=>')[1] ? e.split('=>')[1] : 'false') + '/soid/' + this.props.data.id).then(res => {
      this.setState({ goa: false });
      if (!res) return false;
      // console.log(res.data);
      this.setState({ totalAvlQuantity: res.data.totalQuantity });
      this.props.updateAccountData(res.data.onAccountList);
      if (callBack) { callBack(); }
    });
  }//End function

  setFormOnLoad = () => {
    let fv = { ...this.props.formValues };
    let fp = this.props.formProps;
    let otherFieldsObj = {
      ac_ref_id: fv.ac_ref_id ? fv.ac_ref_id : '',
      quantity: fv.quantity ? fv.quantity : '',
      buyer_ref_id: fv.buyer_ref_id ? fv.buyer_ref_id : ''
    };
    if (!this.props.data.singleCompany) { otherFieldsObj = { ...otherFieldsObj, seller_as_company_ref_id: fv.seller_as_company_ref_id ? fv.seller_as_company_ref_id : '' }; }//End if condition
    fp.setFieldsValue(otherFieldsObj);
    if (fv.ac_ref_id) {
      this.getItemByContract(fv.ac_ref_id, () => {
        fp.setFieldsValue({ ac_ref_id: fv.ac_ref_id, item_ref_id: fv.item_ref_id });
        setTimeout(() => {
          this.getVarietyByItem(fv.item_ref_id, () => {
            fp.setFieldsValue({ variety_ref_id: fv.variety_ref_id });
            setTimeout(() => {
              this.getOriginByVariety(fv.variety_ref_id, () => {
                fp.setFieldsValue({
                  origin_ref_id: fv.origin_ref_id,
                  seller_as_company_ref_id: fv.seller_as_company_ref_id,
                  buyer_ref_id: fv.buyer_ref_id,
                  quantity: fv.quantity
                });
              });
            }, 40);
          });
        }, 40);
      });
    }//End if condition
  }//End function

  setFormOnLoadWithId = () => {
    this.setState({
      it: this.props.data.item_list_by_contract,//Item data got my contract if available,
      vd: this.props.data.variety_list_by_item,//Variety data
      or: this.props.data.origin_list_by_item,//Origin data
      co: this.props.data.company_list_by_item,//Company data as seller,
      totalAvlQuantity: this.props.data.onAcc_list_by_item.totalQuantity,
    }, () => {
      this.props.updateAccountData(this.props.data.onAcc_list_by_item.onAccountList);
      this.props.setSellerObj(this.state.co);
      this.props.formProps.setFieldsValue({
        ac_ref_id: this.props.formValues.ac_ref_id,
        item_ref_id: this.props.formValues.item_ref_id,
        variety_ref_id: this.props.formValues.variety_ref_id,
        origin_ref_id: this.props.formValues.origin_ref_id,
        seller_as_company_ref_id: this.props.formValues.seller_as_company_ref_id,
        buyer_ref_id: this.props.formValues.buyer_ref_id,
        quantity: this.props.formValues.quantity,
      })
    })//End set State
  }//End function

  setListSingleItem = (res, keyword = false) => {
    //alert(keyword);
    let fv = this.props.formValues;
    let st = this.state;
    this.setState({
      //Set variety, origin
      vd: (res.single_data && res.single_data.variety_single_data) ? res.single_data.variety_single_data : st.vd,
      or: (res.single_data && res.single_data.origin_single_data) ? res.single_data.origin_single_data : st.or,
      co: (res.single_data && res.single_data.company_data) ? res.single_data.company_data : st.co
    }, () => {
      this.props.setSellerObj(st.co);
      //Set Fields value if it has single item in list
      if (st.it.length === 1) {
        this.props.formProps.setFieldsValue({ item_ref_id: st.it[0].id });
        this.props.onChangeField('item_ref_id', st.it[0].id);
      }
      if (st.vd.length === 1) {
        this.props.formProps.setFieldsValue({ variety_ref_id: st.vd[0].id });
        this.props.onChangeField('variety_ref_id', st.vd[0].id);
      }
      if (st.or.length === 1) {
        this.props.formProps.setFieldsValue({ origin_ref_id: st.or[0].id });
        this.props.onChangeField('origin_ref_id', st.or[0].id);
        //If there is single origin and single company then get 'on dccount data'
        if (this.props.data.singleCompany) { this.getOnAccountByCompany('1'); }
      }//End if condition
      //If it got one company on selected item and there is no single company
      if (st.co.length === 1 && !this.props.data.singleCompany) {
        this.props.formProps.setFieldsValue({ seller_as_company_ref_id: st.co[0].id });
        this.props.onChangeField('seller_as_company_ref_id', st.co[0].id);
        this.getOnAccountByCompany(st.co[0].id);
      }//End if condition
      //console.log(st);

      if (keyword === 'item' && st.vd.length < 1) { this.getVarietyByItem(st.it[0].id); }//End if condition
      if (keyword === 'variety' && st.or.length < 1) { this.getOriginByVariety(st.vd[0].id); }//End if condition
      if (keyword === 'origin' && st.co.length < 1) { this.getCompanyByOrigin(st.or[0].id); }//End if condition

      if (fv.item_ref_id && st.vd.length < 1) { this.getVarietyByItem(st.it[0].id); }//End if condition
      if (fv.item_ref_id && fv.variety_ref_id && st.or.length < 1) { this.getOriginByVariety(st.vd[0].id); }//End if condition

    });

  }//End function

  render() {
    const st = this.state;
    const fp = this.props.formProps;
    const data = this.props.data;
    const ocf = this.props.onChangeField;
    const fsh = this.props.sectionHeading;//Form section heading
    const miltiBroker = this.props.miltiBroker;//This is default app setting
    const qtyBtnDis = data.partialReceived && (data.sor_delv_qty > this.props.formValues.quantity);
    const singleCompany = this.props.data.singleCompany;
    const bacl = this.props.stv.st.dst.form.so;//Buyer as company Label and sub label from Default Setting
    const checkQuantityAvail = (fp && fp.getFieldValue('quantity') > st.totalAvlQuantity) ? true : false;
    return (
      <React.Fragment>
        <div className={fsh ? "form-section-container" : ""}>
          {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
          <Row gutter={window.rowGutter}>
            <Col lg={miltiBroker ? (singleCompany ? 18 : 12) : (singleCompany ? 24 : 18)} md={miltiBroker ? (singleCompany ? 12 : 24) : (singleCompany ? 24 : 12)} sm={24} xs={24}>
              <AntInput type="select" label="Account Title" name="ac_ref_id" options={data.contract} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { this.getItemByContract(e); ocf('ac_ref_id', e) }} disabled={data.partialReceived} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              <AntInput type="select" label="Item" name="item_ref_id" options={st.it} setValueLabel={['id', 'item_name']} filter={true} onChange={(e) => { this.getVarietyByItem(e, false, false, true); ocf('item_ref_id', e) }} loading={st.gil} disabled={data.partialReceived || (st.it.length <= 1)} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              <AntInput type="select" label="Variety" name="variety_ref_id" options={st.vd} setValueLabel={['id', 'variety_title']} filter={true} onChange={(e) => { this.getOriginByVariety(e); ocf('variety_ref_id', e) }} loading={st.gval} disabled={data.partialReceived || (st.vd.length <= 1)} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              <AntInput type="select" label="Origin" name="origin_ref_id" options={st.or} setValueLabel={['id', 'origin']} filter={true} onChange={(e) => { this.getCompanyByOrigin(e, true); ocf('origin_ref_id', e) }} loading={st.gorl} disabled={data.partialReceived || (st.or.length <= 1)} />
            </Col>

            {!singleCompany &&
              <Col lg={6} md={12} sm={24} xs={24}>
                <AntInput
                  label={
                    <React.Fragment>
                      {bacl.sellerAsCompanyLabel} <span className='fs-9'>({bacl.sellerAsCompanySubLabel})</span>
                    </React.Fragment>
                  }
                  type="select" name="seller_as_company_ref_id" options={st.co} setValueLabel={['id', 'company_name']} filter={true} loading={st.gcol} onChange={(e) => { this.getOnAccountByCompany(e); ocf('seller_as_company_ref_id', e) }} disabled={data.partialReceived || (st.co.length <= 1)} />
              </Col>
            }
            <Col lg={6} md={12} sm={24} xs={24}>
              {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vbm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Buyer</button>}
              <AntInput type="select" label="Buyer" name="buyer_ref_id" options={data.buyer} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => ocf('buyer_ref_id', e)} disabled={data.partialReceived} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              {/* {!(st.totalAvlQuantity < 1) &&  */}
              {this.props.formValues.ac_ref_id && <span className="field-side-label"><em>AVW: {st.totalAvlQuantity.toFixed(2)}</em></span>}
              <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Soda Quantity" name="quantity" placeholder="e.g. 24000" loading={st.goa} onChange={(e) => ocf('quantity', e)} disabled={st.totalAvlQuantity < 1} />
            </Col>
            {!miltiBroker && <MultipleBroker data={this.props.data} fp={fp} onChange={(e) => ocf('brokery_details', e)} formValues={this.props.formValues} multifields={false} />}
          </Row>
          {miltiBroker &&
            <Row gutter={window.rowGutter} type="flex">
              <MultipleBroker data={this.props.data} fp={fp} onChange={(e) => ocf('brokery_details', e)} formValues={this.props.formValues} multifields={true} updateData={this.props.updateData} subGroupList={data.sub_group_list} />
            </Row>
          }
        </div>

        {/*Add New Buyer Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Buyer"
          visible={st.vbm}
          onOk={() => this.setState({ vbm: false })}
          onCancel={() => this.setState({ vbm: false })}
          footer={[]}
        >
          {st.vbm && <BuyerForm responsive={true} closeModal={(e) => this.setState({ vbm: e })} addBuyerData={(e) => this.props.updateData(e, 'buyer', 'buyer_ref_id')} subGroupList={data.sub_group_list} />}
        </Modal>


        <hr className="hr-1" /><br />
        <div className="flex-r-m">
          {qtyBtnDis && <Alert message="Quantity can not be less then delivered quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
          {checkQuantityAvail && <Alert message="Can not add quantity more then available quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
          <Button size="large" type="primary" htmlType="submit" onClick={() => { this.props.storePost([st.it ? st.it : null]); }}
            disabled={qtyBtnDis || checkQuantityAvail}
          >Next <i className="las la-angle-double-right m-l-5 pos-relative top-1" /></Button>
        </div>
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { (Object.keys(this.props.data).length > 0) && this.setFormOnLoad(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) {
      //console.log(this.props.data)
      if (this.props.data.singleCompany) { this.props.onChangeField('seller_as_company_ref_id', '1'); }
      if (this.props.data.id) {
        //console.log(this.props.data);
        this.setFormOnLoadWithId();
      } else { this.setFormOnLoad(); }
    }//End if condition
  }//End componentDidMount
}//End class

export default connect(StoreGet)(ItemDetails);