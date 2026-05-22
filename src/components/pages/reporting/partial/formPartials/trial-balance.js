import { AntInput } from '../../../../externalComponents/antd-fields';

const TrialBalanceReportingForm = (pr) => {
  return (
    <>
      <AntInput
        type="checkbox"
        text={<span className="fs-12">Show 0 value Accounts</span>}
        name="zero_value_accounts"
        onChange={(e) => pr.ocf('zero_value_accounts', e)}
        noRequired={true}
      />
    </>
  )//End return
}//End function

export default TrialBalanceReportingForm;