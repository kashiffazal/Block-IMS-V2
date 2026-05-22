<?php

if (!isset($_POST) or !(sizeof($_POST) > 0)) {
   die();
}
$dt = $_POST;
// print_r($dt);die();
// $_SESSION['year'] = $dt['selectedTransactionYear'] ? explode(',', $dt['selectedTransactionYear']) : $_SESSION['year'];
$jsonFormat = array(
   'general' => array(
      'selectedTransactionYear' => $dt['selectedTransactionYear'],
      'currentTransactionYear' => (bool) $dt['currentTransactionYear'],
      'googleDocViewerForPDF' => (bool) $dt['googleDocViewerForPDF']
   ),
   'addCOA' => array(
      'contractPrefix' => explode(',', $dt['contractPrefix']),
      'showItemFieldOnContPre' => (bool) @$dt['showItemFieldOnContPre'],
      'showItemFieldOnChange' => (bool) @$dt['showItemFieldOnChange'],
      'treeviewCategoryAsParentGroup' => (bool) @$dt['treeviewCategoryAsParentGroup'],
      'treeviewCategoryAsSuffix' => (bool) @$dt['treeviewCategoryAsSuffix']
   ),
   'formSetting' => array(
      'po' => array(
         'resetDateOnSubmit' => (bool) @$dt['po_resetDateOnSubmit'],
         'separateDelivery' => (bool) @$dt['po_separateDelivery'],
         'step' => (bool) @$dt['po_step'],
         'allowClickOnSteps' => (bool) @$dt['po_allowClickOnSteps'],
         'setpAsSections' => (bool) @$dt['po_setpAsSections'],
         'stepOrSectionTitle' => array(
            'title1' => $dt['po_step_title1'],
            'desc1' => $dt['po_step_desc1'],
            'title2' => $dt['po_step_title2'],
            'desc2' => $dt['po_step_desc2'],
            'title3' => $dt['po_step_title3'],
            'desc3' => $dt['po_step_desc3'],
            'title4' => $dt['po_step_title4'],
            'desc4' => $dt['po_step_desc4']
         ),
      ),
      'so' => array(
         'resetDateOnSubmit' => (bool) @$dt['so_resetDateOnSubmit'],
         'separateDelivery' => (bool) @$dt['so_separateDelivery'],
         'step' => (bool) @$dt['so_step'],
         'allowClickOnSteps' => (bool) @$dt['so_allowClickOnSteps'],
         'setpAsSections' => (bool) @$dt['so_setpAsSections'],
         'stepOrSectionTitle' => array(
            'title1' => $dt['so_step_title1'],
            'desc1' => $dt['so_step_desc1'],
            'title2' => $dt['so_step_title2'],
            'desc2' => $dt['so_step_desc2'],
            'title3' => $dt['so_step_title3'],
            'desc3' => $dt['so_step_desc3'],
            'title4' => $dt['so_step_title4'],
            'desc4' => $dt['so_step_desc4']
         ),
      ),
      'py' => array(
         'resetDateOnSubmit' => (bool) @$dt['py_resetDateOnSubmit'],
      ),
      're' => array(
         'resetDateOnSubmit' => (bool) @$dt['re_resetDateOnSubmit'],
      ),
      'ex' => array(
         'resetDateOnSubmit' => (bool) @$dt['ex_resetDateOnSubmit'],
      ),
      'ch' => array(
         'resetDateOnSubmit' => (bool) @$dt['ch_resetDateOnSubmit'],
      ),
      'gj' => array(
         'resetDateOnSubmit' => (bool) @$dt['gj_resetDateOnSubmit'],
      )
   ),
   'logSetting' => array(
      'po' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['po_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['po_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['po_table_filter_type_runtime']
         )
      ),
      'por' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['por_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['por_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['por_table_filter_type_runtime']
         )
      ),
      'so' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['so_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['so_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['so_table_filter_type_runtime']
         )
      ),
      'sor' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['sor_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['sor_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['sor_table_filter_type_runtime']
         )
      ),
      'py' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['py_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['py_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['py_table_filter_type_runtime']
         )
      ),
      're' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['re_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['re_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['re_table_filter_type_runtime']
         )
      ),
      'rep' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['rep_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['rep_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['rep_table_filter_type_runtime']
         )
      ),
      'ex' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['ex_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['ex_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['ex_table_filter_type_runtime']
         )
      ),
      'ch' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['ch_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['ch_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['ch_table_filter_type_runtime']
         )
      ),
      'gj' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['gj_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['gj_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['gj_table_filter_type_runtime']
         )
      ),
      'userManagement' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['um_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['um_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['um_table_filter_type_runtime']
         )
      ),
      'backup' => array(
         "tableIndividualColFilter" => array(
            "allow" => (bool) @$dt['bkp_table_filter_allow'],
            "filterByTypeOrSelect" => @$dt['bkp_table_filter_type'],
            "filterByTypeRunTime" => (bool) @$dt['bkp_table_filter_type_runtime']
         )
      )
   )
); //End array
// print_r($jsonFormat);die();



//@ Check if this user settings is exists in setting table the update otherwise create it =========//
$dt = dbQuery("SELECT id FROM $setting_table WHERE user_ref_id = '$session_user_id'");
// print_rp($dt);
if(@$dt['data'][0]['id']){
   //@ Update user settings
   $res = dbQuery("UPDATE $setting_table SET user_json_data = '" . json_encode($jsonFormat) . "', updated_date = '$server_date', updated_time = '$server_time' WHERE user_ref_id = '$session_user_id'");
}else{
   //@ Create user settings
   $res = dbQuery("INSERT INTO $setting_table SET user_ref_id = '$session_user_id', user_json_data = '" . json_encode($jsonFormat) . "', inserted_date = '$server_date', inserted_time = '$server_time'");
}//End if condition
//@ ===============================================================================================//

$res['data'] = array_merge($jsonFormat, array('transactionYears' => years_current()));
//@ Get default settings for response
$defaultSetting = dbQuery("SELECT default_json_data FROM $setting_table WHERE COALESCE(user_ref_id, '') = ''");
$res['data']['dst'] = json_decode($defaultSetting['data'][0]['default_json_data'], true);
setSessionForSettings($res['data']['dst'], $jsonFormat);
// $res = array();
// $res['status'] = @file_put_contents('./settingJSON/'.$session_user_id.'.json', json_encode($jsonFormat)) ? true : false;
// $res['data'] = array_merge($jsonFormat,array('transactionYears' => years_current()));
// $res['data']['dst'] = json_decode(file_get_contents('./settingJSON/defaultAppSettings.json'),true);
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
$res['successMsg'] = 'Settings has been updated successfully';
echo json_encode($res);

?>