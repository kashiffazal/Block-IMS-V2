import React, { Component } from 'react';
import { Form, Radio, Row, Col, Button, Modal } from 'antd';
import { HTTP, GetObjectFromArr } from '../../services';
import { AntInput } from '../../externalComponents/antd-fields';

class StockAdjustmentForm extends Component {
  state = {
    getLoader: false,
    postLoader: false,
    variationLoader: {},
    data: {
      lotList: [],
      itemList: [],
      varietyList: [],
      originList: [],
      godownList: [],
      purchaseList: [],
      poList: [],
      comList: []
    },
    listData: [],
    type: 'lot',
    quantity_in: '',
    quantity_out: '',
  }//End state
  formRef = React.createRef();

  getFormData = (type) => {
    this.formRef.current && this.formRef.current.resetFields();
    this.setState({ getLoader: true, type: type, data: { ...this.state.data, lotList: [], itemList: [], varietyList: [], originList: [], godownList: [], purchaseList: [], poList: [], comList: [] } });
    HTTP('get', '/stockAdjustment/get/index/' + type).then(res => {
      this.setState({ getLoader: false });
      if (!res) { return false; }
      this.setState({ data: { ...this.state.data, ...res.data }, listData: res.listData });
    });
  }//End function

  getDataByVariation = (id, variation, resetLabel = false, holdListName = false) => {
    if (!id) { return false; }
    let variationLoader = this.state.variationLoader;
    variationLoader[variation] = true;
    //Set Hold List
    var holdListVal = '';
    if (holdListName) { holdListVal = this.state.data[holdListName]; }//End if condition
    this.setState({ variationLoader });
    HTTP('get', '/stockAdjustment/get/getDataByVariation/id/' + id + '/variation/' + variation + '/type/' + this.state.type).then(res => {
      variationLoader[variation] = false;
      this.setState({ variationLoader });
      if (!res) { return false; }
      resetLabel && this.resetFields(resetLabel);
      this.setState({ data: { ...this.state.data, ...res.data } }, () => {
        if (holdListName) {
          var list = { ...this.state.data };
          list[holdListName] = holdListVal;
          this.setState({ data: list });
        }//End if condition
        // console.log(resetLabel, variation);
        // console.log(res.data);
        let dt = this.state.data;
        //Set Fields if it has single value in dropdown
        if (dt.lotList.length === 1) { this.formRef.current.setFieldsValue({ lot_ref_id: dt.lotList[0].value }); }//End if condition
        if (dt.itemList.length === 1) { this.formRef.current.setFieldsValue({ item_ref_id: dt.itemList[0].value }); }//End if condition
        if (dt.varietyList.length === 1) { this.formRef.current.setFieldsValue({ variety_ref_id: dt.varietyList[0].value }); }//End if condition
        if (dt.originList.length === 1) { this.formRef.current.setFieldsValue({ origin_ref_id: dt.originList[0].value }); }//End if condition
        if (dt.purchaseList.length === 1) { this.formRef.current.setFieldsValue({ ac_ref_id: dt.purchaseList[0].value }); }//End if condition
        if (dt.poList.length === 1) { this.formRef.current.setFieldsValue({ po_ref_id: dt.poList[0].value }); }//End if condition
        if (dt.comList.length === 1) { this.formRef.current.setFieldsValue({ company_ref_id: dt.comList[0].value }); }//End if condition
      });
    });
  }//End function

