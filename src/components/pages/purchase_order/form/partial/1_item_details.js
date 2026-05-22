import React, { Component } from 'react';
import { Row, Col, Modal, Button, Alert } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import ModalAddPurchaseCOA from '../../../mutual/modalAddPurchaseCOA';
import { HTTP, GetObjectFromArr, InsertRowInList, contractItemFieldValueSet } from '../../../../services';
import ItemForm from '../../../create_accounts_list/forms/item';
import VarietyForm from '../../../create_accounts_list/forms/variety';
import OriginForm from '../../../create_accounts_list/forms/origin';
import SellerForm from '../../../create_accounts_list/forms/seller';
import CompanyForm from '../../../companies/form';
import MultipleBroker from './1_1_multiple_broker';

import { connect } from 'react-redux';
import StoreGet from '../../../../../store/get';

class ItemDetails extends Component {
  constructor(props) {
    super(props);
    this.state = {
      vacm: false,//Visible Add Contract Modal
      vaim: false,//Visible Add Item Modal
      vavm: false,//Visible Add Variety Modal
      vcidm: false,//Visible Contract Item Details modal
      vsm: false,//Visible Add Seller modal
      vom: false,//Visible Add Origin modal
      vcabm: false,//Visible Company as Buyer modal
      gil: false,//Get Item Loader
      gval: false, //Get Variety Loader
      vd: null,//Variety data
      itemObj: null,//Item data got my contract if available
      contractHasItem: false,
      dvf: false,//Disable variety field
      dof: false//Disable origin field,
    }//End state
  }//End constructor

  getItemByContract = (id, callBack = false) => {
    let data = GetObjectFromArr(id, 'id', this.props.data.contract);
    if (data.is_item_fields === 'true') {
      this.setState({ gil: true });
      HTTP('get', '/purchaseOrder/get/getItemByContract/' + data.id).then(res => {
        this.setState({ gil: false });
        if (!res) return false;
        //console.log(res.data);
        this.setState({ itemObj: res.data, vd: null, contractHasItem: true, dvf: true, dof: true }, () => {

          //If item list has just one value then select automateclly
          //console.log(res.data);
          if (res.data.item.length === 1) {
            var itemId = res.data.item[0].id;
            this.getVarietyByItem(itemId, false, false, true);
            this.props.onChangeField('item_ref_id', itemId);
            this.props.formProps.setFieldsValue({ item_ref_id: itemId });
          }//End if condition
          //-------------------------------------------------------//

          if (callBack) { callBack(); }
        });
      });
    } else {
      this.setState({ itemObj: {}, contractHasItem: false, dvf: false, dof: false });
    }//End function
    this.props.formProps.setFieldsValue({ item_ref_id: '', variety_ref_id: '', origin_ref_id: '' });
  }//End function

  getVarietyByItem = (id, skipContractItem = false, skipReset = false, skipGetValues = false) => {
    if (!id) { return false };
    if (this.state.contractHasItem && !skipContractItem) { this.getVarietyAndOriginByItem(id, skipGetValues); return false; }
    this.setState({ gval: true });
    HTTP('get', '/purchaseOrder/get/getVarietyByItem/' + id).then(res => {
      this.setState({ gval: false });
      if (!res) return false;
      this.setState({ vd: res.data });
      !skipReset && this.props.formProps.setFieldsValue({ variety_ref_id: '' });
    });
  }//End function

  getVarietyAndOriginByItem = (id, skipGetValues = false) => {
    this.props.formProps.setFieldsValue({ variety_ref_id: '', origin_ref_id: '' });
    let data = contractItemFieldValueSet(id, this.state.itemObj, this.props.data.origin, this.state.vd, this.getVarietyByItem);
    this.setState({ itemObj: data.itemObj, dvf: data.disableVarietyField, dof: data.disableOriginField, vd: data.oldVariety }, () => {
      let obj = {};
      if (skipGetValues) {
        obj = { variety_ref_id: data.varietyFieldValue, origin_ref_id: data.originFieldValue };
      } else {
        obj = {
          variety_ref_id: (data.varietyFieldValue ? data.varietyFieldValue : this.props.formValues.variety_ref_id),
          origin_ref_id: (data.originFieldValue ? data.originFieldValue : this.props.formValues.origin_ref_id)
        }
      }//End if condition
      this.props.formProps.setFieldsValue(obj);
      this.props.onChangeField('variety_ref_id', obj.variety_ref_id);
      this.props.onChangeField('origin_ref_id', obj.origin_ref_id);
    })
  }//End function

