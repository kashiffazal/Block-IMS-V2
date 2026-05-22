import { useState, useEffect } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { GetObjectFromArr } from '../../../../services';
import FormFilterModal from '../formFilterModal';

const DataListReportingForm = (pr) => {
  const [statusListDL, setStatusListDL] = useState([]);
  const [itemListDL, setItemListDL] = useState([]);
  const [godownListDL, setGodownListDL] = useState([]);
  const [dateColDL, setDateColDL] = useState(false);

  const SelectType = (e) => {
    pr.formRef.current.setFieldsValue({ column_preset_ref_id: '', status: [], item_ref_id: '', godown_ref_id: '', list_date_col: '', account: '' });
    let statusList = GetObjectFromArr(e, 'value', pr.entriesFrom).possible_status;
    setStatusListDL(statusList);
    setItemListDL(GetObjectFromArr(e, 'value', pr.entriesFrom).possible_item);
    setGodownListDL(GetObjectFromArr(e, 'value', pr.entriesFrom).possible_godown);
    setDateColDL(GetObjectFromArr(e, 'value', pr.entriesFrom).date_col_name);
    pr.setStatusListDL(statusList);
  }//End function

  const SetOtherFieldsAfterFilter = (filters) => {
    if (!filters) { return false; }
    let column = Object.values(filters['column']);
    let isInsertedDate = column.find(e => e === 'inserted_date');
    let isUpdatedDate = column.find(e => e === 'updated_date');
    if (isInsertedDate || isUpdatedDate) {
      // this.setState({ isDateRangeAllow: false });
      pr.ocf('from_date', '');
      pr.ocf('to_date', '');
    } else {
      // this.setState({ isDateRangeAllow: true });
    }//End if condition
  }//End function

  //@ Set the default date column if it's only one
  useEffect(() => {
    if (dateColDL.length === 1) {
      pr.formRef.current.setFieldsValue({ list_date_col: dateColDL[0].value });
      pr.ocf('list_date_col', dateColDL[0].value);
    }//End if condition
  }, [dateColDL])



  return (
    <>
      <AntInput type="select" label='Entries From' name="entries_from" onChange={(e) => {
        pr.ocf('entries_from', e);
        // pr.selectEntriesFrom(e);
        SelectType(e, pr.fv.report_type);
      }} options={pr.entriesFrom} filter={true} />

      {pr.fv.entries_from && <AntInput type="select" label="Column Presets" name="column_preset_ref_id" onChange={(e) => pr.ocf('column_preset_ref_id', e)} options={GetObjectFromArr(pr.fv.entries_from, 'value', pr.entriesFrom).data} filter={true} />}
      {/*//@ Show Advance filter just for those who can have it like PO List etc, not for Origin List or other who can not have filters*/}
      {['1', '2', '3', '4', '24', '25', '26'].find(e => e === pr.fv.entries_from) && <FormFilterModal entriesFrom={pr.fv.entries_from} formValues={pr.fv} onChange={(e) => { pr.ocf('filters', e); SetOtherFieldsAfterFilter(e) }} />}

      {((statusListDL && statusListDL.length > 0) && (pr.fv.entries_from === '1' || pr.fv.entries_from === '3')) &&
        <AntInput type="select" label="Status" name="status" onChange={(e) => pr.ocf('status', e)} options={statusListDL} filter={true} noRequired={true}
          // emptyFirstVal="All"
          mode="multiple"
        />}

      {((itemListDL && itemListDL.length > 0) && pr.fv.entries_from === '6') &&
        <AntInput type="select" label="Item" name="item_ref_id" onChange={(e) => pr.ocf('item_ref_id', e)} options={itemListDL} emptyFirstVal="All" filter={true} noRequired={true} />}

      {((godownListDL && godownListDL.length > 0) && pr.fv.entries_from === '15') &&
        <AntInput type="select" label="Godown" name="godown_ref_id" onChange={(e) => pr.ocf('godown_ref_id', e)} options={godownListDL} emptyFirstVal="All" filter={true} noRequired={true} />}

      {dateColDL &&
        <AntInput
          type="select"
          label={<label>Date Column <span className='fs-9'>For Date Range</span></label>}
          name="list_date_col"
          onChange={(e) => pr.ocf('list_date_col', e)}
          options={dateColDL}
          // emptyFirstVal="All"
          disabled={(dateColDL && dateColDL.length === 1)}
          filter={true}
          noRequired={true}
        />}

    </>
  )//End return
}//End function

export default DataListReportingForm;