  resetFields = (field) => {
    if (field === 'lot') {
      if (this.state.type === 'purchase') {
        this.resetFieldFun(['lot_ref_id', 'ac_ref_id'], ['lotList', 'purchaseList']);
      } else if (this.state.type === 'po') {
        this.resetFieldFun(['lot_ref_id', 'po_ref_id'], ['lotList', 'poList']);
      } else if (this.state.type === 'godown') {
        this.resetFieldFun(['lot_ref_id', 'godown_ref_id'], ['lotList', 'godownList']);
      } else {
        this.resetFieldFun(['lot_ref_id'], ['lotList']);
      }//End if condition
    }//End if condition
    if (field === 'item') {
      if (this.state.type === 'purchase') {
        this.resetFieldFun(['ac_ref_id', 'lot_ref_id', 'item_ref_id'], ['purchaseList', 'lotList', 'itemList']);
      } else if (this.state.type === 'po') {
        this.resetFieldFun(['po_ref_id', 'lot_ref_id', 'item_ref_id'], ['poList', 'lotList', 'itemList']);
      } else if (this.state.type === 'godown') {
        this.resetFieldFun(['godown_ref_id', 'lot_ref_id', 'item_ref_id'], ['godownList', 'lotList', 'itemList']);
      } else {
        this.resetFieldFun(['lot_ref_id', 'item_ref_id'], ['lotList', 'itemList']);
      }//End if condition
    }//End if condition
    if (field === 'variety') {
      if (this.state.type === 'purchase') {
        this.resetFieldFun(['ac_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id'], ['purchaseList', 'lotList', 'itemList', 'varietyList']);
      } else if (this.state.type === 'po') {
        this.resetFieldFun(['po_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id'], ['poList', 'lotList', 'itemList', 'varietyList']);
      } else if (this.state.type === 'godown') {
        this.resetFieldFun(['godown_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id'], ['godownList', 'lotList', 'itemList', 'varietyList']);
      } else {
        this.resetFieldFun(['lot_ref_id', 'item_ref_id', 'variety_ref_id'], ['lotList', 'itemList', 'varietyList']);
      }//End if condition      
    }//End if condition
    if (field === 'origin') {
      if (this.state.type === 'purchase') {
        this.resetFieldFun(['ac_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id'], ['purchaseList', 'lotList', 'itemList', 'varietyList', 'originList']);
      } else if (this.state.type === 'po') {
        this.resetFieldFun(['po_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id'], ['poList', 'lotList', 'itemList', 'varietyList', 'originList']);
      } else if (this.state.type === 'godown') {
        this.resetFieldFun(['godown_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id'], ['godownList', 'lotList', 'itemList', 'varietyList', 'originList']);
      } else {
        this.resetFieldFun(['lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id'], ['lotList', 'itemList', 'varietyList', 'originList']);
      }//End if condition
    }//End if condition
    if (field === 'purchase') {
      if (this.state.type === 'item') {
        this.resetFieldFun(['item_ref_id', 'variety_ref_id', 'origin_ref_id', 'ac_ref_id'], ['itemList', 'varietyList', 'originList', 'purchaseList']);
      } else if (this.state.type === 'po') {
        this.resetFieldFun(['po_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id', 'ac_ref_id'], ['poList', 'lotList', 'itemList', 'varietyList', 'originList', 'purchaseList']);
      } else if (this.state.type === 'godown') {
        this.resetFieldFun(['godown_ref_id', 'lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id', 'ac_ref_id'], ['godownList', 'lotList', 'itemList', 'varietyList', 'originList', 'purchaseList']);
      } else {
        this.resetFieldFun(['lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id', 'ac_ref_id'], ['lotList', 'itemList', 'varietyList', 'originList', 'purchaseList']);
      }//End if condition
    }//End if condition
    if (field === 'po') {
      this.resetFieldFun(['lot_ref_id', 'item_ref_id', 'variety_ref_id', 'origin_ref_id', 'ac_ref_id', 'po_ref_id'], ['lotList', 'itemList', 'varietyList', 'originList', 'purchaseList', 'poList']);
    }//End if condition
    if (field === 'typeLot') {
      this.resetFieldFun(['lot_ref_id'], ['lotList']);
    }//End if condition
    if (field === 'typeGodown') {
      this.resetFieldFun(['godown_ref_id'], ['godownList']);
    }//End if condition
    if (field === 'typePurchase') {
      this.resetFieldFun(['ac_ref_id'], ['purchaseList']);
    }//End if condition
    if (field === 'typePO') {
      this.resetFieldFun(['po_ref_id'], ['poList']);
    }//End if condition
    if (field === 'typeItem') {
      this.resetFieldFun(['item_ref_id'], ['itemList']);
    }//End if condition
  }//End function

