import { useState } from 'react';
import { AntInput } from '../../../../externalComponents/antd-fields';
import { HTTP, GetObjectFromArr } from '../../../../services';

const AccountsLedgerReportingForm = (pr) => {
  const [ledgerListLoader, setLedgerListLoader] = useState(false);
  const [ledgerListData, setLedgerListData] = useState([]);

  const SelectType = (e) => {
    // pr.formRef.current.setFieldsValue({ column_preset_ref_id: '', status: '', item_ref_id: '', godown_ref_id: '', account: '' });
    if (!e) return false;
    setLedgerListLoader(true);
    HTTP('get', '/reporting/get/getAcLedgerAccountList/' + e).then(res => {
      setLedgerListLoader(false);
      if (!res) { return false; }
      // console.log(res.data)
      setLedgerListData(res.data);
    });
  }//End function

  return (
    <>
      <AntInput
        type="select"
        label='Entries From'
        name="entries_from"
        onChange={(e) => {
          pr.ocf('entries_from', e);
          pr.ocf('account', '');
          pr.formRef.current.setFieldsValue({ account: '' });
          // pr.selectEntriesFrom(e);
          SelectType(e);
        }}
        options={pr.entriesFrom}
        filter={true}
      />
      {pr.fv.entries_from &&
        <AntInput type="select" label={
          GetObjectFromArr(pr.fv.entries_from, 'value', pr.entriesFrom).title
        } name="account" onChange={(e) => pr.ocf('account', e)} options={ledgerListData} filter={true} loading={ledgerListLoader} />
      }
    </>
  )//End return
}//End function

export default AccountsLedgerReportingForm;