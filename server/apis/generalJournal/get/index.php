<?php
$res = array(
  'status' => true,
  'data' => array(
    'tr_code' => getNewGJNumber(),
    'voucher_no' => getNewVoucherNumber(),
    'company_list' => $_SESSION['userCompanyList'],
    'coa_list' =>  getCOAList() 
  )
);

#if has id then get data
if (@$value) {
   $data = dbQuery("
      SELECT id,tr_code,user_br_ref_id,gj_date,company_ref_id,branch_ref_id,entry_name,multi_gj_row_json AS gj_entry_data
      FROM $gj_table
      WHERE id = '$value'
   ");
    //print_r($data);
   $data = $data['data'][0];
   if($data['company_ref_id']){$data['company_ref_id'] = $data['company_ref_id'].'=>'.$data['branch_ref_id'];}//End if condition

   $getGJLogId = dbQuery("SELECT id,voucher_no FROM $gj_log_table WHERE gj_ref_id = '$value'");
   // print_rp($getGJLogId['data'][0]['voucher_no']);
   $data['gj_log_id'] = @$getGJLogId['data'][0]['id'];
   $data['voucher_no'] = @$getGJLogId['data'][0]['voucher_no'];

   $res['formValues'] = $data;
   unset($res['formValues']['key']);
} //End if condition

echo json_encode($res);