  resetFieldFun = (skipFormVel, skipList) => {
    let formObj = {};
    let listObj = {};
    let currentVal = this.formRef.current.getFieldsValue(true);
    Object.keys(currentVal).forEach(item => {
      var found = skipFormVel.find(e => e === item);
      formObj[item] = found ? currentVal[item] : '';
    });
    Object.keys(this.state.data).forEach((item, i) => {
      var found = skipList.find(e => e === item);
      listObj[item] = found ? this.state.data[item] : [];
    });
    // console.log(this.formRef.current.getFieldsValue(true));
    // this.formRef.current.resetFields();
    // console.log(formObj);
    // console.log(listObj);
    this.formRef.current.setFieldsValue(formObj);
    this.setState({ data: listObj });
  }//End function

  submitForm = (values) => {
    values.adjustmentType = this.state.type;
    this.setState({ postLoader: true });
    HTTP('post', '/stockAdjustment/post/index/', values).then(res => {
      this.setState({ postLoader: false });
      if (!res) { return false; }
      this.formRef.current.resetFields();
      this.setState({ quantity_in: '', quantity_out: '' });
      //Add this new data in Log
      values.id = res.id;
      values.quantity_in = values.quantity_in ? values.quantity_in : '-';
      values.quantity_out = values.quantity_out ? values.quantity_out : '-';
      values.lot_number = GetObjectFromArr(values.lot_ref_id, 'value', this.state.data.lotList).label;
      values.godown_name = res.godown_name;
      values.item_name = GetObjectFromArr(values.item_ref_id, 'value', this.state.data.itemList).label;
      values.variety_name = GetObjectFromArr(values.variety_ref_id, 'value', this.state.data.varietyList).label;
      values.origin_name = GetObjectFromArr(values.origin_ref_id, 'value', this.state.data.originList).label;
      this.props.onAdd(values);
    });
  }//End function