  updateVariety = (newData) => {
    let varietyList = this.state.vd ? this.state.vd : (this.state.itemObj ? this.state.itemObj.variety : []);
    varietyList = InsertRowInList(newData, varietyList);
    if (this.state.vd) {
      this.setState({ vd: varietyList });
    } else {
      let itemObj = this.state.itemObj ? this.state.itemObj : {};
      itemObj.variety = varietyList;
      this.setState({ itemObj });
    }//End function
    this.props.formProps.setFieldsValue({ variety_ref_id: newData.id });
    this.props.onChangeField('variety_ref_id', newData.id);
  }//End function

  setFormOnLoad = () => {
    let fv = this.props.formValues;
    let fp = this.props.formProps;
    let otherFieldsObj = {
      ac_ref_id: fv.ac_ref_id ? fv.ac_ref_id : '',
      quantity: fv.quantity,
      seller_ref_id: fv.seller_ref_id ? fv.seller_ref_id : '',
    };
    //If there is buyer_as_company_ref_id field then set it (Field will be show at more then one company)
    if (!this.props.data.singleCompany) { otherFieldsObj = { ...otherFieldsObj, buyer_as_company_ref_id: fv.buyer_as_company_ref_id ? fv.buyer_as_company_ref_id : '' }; }//End if condition

    let itemFieldObj = {
      item_ref_id: fv.item_ref_id ? fv.item_ref_id : '',
      variety_ref_id: fv.variety_ref_id ? fv.variety_ref_id : '',
      origin_ref_id: fv.origin_ref_id ? fv.origin_ref_id : '',
    };
    if ((Object.keys(fv).length > 2) && (this.props.storeGet && this.props.storeGet[0])) {
      //1- has po number and 2- has date
      this.setState({ itemObj: this.props.storeGet[0], contractHasItem: this.props.storeGet[1], vd: this.props.storeGet[2] }, () => {
        fp.setFieldsValue({ ...otherFieldsObj, ...itemFieldObj });
        this.getVarietyByItem(fv.item_ref_id, false, true);
      })
    } else {
      //This is code for if user click on other step without clicking the Next btn and comback then this code will run
      if ((Object.keys(fv).length > 2)) {
        fp.setFieldsValue(otherFieldsObj);
        if (fv.ac_ref_id) {
          let data = GetObjectFromArr(fv.ac_ref_id, 'id', this.props.data.contract);
          if (data.is_item_fields === 'true') {
            this.getItemByContract(
              fv.ac_ref_id,
              () => {
                this.getVarietyByItem(fv.item_ref_id, false, false, true);
                setTimeout(() => { fp.setFieldsValue(itemFieldObj) }, 500);
              }
            );
          } else {
            fp.setFieldsValue(itemFieldObj);
            this.getVarietyByItem(fv.item_ref_id, false, true);
          }
        } else {
          fp.setFieldsValue(itemFieldObj);
          this.getVarietyByItem(fv.item_ref_id, false, true);
        }//End if condition
      }//End if condition
    }//End if condition
  }//End function


