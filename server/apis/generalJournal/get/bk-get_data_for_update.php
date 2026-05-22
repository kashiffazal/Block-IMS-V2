<?php
  $id = $_GET['id'];
  
  $response = array();
  #Getting main GJ data
  $res = dbQuery("SELECT id,voucher_no,gj_ref_no,user_br_ref_id,gj_date,entry_name,company_ref_id,branch_ref_id,is_default_company,amount FROM $gj_log_table WHERE id = '$id'")['data'][0];
  if($res['is_default_company'] === 'true'){
    $res['company_ref_id'] = '';
  }else{
    $res['company_ref_id'] = $res['company_ref_id'].'=>'.$res['branch_ref_id'];
  }//End if condition
  unset($res['key']);
  $response = $res;

  #Getting GJ Entries
  $res = dbQuery("SELECT * FROM $gj_entries_table WHERE gj_log_ref_id = '$id'");
  $res = $res['data'];

  #Set array according to front-end form field
  foreach($res as $key => $value){
    $response['id'.$key] = $value['id'];
    $response['account_title'.$key] = $value['account_ref_id'];
    $response['debit'.$key] = $value['debit'];
    $response['credit'.$key] = $value['credit'];
    $response['description'.$key] = $value['remarks'];
  }//End foreach
  $response['gj_date'] = date('d-m-Y',strtotime($response['gj_date']));
  $response['coa_list'] = getCOAList();
  $response['company_list'] = $_SESSION['userCompanyList'];

  #Get Prefix and Year list
  $newGjNumber = getNewGJNumber();
  $newGjNumber['gj_ref_no'] = $response['gj_ref_no'];

  $gjRefData = explode('-',$response['gj_ref_no']);
  $res = array(
    'status' => true,
    'data' => $response,
    'gj_ref_no_prifix' => $gjRefData[0],
    'gj_ref_no_edit_year' => $gjRefData[2],
    'gj_ref_no' => $newGjNumber,
    'entries_length' => sizeof($res)
  );

  echo json_encode($res);
?>