  render() {
    const st = this.state;
    const pr = this.props;
    const gfv = this.formRef.current && this.formRef.current.getFieldValue;
    const extType = (st.type === 'godown' || st.type === 'purchase' || st.type === 'po');
    const gdType = (st.type === 'godown');
    const puType = (st.type === 'purchase');
    const poType = (st.type === 'po');
    const itType = (st.type === 'item');
    return (
      <Modal
        className="hide-header"
        footer={null}
        visible={pr.show}
        onCancel={() => pr.close()}
        width={1200}
        maskClosable={false}
        keyboard={false}//Esc button will not work
        destroyOnClose={true}>
        <button type="button" className="hide-header-close-btn btnToLink" onClick={() => pr.close()}><i className="las la-times" /></button>

        <div className="flex-sb-m">
          <div className="w-55-per">
            <h2 className="m-b--5">Add New Adjustment</h2>
            <p className="m-0">Set Increase / Decrease your stock by Lot, Godown, Purchase Account, PO Number or Item.</p>
          </div>
          <div className="w-45-per text-right">
            {(st.type) &&
              <Radio.Group
                options={[
                  { label: <span><i className="las la-dolly fs-17 pos-relative top-1" /> Lot</span>, value: 'lot' },
                  { label: <span><i className="las la-warehouse fs-17 pos-relative top-1" /> Godown</span>, value: 'godown' },
                  { label: <span><i className="las la-cart-plus fs-17 pos-relative top-1" /> Purchase A/C</span>, value: 'purchase' },
                  { label: <span><i className="las la-file-medical fs-17 pos-relative top-1" /> PO</span>, value: 'po' },
                  { label: <span><i className="las la-cubes fs-17 pos-relative top-1" /> Item</span>, value: 'item' }]}
                onChange={(e) => this.getFormData(e.target.value)}
                defaultValue={st.type}
                optionType="button"
                buttonStyle="solid"
              />
            }
          </div>
        </div>
        <hr className="m-t-18 m-b-18" />
        <Form layout="vertical" className="form-style-1" ref={this.formRef} onFinish={this.submitForm} autoComplete="off">
          <Row gutter={window.rowGutter}>
            <Col lg={gdType ? 8 : (poType ? 8 : (itType ? 8 : 12))} md={4} sm={7} xs={24}>
              {st.type === 'lot' && <AntInput type="select" label="Lot Number" name="lot_ref_id" options={st.data.lotList} filter={true} onChange={(e) => this.getDataByVariation(e, 'itemByLot', 'typeLot')} />}
              {st.type === 'godown' && <AntInput type="select" label="Godown" name="godown_ref_id" options={st.data.godownList} filter={true} onChange={(e) => this.getDataByVariation(e, 'lotByGodown', 'typeGodown')} />}
              {st.type === 'purchase' && <AntInput type="select" label="Purchase Account" name="ac_ref_id" options={st.data.purchaseList} filter={true} onChange={(e) => this.getDataByVariation(e, 'lotByPurchase', 'typePurchase')} />}
              {st.type === 'po' && <AntInput type="select" label="PO Number" name="po_ref_id" options={st.data.poList} filter={true} onChange={(e) => this.getDataByVariation(e, 'lotByPOType', 'typePO')} />}
              {st.type === 'item' && <AntInput type="select" label="Item" name="item_ref_id" options={st.data.itemList} filter={true} onChange={(e) => this.getDataByVariation('=>' + e, 'varietyByItemTypeItem', 'typeItem')} />}
            </Col>
            {extType &&
              <Col lg={puType ? 8 : 4} md={4} sm={7} xs={24}>
                <AntInput type="select" label="Lot Number" name="lot_ref_id" options={st.data.lotList} filter={true} onChange={(e) => this.getDataByVariation(e, 'itemByLot', 'lot', (puType ? 'purchaseList' : (poType ? 'poList' : false)))} loading={st.variationLoader['lotByGodown'] || st.variationLoader['lotByPO']} disabled={st.data.lotList.length <= 1} />
              </Col>
            }
            {st.type !== 'item' &&
              <Col lg={4} md={4} sm={7} xs={24}>
                <AntInput type="select" label="Item" name="item_ref_id" options={st.data.itemList} filter={true} onChange={(e) => {
                  var allVar = gfv('lot_ref_id') + '=>' + e;
                  this.getDataByVariation(allVar, 'varietyByItem', 'item', (puType ? 'purchaseList' : (poType ? 'poList' : false)))
                }} loading={st.variationLoader['itemByLot']} disabled={st.data.itemList.length <= 1} />
              </Col>
            }
            <Col lg={4} md={4} sm={7} xs={24}>
              <AntInput type="select" label="Variety" name="variety_ref_id" options={st.data.varietyList} filter={true} onChange={(e) => {
                var allVar = gfv('lot_ref_id') + '=>' + gfv('item_ref_id') + '=>' + e;
                this.getDataByVariation(allVar, 'originByVariety', 'variety', (puType ? 'purchaseList' : (poType ? 'poList' : false)))
              }} loading={st.variationLoader['varietyByItem'] || st.variationLoader['varietyByItemTypeItem']} disabled={st.data.varietyList.length <= 1} />
            </Col>
            <Col lg={4} md={4} sm={7} xs={24}>
              <AntInput type="select" label="Origin" name="origin_ref_id" options={st.data.originList} filter={true} loading={st.variationLoader['originByVariety']} onChange={(e) => {
                var allVar = (gfv('lot_ref_id') + '=>' + gfv('item_ref_id') + '=>' + gfv('variety_ref_id') + '=>' + e);
                this.getDataByVariation(allVar, 'purchaseByOrigin', 'origin', (puType ? 'purchaseList' : (poType ? 'poList' : false)));
              }} disabled={st.data.originList.length <= 1} />
            </Col>

            {st.type !== 'purchase' &&
              <Col lg={poType ? 12 : 8} md={4} sm={7} xs={24}>
                <AntInput type="select" label="Purchase Account" name="ac_ref_id" options={st.data.purchaseList} filter={true} loading={st.variationLoader['purchaseByOrigin']} onChange={(e) => {
                  var allVar = ((st.type === 'item' ? '' : gfv('lot_ref_id')) + '=>' + gfv('item_ref_id') + '=>' + gfv('variety_ref_id') + '=>' + gfv('origin_ref_id') + '=>' + e);
                  this.getDataByVariation(allVar, 'poByPurchase', 'purchase', (poType ? 'poList' : false))
                }} disabled={st.data.purchaseList.length <= 1} />
              </Col>
            }
            {st.type !== 'po' &&
              <Col lg={itType ? 8 : 4} md={4} sm={7} xs={24}>
                {(st.data.poList && st.data.poList.length) > 0 ?

                  <AntInput type="select" label="PO Number" name="po_ref_id" options={st.data.poList} filter={true} loading={st.variationLoader['poByItemDetails']} onChange={(e) => {
                    if (st.type === 'item') {
                      var allVar = (gfv('item_ref_id') + '=>' + gfv('variety_ref_id') + '=>' + gfv('origin_ref_id') + '=>' + gfv('ac_ref_id') + '=>' + e);
                      this.getDataByVariation(allVar, 'lotByPO', 'po')
                    }//End if condition
                  }} disabled={st.data.poList.length <= 1} />

                  :

                  <AntInput type="select" label="Company" name="company_ref_id" options={st.data.comList} filter={true} loading={st.variationLoader['poByItemDetails']}
                    // onChange={(e) => {
                    //   if (st.type === 'item') {
                    //     var allVar = (gfv('item_ref_id') + '=>' + gfv('variety_ref_id') + '=>' + gfv('origin_ref_id') + '=>' + gfv('ac_ref_id') + '=>' + e);
                    //     this.getDataByVariation(allVar, 'lotByPO', 'po')
                    //   }//End if condition
                    // }}
                    disabled={st.data.comList.length <= 1} />

                }
              </Col>
            }
            {(st.type === 'item') &&
              <Col lg={4} md={4} sm={7} xs={24}>
                <AntInput type="select" label="Lot Number" name="lot_ref_id" options={st.data.lotList} filter={true} loading={st.variationLoader['lotByPO']} disabled={st.data.lotList.length <= 1} />
              </Col>
            }
            <Col lg={4} md={4} sm={7} xs={24}>
              <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Increment (+)" name="quantity_in" placeholder="Add Quantity" onChange={(e) => this.setState({ quantity_in: e })} disabled={st.quantity_out} noRequired={st.quantity_out} />
            </Col>
            <Col lg={4} md={4} sm={7} xs={24}>
              <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Decrement (-)" name="quantity_out" placeholder="Less Quantity" onChange={(e) => this.setState({ quantity_out: e })} disabled={st.quantity_in} noRequired={st.quantity_in} />
            </Col>
            <Col lg={4} md={4} sm={7} xs={24}>
              <Button type="primary" htmlType="submit" className="w-full btn_label_space btn_side_by_side">Set Adjustment</Button>
            </Col>
          </Row>
        </Form>

      </Modal>
    )//End Return statement
  }//End Render
  componentDidMount() {
    this.getFormData(this.state.type);
  }//End componentDidMount
}//End class

export default StockAdjustmentForm;
