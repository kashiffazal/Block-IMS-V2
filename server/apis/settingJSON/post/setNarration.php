<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
$dt = $_POST;
// print_r($dt);
#Remove new line break or Pressed Enter
foreach($dt as $k => $v){
  $v = str_replace("\n", "", $v);
  $v = str_replace("\r", "", $v);
  $dt[$k] = $v;
}//End foreach
// print_r($dt);die();
$data = $_SESSION['dst'];
if($dt['formName'] == 'po'){
  $data['form']['po']['gjNarration']['purchase'] = $dt['po_purchase'];
  $data['form']['po']['gjNarration']['seller'] = $dt['po_seller'];
  $data['form']['po']['gjNarration']['broker'] = $dt['po_broker'];
  $data['form']['po']['gjNarration']['sukri'] = $dt['po_sukri'];
}//End if condition
if($dt['formName'] == 'so'){
  $data['form']['so']['gjNarration']['purchase'] = $dt['so_purchase'];
  $data['form']['so']['gjNarration']['buyer'] = $dt['so_buyer'];
  $data['form']['so']['gjNarration']['broker'] = $dt['so_broker'];
  $data['form']['so']['gjNarration']['sukri'] = $dt['so_sukri'];
}//End if condition
if($dt['formName'] == 'py'){
  $data['form']['py']['gjNarration']['debit_cash'] = $dt['py_debit_cash'];
  $data['form']['py']['gjNarration']['credit_cash'] = $dt['py_credit_cash'];
  $data['form']['py']['gjNarration']['debit_bank'] = $dt['py_debit_bank'];
  $data['form']['py']['gjNarration']['credit_bank'] = $dt['py_credit_bank'];
}//End if condition
if($dt['formName'] == 're'){
  $data['form']['re']['gjNarration']['debit_cash'] = $dt['re_debit_cash'];
  $data['form']['re']['gjNarration']['credit_cash'] = $dt['re_credit_cash'];
  $data['form']['re']['gjNarration']['debit_bank'] = $dt['re_debit_bank'];
  $data['form']['re']['gjNarration']['credit_bank'] = $dt['re_credit_bank'];
  $data['form']['re']['gjNarration']['debit_book'] = $dt['re_debit_book'];
  $data['form']['re']['gjNarration']['credit_book'] = $dt['re_credit_book'];
}//End if condition
if($dt['formName'] == 'ex'){
  $data['form']['ex']['gjNarration']['debit_cash'] = $dt['ex_debit_cash'];
  $data['form']['ex']['gjNarration']['credit_cash'] = $dt['ex_credit_cash'];
  $data['form']['ex']['gjNarration']['debit_bank'] = $dt['ex_debit_bank'];
  $data['form']['ex']['gjNarration']['credit_bank'] = $dt['ex_credit_bank'];
}//End if condition
if($dt['formName'] == 'ch'){
  $data['form']['ch']['gjNarration']['debit_bank'] = $dt['ch_debit_bank'];
  $data['form']['ch']['gjNarration']['credit_bank'] = $dt['ch_credit_bank'];
  $data['form']['ch']['gjNarration']['debit_book'] = $dt['ch_debit_book'];
  $data['form']['ch']['gjNarration']['credit_book'] = $dt['ch_credit_book'];
}//End if condition
if($dt['formName'] == 'gj'){
  $data['form']['gj']['gjNarration']['debit'] = $dt['gj_debit'];
  $data['form']['gj']['gjNarration']['credit'] = $dt['gj_credit'];
}//End if condition
$_SESSION['dst'] = $data;

//$res = array();
//$res['status'] = @file_put_contents('./settingJSON/defaultAppSettings.json', json_encode($data)) ? true : false;
$res = dbQuery("UPDATE $setting_table SET default_json_data = '".json_encode($data)."', updated_date = '$server_date', updated_time = '$server_time' WHERE COALESCE(user_ref_id, '') = ''");
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
$res['successMsg'] = 'Narrations has been updated successfully';
echo json_encode($res);



?>