<?php
$res = array();
$res['status'] = true;

$COAData = getCOAByCatId('1,2,3,4,5,6,7,8','id,ac_name',true);//Get All (including account with quantity_close true value)
//print_r($COAData);
$res['data']['paid_to_list'] = array_unique_multidimensional_by_key(array_merge($COAData['2'],$COAData['7'],$COAData['6'],$COAData['5'],$COAData['4']),'id');
$res['data']['paid_from_list'] = array_unique_multidimensional_by_key(array_merge(array(array('id' => $cash_ref_id, 'ac_name' => 'Cash')),$COAData['1'],$COAData['2'],$COAData['3'],$COAData['5'],$COAData['6'],$COAData['8']),'id');
$res['data']['tr_code'] = getNewEXTrCode();

// print_rp($_SESSION);

#Getting Data from Dropdown Table for various list
$res['data']['ref_list'] = getDropdownByListName('ex_ref_list')['ex_ref_list'];

#Getting Expense Group List
$res['data']['exp_group_list'] = dbQuery("SELECT id AS value,name AS label FROM $ex_cat_table ORDER BY id DESC")['data'];

#if has id then get data
if (@$value) {
   $data = dbQuery("
      SELECT id,tr_code,user_br_ref_id,ex_date,form_transaction_type,group_ref_id,paid_to_multi_ref_id,paid_to_multi_json AS paid_to_multi,paid_to_ref_id,refBy_ref_id,ref_number_po,ref_number_im,ref_number_lot,paid_from_ref_id,amount,multi_remarks_json AS multi_remarks,remarks,multi_remarks_extra
      FROM $ex_table
      WHERE id = '$value'
   ");
   //  print_r($data);die();
   $data = $data['data'][0];
   
   if($data['refBy_ref_id'] === '41'){
      $data['ref_number'] = $data['ref_number_po'];
      $res['data']['po_number_list'] = getAllPOIMList('po')['data'];
      unset($data['ref_number_po']);
   }//End if condition

   if($data['refBy_ref_id'] === '42'){
      $data['ref_number'] = $data['ref_number_im'];
      $res['data']['im_number_list'] = getAllPOIMList('im')['data'];
      unset($data['ref_number_im']);
   }//End if condition

   if($data['refBy_ref_id'] === '43'){
      $data['ref_number'] = $data['ref_number_lot'];
      $res['data']['lot_number_list'] = getAllLOTList()['data'];
      unset($data['ref_number_lot']);
   }//End if condition

   if($data['group_ref_id']){
      $res['data']['groupEXPAcRefIds'] = getExpensesAcByGroup($data['group_ref_id'],$data['paid_to_multi_ref_id'])['data'];
   }//End if condition
   
   $data['amount'] = (int) $data['amount'];

   $getGJId = dbQuery("SELECT id FROM $gj_log_table WHERE ex_ref_id = '$value'");
   $data['gj_log_id'] = @$getGJId['data'][0]['id'];

   $getEXPId = dbQuery("SELECT id,link_ids_rows FROM $po_so_amount_table WHERE ex_ref_id = '$value'");
   $data['exp_id'] = @$getEXPId['data'][0]['id'];
   $data['exp_row_ids'] = @$getEXPId['data'][0]['link_ids_rows'];


   $res['formValues'] = $data;
   unset($res['formValues']['key']);

} //End if condition
// print_rp($res);
echo json_encode($res,true);
