import { useEffect } from 'react';
import { Col } from 'antd';
import { AntInput } from '../../../../../externalComponents/antd-fields';

const FieldsForVariety = (pr) => {
  const ledgerListData = pr.ledgerListData;
  const GetFartherList = pr.GetFartherList;
  const fartherLoader = pr.fartherLoader;
  const colWidth = pr.colWidth;
  // const GetObjectFromArr = pr.GetObjectFromArr;
  const ledgerListLoader = pr.ledgerListLoader;
  const resetFields = pr.resetFields;
  const SetQueryValue = pr.SetQueryValue;



  //@ Getting next list, it will auto select on single list value =========//
  //Reset
  useEffect(() => {
    resetFields('ac_ref_id,company_ref_id,item_ref_id,variety_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'purchase_ac,item,variety,origin,godown,lot');
  }, [])
  //? Getting Purchase Account after variety
  useEffect(() => {
    if (ledgerListData.variety && ledgerListData.variety.length === 1) {
      // SetQueryValue('ac_ref_id', ledgerListData.item[0].value);
      // console.log(pr.fv.item_ref_id);
      resetFields('ac_ref_id,item_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'purchase_ac,item,origin,godown,lot');
      GetFartherList('variety_ref_id', ledgerListData.variety[0].value, 'purchase_ac', 'ac_ref_id');
    }//End if condition
  }, [ledgerListData.variety])
  //? Getting Item after Purchase Account
  useEffect(() => {
    if (ledgerListData.purchase_ac && ledgerListData.purchase_ac.length === 1) {
      // SetQueryValue('ac_ref_id', ledgerListData.item[0].value);
      // console.log(pr.fv.item_ref_id);
      resetFields('item_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'item,origin,godown,lot');
      GetFartherList('ac_ref_id', ledgerListData.purchase_ac[0].value, 'item', 'item_ref_id');
    }//End if condition
  }, [ledgerListData.purchase_ac])
  //? Getting Origin after Item
  useEffect(() => {
    if (ledgerListData.item && ledgerListData.item.length === 1) {
      SetQueryValue('item_ref_id', ledgerListData.item[0].value);
      // console.log(pr.fv.item_ref_id);
      resetFields('origin_ref_id,godown_ref_id,lot_ref_id', 'origin,godown,lot');
      GetFartherList('variety_ref_id', pr.fv.variety_ref_id.split('=>')[0], 'origin', 'origin_ref_id');
    }//End if condition
  }, [ledgerListData.item])
  //? Getting Godown after Origin
  useEffect(() => {
    if (ledgerListData.origin && ledgerListData.origin.length === 1) {
      resetFields('godown_ref_id,lot_ref_id', 'godown,lot');
      GetFartherList('origin_ref_id', ledgerListData.origin[0].value, 'godown', 'godown_ref_id');
    }//End if condition
  }, [ledgerListData.origin])
  //? Getting Lot after Godown
  useEffect(() => {
    if (ledgerListData.godown && ledgerListData.godown.length === 1) {
      resetFields('lot_ref_id', 'lot');
      GetFartherList('godown_ref_id', ledgerListData.godown[0].value, 'lot', 'lot_ref_id');
    }//End if condition
  }, [ledgerListData.godown])
  //@ =====================================================================//



  return (
    <>
      {(ledgerListData.companyList && ledgerListData.companyList.length > 1) &&
        <Col lg={colWidth} md={colWidth} sm={colWidth} xs={24}>
          <AntInput type="select" label="Company List" name="company_ref_id"
            onChange={(e) => {
              pr.ocf('company_ref_id', e);
              resetFields('ac_ref_id,item_ref_id,variety_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'item,variety,origin,godown,lot');
              GetFartherList('company_ref_id', e, 'variety', 'variety_ref_id');
              pr.formData({ ...pr.fv, company_ref_id: e });
            }}
            options={ledgerListData.companyList} filter={true} loading={ledgerListLoader} noRequired
          />
        </Col>}
      <Col lg={colWidth} md={colWidth} sm={colWidth} xs={24}>
        <AntInput type="select" label='Variety List' name="variety_ref_id"
          onChange={(e) => {
            pr.ocf('variety_ref_id', e);
            pr.formData({ ...pr.fv, variety_ref_id: e });
            SetQueryValue('ac_ref_id', '');//? Remove ac_ref_id from query
            resetFields('ac_ref_id,item_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'item,origin,godown,lot');
            setTimeout(() => {//? Run after removing ac_ref_id from query
              GetFartherList('variety_ref_id', e, 'purchase_ac', 'ac_ref_id');
            }, 500);
          }}
          options={ledgerListData.variety} filter={true} loading={ledgerListLoader || fartherLoader.variety}
          disabled={(ledgerListData.variety && ledgerListData.variety.length === 1)}
        />
      </Col>

      {pr.fv.variety_ref_id === 'all=>all' &&
        <>
          <AntInput type="checkbox" containerClassName="m-b-0-imp" text={<span className="fs-12">Separate by Item</span>} name="separate_with_item" onChange={(e) => pr.ocf('separate_with_item', e)} noRequired={true} />
          <AntInput type="checkbox" containerClassName="m-b-0-imp" text={<span className="fs-12">Separate by Origin</span>} name="separate_with_origin" onChange={(e) => pr.ocf('separate_with_origin', e)} noRequired={true} />
          <AntInput type="checkbox" containerClassName="m-b-0-imp" text={<span className="fs-12">Separate by Godown</span>} name="separate_with_godown" onChange={(e) => pr.ocf('separate_with_godown', e)} noRequired={true} />
          <AntInput type="checkbox" containerClassName="m-b-0-imp" text={<span className="fs-12">Separate by Lot Number</span>} name="separate_with_lot" onChange={(e) => pr.ocf('separate_with_lot', e)} noRequired={true} />
          {(ledgerListData.companyList && ledgerListData.companyList.length > 1 && !pr.fv.company_ref_id) && <AntInput type="checkbox" containerClassName="m-b-0-imp" text={<span className="fs-12">Separate by Company</span>} name="separate_with_company" onChange={(e) => pr.ocf('separate_with_company', e)} noRequired={true} />}
          <AntInput type="checkbox" text={<span className="fs-12">Show 0 Balance Accounts</span>} name="zero_balance_accounts" onChange={(e) => pr.ocf('zero_balance_accounts', e)} noRequired={true} />
        </>
      }

      {((pr.fv.variety_ref_id && pr.fv.variety_ref_id !== 'all=>all')) &&
        <>
          <Col lg={24} md={24} sm={24} xs={24}>
            <AntInput type="select" label='Purchase Account List' name="ac_ref_id"
              onChange={(e) => {
                pr.ocf('ac_ref_id', e);
                resetFields('item_ref_id,origin_ref_id,godown_ref_id,lot_ref_id', 'item,origin,godown,lot');
                GetFartherList('ac_ref_id', e, 'item', 'item_ref_id')
              }}
              options={ledgerListData.purchase_ac} filter={true} loading={fartherLoader.purchase_ac} noRequired={true}
              disabled={(ledgerListData.purchase_ac && ledgerListData.purchase_ac.length === 1)}
            />
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <AntInput type="select" label="Item" name="item_ref_id" onChange={(e) => {
              pr.ocf('item_ref_id', e);
              resetFields('origin_ref_id,godown_ref_id,lot_ref_id', 'origin,godown,lot');
              GetFartherList('item_ref_id', e, 'origin', 'origin_ref_id')
            }} options={ledgerListData.item} setValueLabel={['id', 'item_name']} filter={true} loading={fartherLoader.item} noRequired={true}
              disabled={(ledgerListData.item && ledgerListData.item.length === 1)}
            />
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <AntInput type="select" label="Origin" name="origin_ref_id" onChange={(e) => {
              pr.ocf('origin_ref_id', e);
              resetFields('godown_ref_id,lot_ref_id', 'godown,lot');
              GetFartherList('origin_ref_id', e, 'godown', 'godown_ref_id')
            }} options={ledgerListData.origin} setValueLabel={['id', 'origin']} filter={true} loading={fartherLoader.origin} noRequired={true}
              disabled={(ledgerListData.origin && ledgerListData.origin.length === 1)}
            />
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <AntInput type="select" label="Godown" name="godown_ref_id" onChange={(e) => {
              pr.ocf('godown_ref_id', e);
              resetFields('lot_ref_id', 'lot');
              GetFartherList('godown_ref_id', e, 'lot', 'lot_ref_id')
            }} options={ledgerListData.godown} setValueLabel={['id', 'godown_name']} filter={true} loading={fartherLoader.godown} noRequired={true}
              disabled={(ledgerListData.godown && ledgerListData.godown.length === 1)}
            />
          </Col>
          <Col lg={12} md={12} sm={12} xs={24}>
            <AntInput type="select" label="Lot Number" name="lot_ref_id" onChange={(e) => pr.ocf('lot_ref_id', e)} options={ledgerListData.lot} setValueLabel={['id', 'lot_number']} filter={true} loading={fartherLoader.lot} noRequired={true}
              disabled={(ledgerListData.lot && ledgerListData.lot.length === 1)}
            />
          </Col>
        </>
      }
    </>
  )//End return
}//End function

export default FieldsForVariety;