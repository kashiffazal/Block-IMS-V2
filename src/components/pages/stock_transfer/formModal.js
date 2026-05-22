import { useState, useRef, useEffect } from 'react';
import { Row, Col, Modal, Form, Button } from 'antd';
import { ExclamationCircleOutlined } from '@ant-design/icons';
import { HTTP } from '../../services';
import { AntInput } from '../../externalComponents/antd-fields';
import ModalGeneral from '../mutual/modalGeneral';

const StockTransfer = (pr) => {
  const [PostLoader, setPostLoader] = useState(false);
  const [OtherLoader, setOtherLoader] = useState({});
  const [Data, setData] = useState({});
  const [HoldCurrentStock, setHoldCurrentStock] = useState(0);
  const [HeaderCurrentStock, setHeaderCurrentStock] = useState(null);
  const [ConfirmSubmit, setConfirmSubmit] = useState(false);
  const formRef = useRef(null);

  const getFieldsData = (keyword, refId) => {
    if (!refId) return false;
    let fc = formRef.current;
    let gf = fc.getFieldValue;
    var ids = refId;

    if (keyword === 'lotAll') { fc.setFieldsValue({ to_lot_ref_id: '', transfer_stock: '' }); }//End if condition
    if (keyword === 'lot') { fc.setFieldsValue({ from_lot_ref_id: '', ac_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '' }); }//End if condition
    if (keyword === 'purchase') { ids = gf('from_godown_ref_id') + '=>' + refId; fc.setFieldsValue({ ac_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '' }); }//End if condition
    if (keyword === 'item') { ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + refId; fc.setFieldsValue({ item_ref_id: '', variety_ref_id: '', origin_ref_id: '' }); }//End if condition
    if (keyword === 'variety') { ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('ac_ref_id') + '=>' + refId; fc.setFieldsValue({ variety_ref_id: '', origin_ref_id: '' }); }//End if condition
    if (keyword === 'origin') { ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('ac_ref_id') + '=>' + gf('item_ref_id') + '=>' + refId; fc.setFieldsValue({ origin_ref_id: '' }); }//End if condition
    // if (keyword === 'po') { ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('ac_ref_id') + '=>' + gf('item_ref_id') + '=>' + gf('variety_ref_id') + '=>' + refId; fc.setFieldsValue({ po_ref_id: '' }); }//End if condition
    if (keyword === 'currentStock') { ids = gf('from_godown_ref_id') + '=>' + gf('from_lot_ref_id') + '=>' + gf('ac_ref_id') + '=>' + gf('item_ref_id') + '=>' + gf('variety_ref_id') + '=>' + gf('origin_ref_id') + '=>' + refId; }//End if condition

    // setHoldCurrentStock(0);
    // setHeaderCurrentStock(null);
    setOtherLoader({ [keyword]: true });
    HTTP('get', `/stockTransfer/get/index/ids/${ids}/keyword/${keyword}`).then(res => {
      setOtherLoader({ [keyword]: false });
      if (!res) { return false; }
      // console.log(res.data);
      setData({ ...Data, ...res.data });

      if (res.data.currentStock) {
        setHoldCurrentStock(res.data.currentStock);
        setHeaderCurrentStock(res.data.currentStock);
      }//End if condition

      //@ Set field values if it has one
      let formObj = {};
      let dt = res.data;
      if (dt.fromLotList && dt.fromLotList.length === 1) { formObj['from_lot_ref_id'] = dt.fromLotList[0].value; }
      if (dt.purchaseList && dt.purchaseList.length === 1) { formObj['ac_ref_id'] = dt.purchaseList[0].value; }
      if (dt.itemList && dt.itemList.length === 1) { formObj['item_ref_id'] = dt.itemList[0].value; }
      if (dt.varietyList && dt.varietyList.length === 1) { formObj['variety_ref_id'] = dt.varietyList[0].value; }
      if (dt.originList && dt.originList.length === 1) { formObj['origin_ref_id'] = dt.originList[0].value; }
      if (dt.poList && dt.poList.length === 1) { formObj['po_ref_id'] = dt.poList[0].value; }
      if (dt.companyList && dt.companyList.length === 1) { formObj['from_company_ref_id'] = dt.companyList[0].value; }
      fc.setFieldsValue(formObj);

    });
  }//End function

  const stockTransfer = (e) => {
    let lessStock = (HoldCurrentStock - e);
    // formRef.current.setFieldsValue({ current_stock: lessStock });
    setHeaderCurrentStock(lessStock);
  }//End function

  const disableField = (list) => {
    let res = false;
    if (!list) { res = true; }
    if (!list || (list && list.length <= 1)) { res = true; }
    return res;
  }//End if condition


  const confirmSubmit = (values) => {

    if (HeaderCurrentStock < 0) {
      Modal.info({
        title: 'Stock Transfer Exceeds Available Quantity',
        content: 'The requested transfer amount exceeds the available stock. Please review your entries and try again.',
        onOk() { },
      });
      return false;
    }//End if condition


    if (!ConfirmSubmit) {
      setConfirmSubmit(true);
      Modal.confirm({
        title: 'Confirm the Stock Transfer',
        icon: <ExclamationCircleOutlined />,
        content: 'Once submitted, this transfer cannot be reverted, edited, or deleted. Please double-check your transfer request before submitting.',
        onOk() { submitForm(values); },
        okText: 'Confirm Submit',
        onCancel() { setConfirmSubmit(false); },
      });
    }//End if condition





  }//End function




  const submitForm = (values) => {
    // alert('Submit');
    // setConfirmSubmit(false);
    // closeModal();
    // return false;

    setPostLoader(true);
    HTTP('post', '/stockTransfer/post/index/', values).then(res => {
      setPostLoader(false);
      if (!res) { return false; }
      formRef.current.resetFields();
      //Add this new data in Log
      // console.log(res.newData);
      pr.onAdd(res.newData);
      setConfirmSubmit(false);
      closeModal();
    });
  }//End function

  const closeModal = () => {
    pr.close();
    setHoldCurrentStock(0);
    setHeaderCurrentStock(null);
    setData({});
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
    // textAlign: 'center',
    padding: '5px 5px 5px 15px',
    borderRadius: '5px',
    background: '#fbfbfb',
    marginBottom: '15px'
  }//End styles
  const isOpeningBalance = !(Data.poList && Data.poList.length > 0);
  // console.log(HeaderCurrentStock);
  return (
    <ModalGeneral
      width={900}
      show={pr.show}
      close={() => closeModal()}
      title={'Add New Transfer'}
      subTitle={'Set up a transfer from one warehouse to another or move items between different lots.'}
      headerRightRender={
        HeaderCurrentStock &&
        <div className="text-right">
          <h4 className="m-b--5">{isOpeningBalance ? 'Opening Balance' : 'Available Stock'}</h4>
          <p className="m-0 fs-17 fw-700" style={{ color: '#eb9d27' }}>{HeaderCurrentStock}</p>
        </div>
      }
      render={
        <Form layout="vertical" className="form-style-1" ref={formRef} onFinish={confirmSubmit} autoComplete="off">

          <h3 style={labelHeadingStyle}>Stock Transfer From</h3>
          <Row gutter={20}>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Godown Name" name="from_godown_ref_id" options={Data.godownList} filter={true} onChange={(e) => getFieldsData('lot', e)} loading={OtherLoader['godown']} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Lot Number" name="from_lot_ref_id" options={Data.fromLotList} filter={true} onChange={(e) => getFieldsData('purchase', e)} loading={OtherLoader['lot']} disabled={disableField(Data.fromLotList)} />
            </Col>
            <Col lg={12} md={12} sm={12} xs={24}>
              <AntInput type="select" label="Purchase Account" name="ac_ref_id" options={Data.purchaseList} filter={true} onChange={(e) => getFieldsData('item', e)} loading={OtherLoader['purchase']} disabled={disableField(Data.purchaseList)} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Item" name="item_ref_id" options={Data.itemList} filter={true} onChange={(e) => getFieldsData('variety', e)} loading={OtherLoader['item']} disabled={disableField(Data.itemList)} />
            </Col>

            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Variety" name="variety_ref_id" options={Data.varietyList} filter={true} onChange={(e) => getFieldsData('origin', e)} loading={OtherLoader['variety']} disabled={disableField(Data.varietyList)} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Origin" name="origin_ref_id" options={Data.originList} filter={true} onChange={(e) => getFieldsData('po', e)} loading={OtherLoader['origin']} disabled={disableField(Data.originList)} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              {((Data.poList && Data.poList.length > 1) || isOpeningBalance) ?
                <AntInput type="select" label="Company Name" name="from_company_ref_id" options={Data.companyList} filter={true} onChange={(e) => getFieldsData('currentStock', e)} loading={OtherLoader['po']} disabled={disableField(Data.companyList)} />
                :
                <AntInput type="select" label="PO Number" name="po_ref_id" options={Data.poList} filter={true} onChange={(e) => getFieldsData('currentStock', e)} loading={OtherLoader['po']} disabled={true} />
              }
            </Col>
          </Row>


          <h3 style={labelHeadingStyle}>Stock Transfer To</h3>
          <Row gutter={20}>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Godown Name" name="to_godown_ref_id" options={Data.godownListAll} filter={true} onChange={(e) => getFieldsData('lotAll', e)} loading={OtherLoader['godown']} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="select" label="Lot Number" name="to_lot_ref_id" options={Data.toLotList} filter={true} loading={OtherLoader['lotAll']} disabled={disableField(Data.toLotList)} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <AntInput type="number" step={0} className="hide-arrow number-text-right" label="Transfer Stock" name="transfer_stock" placeholder="Transfer Stock" onChange={(e) => stockTransfer(e)} disabled={formRef.current && !formRef.current.getFieldValue('to_lot_ref_id')} />
            </Col>
            <Col lg={6} md={6} sm={12} xs={24}>
              <Button type="primary" htmlType="submit" className="w-full btn_label_space btn_side_by_side" loading={PostLoader}>Transfer Stock</Button>
            </Col>
          </Row>

        </Form>
      }
    // pdfPath={invoicePdf}
    // hideHeaderHr={true}
    // loading={viewBillLoader}
    // loadingTitle={<span>Loading invoice,<br /> Please wait...</span>}
    />

  )//End return
}//End function

export default StockTransfer;