  render() {
    const st = this.state;
    const fp = this.props.formProps;
    const data = this.props.data;
    const ocf = this.props.onChangeField;
    const fsh = this.props.sectionHeading;//Form section heading
    const miltiBroker = this.props.miltiBroker;//This is default app setting
    const qtyBtnDis = data.partialReceived && (data.por_rec_qty > this.props.formValues.quantity);
    const singleCompany = this.props.data.singleCompany;
    const bacl = this.props.stv.st.dst.form.po;//Buyer as company Label and sub label from Default Setting
    // console.log(fp);
    return (
      <React.Fragment>
        <div className={fsh ? "form-section-container" : ""}>
          {fsh && <div className="form-section-heading"><p>{this.props.title}</p><p>{this.props.desc}</p><hr /><hr align="left" /><hr align="left" /></div>}
          <Row gutter={window.rowGutter}>
            <Col lg={miltiBroker ? (singleCompany ? 18 : 12) : (singleCompany ? 24 : 18)} md={miltiBroker ? (singleCompany ? 12 : 24) : (singleCompany ? 24 : 12)} sm={24} xs={24}>
              {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vacm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Account</button>}
              <AntInput type="select" label="Account Title" name="ac_ref_id" options={data.contract} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => { this.getItemByContract(e); ocf('ac_ref_id', e) }} disabled={data.partialReceived} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              {(!st.contractHasItem && !data.partialReceived) && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vaim: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Item</button>}
              {st.contractHasItem && <button className="field-side-label info-color-imp" type="button" onClick={() => this.setState({ vcidm: true })}><i className="las la-info-circle add_new_icon"></i> Item(s) Detail</button>}
              <AntInput type="select" label="Item" name="item_ref_id" options={st.itemObj && st.itemObj.item ? st.itemObj.item : data.item} setValueLabel={['id', 'item_name']} filter={true} onChange={(e) => { this.getVarietyByItem(e, false, false, true); ocf('item_ref_id', e) }} loading={st.gil} disabled={data.partialReceived} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              {(((!st.contractHasItem && fp && fp.getFieldValue('item_ref_id')) ||
                (st.contractHasItem && fp && fp.getFieldValue('item_ref_id') && !st.dvf))
                && !data.partialReceived)
                && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vavm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Variety</button>}
              <AntInput type="select" label="Variety" name="variety_ref_id" options={st.vd ? st.vd : (st.itemObj ? st.itemObj.variety : {})} setValueLabel={['id', 'variety_title']} filter={true} loading={st.gval || st.gil} onChange={(e) => ocf('variety_ref_id', e)} disabled={data.partialReceived || st.dvf} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              {(((!st.contractHasItem) ||
                (st.contractHasItem && !st.dof)) && !data.partialReceived)
                && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vom: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Origin</button>}
              <AntInput type="select" label="Origin" name="origin_ref_id" options={st.itemObj && st.itemObj.origin ? st.itemObj.origin : data.origin} setValueLabel={['id', 'origin']} filter={true} loading={st.gil} onChange={(e) => ocf('origin_ref_id', e)} disabled={data.partialReceived || st.dof} />
            </Col>
            <Col lg={6} md={12} sm={24} xs={24}>
              {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vsm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Seller</button>}
              <AntInput type="select" label="Seller" name="seller_ref_id" options={data.seller} setValueLabel={['id', 'ac_name']} filter={true} onChange={(e) => ocf('seller_ref_id', e)} disabled={data.partialReceived} />
            </Col>

            {!singleCompany &&
              <Col lg={6} md={12} sm={24} xs={24}>
                {!data.partialReceived && <button className="field-side-label-btn" type="button" onClick={() => this.setState({ vcabm: true })}><i className="las la-plus-circle add_new_icon"></i> Add New Buyer</button>}
                <AntInput type="select"
                  //label={`${bacl.buyerAsCompanyLabel} <span className='fs-9'>(${bacl.buyerAsCompanySubLabel})</span>`} 
                  label={
                    <React.Fragment>
                      {bacl.buyerAsCompanyLabel} &nbsp;<span className='fs-9'>({bacl.buyerAsCompanySubLabel})</span>
                    </React.Fragment>
                  }
                  name="buyer_as_company_ref_id" options={data.buyer_as_company} setValueLabel={['id', 'company_name']} filter={true} onChange={(e) => ocf('buyer_as_company_ref_id', e)} disabled={data.partialReceived} />
              </Col>
            }

            <Col lg={6} md={12} sm={24} xs={24}>
              <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Soda Quantity" name="quantity" placeholder="e.g. 24000" onChange={(e) => ocf('quantity', e)} disabled={data.partialReceived} />
            </Col>
            {!miltiBroker && <MultipleBroker data={this.props.data} fp={fp} onChange={(e) => ocf('brokery_details', e)} formValues={this.props.formValues} multifields={false} />}
          </Row>
          {miltiBroker &&
            <Row gutter={window.rowGutter} type="flex">
              <MultipleBroker data={this.props.data} fp={fp} onChange={(e) => ocf('brokery_details', e)} formValues={this.props.formValues} multifields={true} updateData={this.props.updateData} subGroupList={data.sub_group_list} />
            </Row>
          }
        </div>


        {/*Add New Account Title (Contract) Modal*/}
        <ModalAddPurchaseCOA visible={st.vacm} onCancel={() => this.setState({ vacm: false })} addItemData={(e) => this.props.updateData(e, 'contract', 'ac_ref_id')} />
        {/*Add New Item Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Item"
          visible={st.vaim}
          onOk={() => this.setState({ vaim: false })}
          onCancel={() => this.setState({ vaim: false })}
          footer={[]}
        >
          <ItemForm responsive={true} closeModal={(e) => this.setState({ vaim: e })} addItemData={(e) => this.props.updateData(e, 'item', 'item_ref_id')} />
        </Modal>

        {/*Add New Variety Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Variety"
          visible={st.vavm}
          onOk={() => this.setState({ vavm: false })}
          onCancel={() => this.setState({ vavm: false })}
          footer={[]}
        >
          {st.vavm && <VarietyForm responsive={true} itemValueFixed={fp && fp.getFieldValue('item_ref_id') && fp.getFieldValue('item_ref_id').split('%')[0]} closeModal={(e) => this.setState({ vavm: e })} addVarietyData={(e) => this.updateVariety(e)} />}
        </Modal>

        {/*Add New Company as Buyer Modal*/}
        <Modal
          width={991}
          className="hide-footer edit-company-modal"
          maskClosable={false}
          title="Add New Buyer (Company)"
          visible={st.vcabm}
          onOk={() => this.setState({ vcabm: false })}
          onCancel={() => this.setState({ vcabm: false })}
          footer={[]}
        >
          {st.vcabm && <CompanyForm responsive={true} closeModal={(e) => this.setState({ vcabm: e })} addCompanyData={(e) => this.props.updateData(e, 'buyer_as_company', 'buyer_as_company_ref_id')} />}
        </Modal>

        {/*Add New Seller Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Seller"
          visible={st.vsm}
          onOk={() => this.setState({ vsm: false })}
          onCancel={() => this.setState({ vsm: false })}
          footer={[]}
        >
          {st.vsm && <SellerForm
            responsive={true} closeModal={(e) => this.setState({ vsm: e })} addSellerData={(e) => this.props.updateData(e, 'seller', 'seller_ref_id')} subGroupList={data.sub_group_list}
          />}
        </Modal>

        {/*Add New Origin Modal*/}
        <Modal
          className="hide-footer"
          maskClosable={false}
          title="Add New Origin"
          visible={st.vom}
          onOk={() => this.setState({ vom: false })}
          onCancel={() => this.setState({ vom: false })}
          footer={[]}
        >
          {st.vom && <OriginForm responsive={true} closeModal={(e) => this.setState({ vom: e })} addOriginData={(e) => this.props.updateData(e, 'origin', 'origin_ref_id')} />}
        </Modal>

        {/*View Contract Item(s) Detail Modal*/}
        <Modal
          width={700}
          className="hide-footer"
          maskClosable={false}
          title="Contract Item Details"
          visible={st.vcidm}
          onOk={() => this.setState({ vcidm: false })}
          onCancel={() => this.setState({ vcidm: false })}
          footer={[]}
        >
          <div className="contract_item_details_modal">
            <Row className="heading">
              <Col lg={8} md={8} sm={24} xs={24}>Item</Col>
              <Col lg={8} md={8} sm={24} xs={24}>Variety</Col>
              <Col lg={8} md={8} sm={24} xs={24}>Origin</Col>
            </Row>
            {st.itemObj && st.itemObj.item && st.itemObj.item.map((item, i) => {
              return (
                <Row key={item.key}>
                  <Col lg={8} md={8} sm={24} xs={24}><span className="mob-label">Item:</span>{item.item_name}</Col>
                  <Col lg={8} md={8} sm={24} xs={24}><span className="mob-label">Variety:</span>{st.itemObj.variety[i].variety_title}</Col>
                  <Col lg={8} md={8} sm={24} xs={24}><span className="mob-label">Origin:</span>{st.itemObj.origin_hold[i].origin}</Col>
                </Row>
              )
            })}
          </div>
        </Modal>

        <hr className="hr-1" /><br />
        <div className="flex-r-m">
          {qtyBtnDis && <Alert message="Quantity can not be less then received quantity" type="info" style={{ marginRight: '10px' }} showIcon />}
          <Button size="large" type="primary" htmlType="submit" onClick={() => this.props.storePost([st.itemObj ? st.itemObj : null, st.contractHasItem, st.vd])}
            disabled={data.partialReceived && (data.por_rec_qty > this.props.formValues.quantity)}
          >Next <i className="las la-angle-double-right m-l-5 pos-relative top-1" /></Button>
        </div>
      </React.Fragment>
    );//End return
  }//End render

  componentDidMount() { (Object.keys(this.props.data).length > 0) && this.setFormOnLoad(); }//End componentDidMount
  componentDidUpdate(prevProps) {
    if ((prevProps.data !== this.props.data)) {
      if (this.props.data.singleCompany) { this.props.onChangeField('buyer_as_company_ref_id', this.props.data.buyer_as_company[0].id); }
      this.setFormOnLoad();
    }//End if condition
  }//End componentDidMount
}//End class

export default connect(StoreGet)(ItemDetails);