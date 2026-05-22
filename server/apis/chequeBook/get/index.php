<?php
$res = array();
$res['status'] = true;

#Getting Data from COA for different list
$COAData = getCOAByCatId('1,2,3,4,5,6,8','id,ac_name,ac_category_ref_id',true);//Get All (including account with quantity_close true value)
//print_r($COAData);
$res['data']['cheque_from'] = array_unique_multidimensional_by_key(array_merge($COAData['1'],$COAData['2'],$COAData['3'],$COAData['4'],$COAData['6'],$COAData['8']),'id');
$res['data']['cheque_to'] = array_unique_multidimensional_by_key(array_merge($COAData['5'],$COAData['1'],$COAData['2'],$COAData['3'],$COAData['6'],$COAData['8']),'id');
$res['data']['general_bank_list'] = getGeneralBankList();

#Getting Data from Dropdown Table for various list
//$dropdownData = getDropdownByListName('py_ref_list,ch_pay_against_ref');
//$res['data']['rec_against_ref_list'] = $dropdownData['ch_pay_against_ref'];
//$res['data']['so_im_list'] = getRemainSOList();
//$res['data']['pay_against_ref_list'] = $dropdownData['py_ref_list'];
//$res['data']['po_im_list'] = getRemainPOList();

$res['data']['tr_code'] = getNewCHTrCode();

#if has id then get data
if (@$value) {
   $data = dbQuery("
      SELECT id,tr_code,tr_date,user_br_ref_id,cheque_date,amount,cheque_number,cheque_bank_ref_id,cheque_from_ref_id,cheque_to_ref_id,received_against,received_against_json AS received_against_data,pay_against,pay_against_json AS pay_against_data,posted_date,return_date,remarks,narration_credit,narration_debit
      FROM $ch_table 
      WHERE id = '$value'
   ");
    //print_r($data);
   $data = $data['data'][0];
   $data['received_against'] = $data['received_against'] ? $data['received_against'] : '';
   $data['cheque_to_ref_id'] = $data['cheque_to_ref_id'] ? $data['cheque_to_ref_id'] : '';

   #Get General Journal Entry id
   $getGJId = dbQuery("SELECT id FROM $gj_log_table WHERE ch_ref_id = '$value'");
   $data['gj_log_id'] = @$getGJId['data'][0]['id'];

   #Get ids from amount table
   $getPYREAId = dbQuery("SELECT ch_rec_link_ids_rows,ch_pay_link_ids_rows,link_ids_rows FROM $po_so_amount_table WHERE ch_ref_id = '$value'");
   if(sizeof($getPYREAId['data']) > 0){
      foreach($getPYREAId['data'] as $v){
         if(@$v['ch_rec_link_ids_rows']){$data['rec_ids'] = $v['ch_rec_link_ids_rows'];}
         if(@$v['ch_pay_link_ids_rows']){$data['pay_ids'] = $v['ch_pay_link_ids_rows'];}
      }//End foreach
      $data['repy_row_ids'] = @$getPYREAId['data'][0]['link_ids_rows'];
   }//End if condition

   $res['formValues'] = $data;
   unset($res['formValues']['key']);

} //End if condition

//$res['data'] = '';
echo json_encode($res,true);
