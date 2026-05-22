import { useState, useRef, useEffect } from 'react';
import { Row, Col, Modal, Form, Button } from 'antd';
import { HTTP } from '../../services';
import { AntInput } from '../../externalComponents/antd-fields';


const StockTransfer = (pr) => {
  const [PostLoader, setPostLoader] = useState(false);
  const [OtherLoader, setOtherLoader] = useState({});
  const [Data, setData] = useState({});
  const [HoldCurrentStock, setHoldCurrentStock] = useState(0);
  const formRef = useRef(null);

  const getFieldsData = (keyword, refId) => {
    if (!refId) return false;
    let fc = formRef.current;
    let gf = fc.getFieldValue;
    var ids = refId;

    if (keyword === 'lotAll') {
      fc.setFieldsValue({ to_lot_ref_id: '', transfer_stock: '' });
    }//End if condition
    if (keyword === 'lot') {
      fc.setFieldsValue({ from_lot_ref_id: '', from_company_ref_id: '', ac_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '', current_stock: '' });
    }//End if condition
    if (keyword === 'company') {
      ids = gf('from_godown_ref_id') + '=>' + refId;
      fc.setFieldsValue({ from_company_ref_id: '', ac_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '', current_stock: '' });
    }//End if condition
    if (keyword === 'purchase') {
      ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + refId;
      fc.setFieldsValue({ ac_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '', current_stock: '' });
    }//End if condition
    if (keyword === 'item') {
      ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('from_company_ref_id') + '=>' + refId;
      fc.setFieldsValue({ item_ref_id: '', variety_ref_id: '', origin_ref_id: '', current_stock: '' });
    }//End if condition
    if (keyword === 'variety') {
      ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('from_company_ref_id') + '=>' + gf('ac_ref_id') + '=>' + refId;
      fc.setFieldsValue({ variety_ref_id: '', origin_ref_id: '', current_stock: '' });
    }//End if condition
    if (keyword === 'origin') {
      ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('from_company_ref_id') + '=>' + gf('ac_ref_id') + '=>' + gf('item_ref_id') + '=>' + refId;
      fc.setFieldsValue({ origin_ref_id: '', current_stock: '' });
    }//End if condition

    setOtherLoader({ [keyword]: true });
    HTTP('get', `/stockTransfer/get/index/ids/${ids}/keyword/${keyword}`).then(res => {
      setOtherLoader({ [keyword]: false });
      if (!res) { return false; }
      // console.log(res.data);
      setData({ ...Data, ...res.data });

      if (res.data.currentStock) {
        fc.setFieldsValue({ current_stock: res.data.currentStock });
        setHoldCurrentStock(res.data.currentStock);
      }//End if condition

      //@ Set field values if it has one
      let formObj = {};
      let dt = res.data;
      if (dt.fromLotList && dt.fromLotList.length === 1) { formObj['from_lot_ref_id'] = dt.fromLotList[0].value; }
      if (dt.companyList && dt.companyList.length === 1) { formObj['from_company_ref_id'] = dt.companyList[0].value; }
      if (dt.purchaseList && dt.purchaseList.length === 1) { formObj['ac_ref_id'] = dt.purchaseList[0].value; }
      if (dt.itemList && dt.itemList.length === 1) { formObj['item_ref_id'] = dt.itemList[0].value; }
      if (dt.varietyList && dt.varietyList.length === 1) { formObj['variety_ref_id'] = dt.varietyList[0].value; }
      if (dt.originList && dt.originList.length === 1) { formObj['origin_ref_id'] = dt.originList[0].value; }
      fc.setFieldsValue(formObj);

    });
  }//End function

  const stockTransfer = (e) => {
    let lessStock = (HoldCurrentStock - e);
    formRef.current.setFieldsValue({ current_stock: lessStock });
  }//End function

  const disableField = (list) => {
    let res = false;
    if (!list) { res = true; }
    if (!list || (list && list.length <= 1)) { res = true; }
    return res;
  }//End if condition

  const submitForm = (values) => {
    setPostLoader(true);
    HTTP('post', '/stockTransfer/post/index/', values).then(res => {
      setPostLoader(false);
      if (!res) { return false; }
      formRef.current.resetFields();
      // this.setState({ quantity_in: '', quantity_out: '' });
      //Add this new data in Log
      // values.id = res.id;
      // values.quantity_in = values.quantity_in ? values.quantity_in : '-';
      // values.quantity_out = values.quantity_out ? values.quantity_out : '-';
      // values.lot_number = GetObjectFromArr(values.lot_ref_id, 'value', this.state.data.lotList).label;
      // values.godown_name = res.godown_name;
      // values.item_name = GetObjectFromArr(values.item_ref_id, 'value', this.state.data.itemList).label;
      // values.variety_name = GetObjectFromArr(values.variety_ref_id, 'value', this.state.data.varietyList).label;
      // values.origin_name = GetObjectFromArr(values.origin_ref_id, 'value', this.state.data.originList).label;
      // pr.onAdd(values);
    });
  }//End function

  useEffect(() => {
    (pr.show && !Data.godownList) &&
      setTimeout(() => {
        getFieldsData('godown', '0');
      }, 1000);
  }, [pr.show])

  //@ If Lot list has one value the set it as default
  useEffect(() => { if (Data.toLotList && Data.toLotList.length === 1) { formRef.current.setFieldsValue({ to_lot_ref_id: Data.toLotList[0].value }) } }, [Data.toLotList])

  const labelHeadingStyle = {
    border: '1px dashed #c7c7c7',
    textAlign: 'center',
    padding: '5px',
    borderRadius: '5px',
    background: '#fbfbfb',
    marginBottom: '15px'
  }//End styles
  return (
    <Modal
      className="hide-header"
      footer={null}
      open={pr.show}
      onCancel={() => pr.close()}
      width={600}
      maskClosable={false}
      keyboard={false}//Esc button will not work
      destroyOnClose={true}>

      <button type="button" className="hide-header-close-btn btnToLink" onClick={() => pr.close()}><i className="las la-times" /></button>
      <div className="flex-c-m">
        <div className='text-center'>
          <h2 className="m-b--5">Add New Transfer</h2>
          <p className="m-0">Set Transfer from one godown to another or one lot to another.</p>
        </div>
      </div>
      <hr className="m-t-18 m-b-18" />

      <Form layout="vertical" className="form-style-1" ref={formRef} onFinish={submitForm} autoComplete="off">
        <Row gutter={20}>
          <Col lg={12} md={12} sm={12} xs={24}>
            <h3 style={labelHeadingStyle}>Stock Transfer From</h3>
            <AntInput type="select" label="Godown Name" name="from_godown_ref_id" options={Data.godownList} filter={true} onChange={(e) => getFieldsData('lot', e)} loading={OtherLoader['godown']} />
            <AntInput type="select" label="Lot Number" name="from_lot_ref_id" options={Data.fromLotList} filter={true} onChange={(e) => getFieldsData('company', e)} loading={OtherLoader['lot']} disabled={disableField(Data.fromLotList)} />

            <AntInput type="select" label="Company" name="from_company_ref_id" options={Data.companyList} filter={true} onChange={(e) => getFieldsData('purchase', e)} loading={OtherLoader['company']} disabled={disableField(Data.companyList)} />


            <AntInput type="select" label="Purchase Account" name="ac_ref_id" options={Data.purchaseList} filter={true} onChange={(e) => getFieldsData('item', e)} loading={OtherLoader['purchase']} disabled={disableField(Data.purchaseList)} />
            <AntInput type="select" label="Item" name="item_ref_id" options={Data.itemList} filter={true} onChange={(e) => getFieldsData('variety', e)} loading={OtherLoader['item']} disabled={disableField(Data.itemList)} />
            <AntInput type="select" label="Variety" name="variety_ref_id" options={Data.varietyList} filter={true} onChange={(e) => getFieldsData('origin', e)} loading={OtherLoader['variety']} disabled={disableField(Data.varietyList)} />
            <AntInput type="select" label="Origin" name="origin_ref_id" options={Data.originList} filter={true} onChange={(e) => getFieldsData('currentStock', e)} loading={OtherLoader['origin']} disabled={disableField(Data.originList)} />
            <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Current Stock" name="current_stock" placeholder="Current Stock" loading={OtherLoader['currentStock']} disabled={true} />
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <h3 style={labelHeadingStyle}>Stock Transfer To</h3>
            <AntInput type="select" label="Godown Name" name="to_godown_ref_id" options={Data.godownListAll} filter={true} onChange={(e) => getFieldsData('lotAll', e)} loading={OtherLoader['godown']} />
            <AntInput type="select" label="Lot Number" name="to_lot_ref_id" options={Data.toLotList} filter={true} loading={OtherLoader['lotAll']} disabled={disableField(Data.toLotList)} />
            <AntInput type="select" label="Company" name="to_company_ref_id" options={Data.companyListAll} filter={true} onChange={(e) => getFieldsData('purchase', e)} loading={OtherLoader['godown']} disabled={disableField(Data.companyListAll)} />
            <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Transfer Stock" name="transfer_stock" placeholder="Transfer Stock" onChange={(e) => stockTransfer(e)} disabled={formRef.current && !formRef.current.getFieldValue('to_lot_ref_id')} />
          </Col>
        </Row>
        <Button type="primary" htmlType="submit" className="w-full btn_label_space btn_side_by_side" loading={PostLoader}>Transfer Stock</Button>
      </Form>


    </Modal>

  )//End return
}//End function

export default StockTransfer;