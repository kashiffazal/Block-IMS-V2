<?php
$res = array();
$res['status'] = true;

#Getting Data from COA for different list
$COAData = getCOAByCatId('1,2,3,4,5,6,7,8','id,ac_name',true);//Get All (including account with quantity_close true value)
//print_r($COAData);
$res['data']['paid_to_list'] = array_unique_multidimensional_by_key(array_merge($COAData['1'],$COAData['2'],$COAData['3'],$COAData['4'],$COAData['5'],$COAData['6'],$COAData['7'],$COAData['8']),'id');
$res['data']['paid_from_list'] = array_unique_multidimensional_by_key(array_merge(array(array('id' => $cash_ref_id, 'ac_name' => 'Cash')),$COAData['5']),'id');
// $res['data']['expenses_list'] = $COAData['7'];
$res['data']['tr_code'] = getNewPYTrCode();

#Getting Data from Dropdown Table for various list
//$dropdownData = getDropdownByListName('py_ref_list');
//$res['data']['ref_list'] = $dropdownData['py_ref_list'];
//$res['data']['po_im_number_list'] = getRemainPOList();

#if has id then get data
if (@$value) {
   $data = dbQuery("
      SELECT id,tr_code,user_br_ref_id,py_date,paid_to_ref_id,refBy_ref_id,ref_number_po,ref_number_im,paid_from_ref_id,amount,remarks,multi_remarks_json AS multi_remarks
      FROM $py_table
      WHERE id = '$value'
   ");
    //print_r($data);
   $data = $data['data'][0];
   
   if($data['refBy_ref_id'] === '11'){
      $data['ref_number'] = $data['ref_number_po'];
      unset($data['ref_number_po']);
   }//End if condition

   if($data['refBy_ref_id'] === '12'){
      $data['ref_number'] = $data['ref_number_im'];
      unset($data['ref_number_im']);
   }//End if condition

   $data['amount'] = (int) $data['amount'];


   //$data[''] = (int) $data['refBy_ref_id']
   // $data['amount'] = (int) $data['amount'];
   // if($data['refBy_ref_id'] === '11'){
   //    $data['ref_number'] = explode('-',$data['po_number']);
   //    $data['ref_number_year'] = $data['ref_number'][2];
   //    $data['ref_number'] = $data['ref_number'][1];
   //    $data['ref_number'] = (int) $data['ref_number'];
   // }//End if condition
   // unset($data['po_number']);


   $getGJId = dbQuery("SELECT id FROM $gj_log_table WHERE py_ref_id = '$value'");
   $data['gj_log_id'] = @$getGJId['data'][0]['id'];

   $getPYAId = dbQuery("SELECT id,link_ids_rows FROM $po_so_amount_table WHERE py_ref_id = '$value'");
   $data['pya_id'] = @$getPYAId['data'][0]['id'];
   $data['pya_row_ids'] = @$getPYAId['data'][0]['link_ids_rows'];


   $res['formValues'] = $data;
   unset($res['formValues']['key']);

} //End if condition

echo json_encode($res,true);
