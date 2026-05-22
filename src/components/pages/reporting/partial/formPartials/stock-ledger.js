import { useState } from 'react';
import { Row, Col } from 'antd';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP, GetObjectFromArr } from '../../../../services';

import FieldsForPurchase from './stockLedgerPartial/fieldsForPurchase';
import FieldsForItem from './stockLedgerPartial/fieldsForItem';
import FieldsForVariety from './stockLedgerPartial/fieldsForVariety';
import FieldsForOrigin from './stockLedgerPartial/fieldsForOrigin';
import FieldsForGodown from './stockLedgerPartial/fieldsForGodown';
import FieldsForLot from './stockLedgerPartial/fieldsForLot';
import FieldsForOnAccount from './stockLedgerPartial/fieldsForOnAccount';
// import FieldsByVariety from './stockLedgerPartial/fieldsByVariety';

const StockLedgerReportingForm = (pr) => {
  const [ledgerListLoader, setLedgerListLoader] = useState(false);
  const [fartherLoader, setFartherLoader] = useState({});
  const [ledgerListData, setLedgerListData] = useState({});
  const [queryColIdObj, setQueryColIdObj] = useState({});

  const resetFields = (fieldsName, listData = false) => {
    //@ Reset form fields and formValues
    let fieldObj = {};
    fieldsName.split(',').forEach(e => {
      fieldObj[e] = ''; pr.ocf(e, '');
      SetQueryValue(e, '');
    });
    pr.formRef.current.setFieldsValue(fieldObj);
    //@ Remove list data
    if (listData) {
      let list = ledgerListData;
      listData.split(',').forEach(e => { list[e] = []; });
      setLedgerListData(list);
    }//End if condition
  }//End function

  const SelectType = (e) => {
    pr.formRef.current.setFieldsValue({ company_ref_id: '', item_ref_id: '', variety_ref_id: '', origin_ref_id: '', godown_ref_id: '', lot_ref_id: '', account: '' });
    if (!e) return false;
    setLedgerListLoader(true);
    HTTP('get', '/reporting/get/getStLedgerAccountList/' + e).then(res => {
      setLedgerListLoader(false);
      if (!res) { return false; }
      // console.log(res.data, e)
      setLedgerListData({ ...ledgerListData, [e]: res.data, companyList: res.companyList });
    });
  }//End function

  const SetQueryValue = (idLabel, idValue) => {
    let query = queryColIdObj;
    query[idLabel] = idValue;
    setQueryColIdObj(query);
    // console.log(query)
    return query;
  }//End function

  const GetFartherList = async (idLabel, idValue, label, fieldName) => {
    // console.log(idLabel, idValue, label, fieldName);
    //@ If getting all purchase stock then skip item and other details
    if (idValue === 'all=>44' || idValue === 'all=>45' || idValue === 'all=>all') { return false; }
    // console.log(idLabel, idValue);
    let query = SetQueryValue(idLabel, idValue);
    setFartherLoader({ [label]: true });
    // console.log(`/reporting/get/getStLedgerAccountList/?query=${JSON.stringify(query).replaceAll('"', '')}&label=${label}&entry=${pr.fv.entries_from}`);
    HTTP('get', `/reporting/get/getStLedgerAccountList/?query=${JSON.stringify(query).replaceAll('"', '')}&label=${label}&entry=${pr.fv.entries_from}`).then(res => {
      setFartherLoader({ [label]: false });
      if (!res) { return false; }
      // console.log(res.data);
      setLedgerListData({ ...ledgerListData, [label]: res.data });
      //@ If there is just one item then set field =========//
      if (res.data.length === 1) {
        let value = res.data[0].value;
        pr.formRef.current.setFieldsValue({ [fieldName]: value })
        pr.ocf(fieldName, value);
      }//End if condition
      //@ ==================================================//      
    });
  }//End function

  const colWidth = pr.fv.entries_from ? 24 : 12;
  // const allPurchaseAcCondition = (pr.fv.account === 'all=>44' || pr.fv.account === 'all=>45' || pr.fv.account === 'all=>all');
  // console.log(pr.entriesFrom);
  return (
    <Row gutter={window.rowGutterSmall}>
      <Col lg={24} md={24} sm={24} xs={24}>
        <AntInput
          type="select"
          label='Entries From'
          name="entries_from"
          onChange={(e) => {
            SelectType(e);
            // setLedgerListData({});
            setQueryColIdObj({});
            // setTimeout(() => {
            pr.ocf('company_ref_id', '');
            pr.ocf('account', '');
            pr.ocf('item_ref_id', '');
            pr.ocf('variety_ref_id', '');
            pr.ocf('origin_ref_id', '');
            pr.ocf('godown_ref_id', '');
            pr.ocf('lot_ref_id', '');
            pr.ocf('entries_from', e);
            // }, 1000)
          }}
          options={pr.entriesFrom}
          filter={true}
        />
      </Col>

      {pr.fv.entries_from === 'contracts' &&
        <FieldsForPurchase
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
        />
      }

      {pr.fv.entries_from === 'item' &&
        <FieldsForItem
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }

      {pr.fv.entries_from === 'variety' &&
        <FieldsForVariety
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }

      {pr.fv.entries_from === 'origin' &&
        <FieldsForOrigin
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }

      {pr.fv.entries_from === 'godown' &&
        <FieldsForGodown
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }

      {pr.fv.entries_from === 'lot' &&
        <FieldsForLot
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }
      {pr.fv.entries_from === 'onAccounts' &&
        <FieldsForOnAccount
          ledgerListData={ledgerListData}
          GetFartherList={GetFartherList}
          fartherLoader={fartherLoader}
          ocf={pr.ocf}
          colWidth={colWidth}
          // GetObjectFromArr={GetObjectFromArr}
          ledgerListLoader={ledgerListLoader}
          entriesFrom={pr.entriesFrom}
          fv={pr.fv}
          lgsAllPurchaseAcCondition={pr.lgsAllPurchaseAcCondition}
          formData={pr.formData}
          resetFields={resetFields}
          SetQueryValue={SetQueryValue}
        />
      }





    </Row>
  )//End return
}//End function

export default StockLedgerReportingForm;