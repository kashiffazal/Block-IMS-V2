<?php

if (!isset($_POST) or !(sizeof($_POST) > 0)) {
  die();
}

$res = login_with_session($_POST, "first_name,last_name,email,company_ref_ids,branch_ref_ids,contact_number,profileImage,approve_status,role AS kc");
if ($res['status'] and !$res['unverified'] and $res['approve']) {
  $data = $res['data'];
  $role_id = $data['kc'];
  $resPer = dbQuery("SELECT role,permission_ref_ids AS pc FROM $users_role_table WHERE id = '$role_id'");
  $res['data'] = array_merge($data, $resPer['data'][0]);

  #Category List for Create List Module and for add new COA in whole Application
  $catList = dbQuery("SELECT id AS value,category AS label FROM $coa_account_category_table WHERE id = '1' OR id = '2' OR id = '3'");
  $res['data']['catList'] = $catList['data'];
  $_SESSION['catList'] = $catList['data'];
  //-------------------------------------------------------------------------//

  #Get App type (main, mobile etc)
  $appType = dbQuery("SELECT type FROM $app_table");
  $res['data']['appType'] = $appType['data'][0]['type'];
  $_SESSION['appType'] = $appType['data'][0]['type'];
  //-------------------------------------------------------------------------//

  #Get App Default and User Settings FROM DB
  $settingData = dbQuery("
      SELECT 
        st1.user_json_data AS st, st2.default_json_data AS dst
        FROM $setting_table AS st1 
        INNER JOIN $setting_table AS st2 ON COALESCE(st2.user_ref_id, '') = ''
      WHERE st1.user_ref_id = '" . $data['id'] . "' OR COALESCE(st1.user_ref_id, '') = ''");
  // echo "SELECT user_json_data AS st,default_json_data AS dst FROM $setting_table WHERE user_ref_id = '".$data['id']."' OR COALESCE(user_ref_id, '') = ''";
  //@ '0' is default user settings and '1' is specific user settings
  //@ If there is no '1' index (no specific user setting) then set default user setting for this user
  $settingData['data'][0] = @$settingData['data'][1] ? $settingData['data'][1] : $settingData['data'][0];
  // print_rp($settingData);die();
  $settingData = $settingData['data'];
  $devSettingJSON = json_decode($settingData[0]['dst'], true);
  $settingJSON = json_decode($settingData[0]['st'], true);
  // $_SESSION['year'] = explode(',', $settingJSON['general']['selectedTransactionYear']); //Get Current year to transaction year
  setSessionForSettings($devSettingJSON, $settingJSON);
  $res['data']['st'] = array_merge($settingJSON, array('transactionYears' => years_current()));
  $res['data']['st']['dst'] = $devSettingJSON;

  #Get User Company List with Branches
  $userCompany = getUserCompanyWithBranches($res['data']['company_ref_ids'], $res['data']['branch_ref_ids']);
  $res['data']['userCompanyList'] = $userCompany['companyList'];
  $_SESSION['userCompanyList'] = $userCompany['companyList'];
  $res['data']['userBranchList'] = $userCompany['branchList'];
  $_SESSION['userBranchList'] = $userCompany['branchList'];
  $res['data']['hasUserBranch'] = $userCompany['hasUserBranch'];
  $_SESSION['hasUserBranch'] = $userCompany['hasUserBranch'];
  $res['data']['hasUserCompanyWithoutBranch'] = $userCompany['hasUserCompanyWithoutBranch'];
  $_SESSION['hasUserCompanyWithoutBranch'] = $userCompany['hasUserCompanyWithoutBranch'];

  #Get default company
  $defaultCompany = dbQuery("SELECT * FROM $companies_table WHERE is_default = 'true'");
  $defaultCompany = $defaultCompany['data'][0];
  $defaultCompany['company_logo'] = $domainPath . '/files/uploads/companies_logo/' . $defaultCompany['company_logo'];
  $res['data']['defaultCompany'] = $defaultCompany;
  $_SESSION['defaultCompany'] = $defaultCompany;
} //End if condition
// print_r($res['data']);
echo json_encode($res);
?>