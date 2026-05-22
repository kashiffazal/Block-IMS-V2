import { AntInput } from '../../../../externalComponents/antd-fields';

const GeneralJournalReportingForm = (pr) => {
  return (
    <AntInput
      type="select"
      label='Entries From'
      name="entries_from"
      onChange={(e) => {
        pr.ocf('entries_from', e);
        // pr.selectEntriesFrom(e);
      }}
      options={pr.entriesFrom}
      filter={true}
    />
  )//End return
}//End function

export default GeneralJournalReportingForm;