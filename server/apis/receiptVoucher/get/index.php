<?php
$res = array();
$res['status'] = true;

#Getting Data from COA for different list
$COAData = getCOAByCatId('1,2,3,4,5,6,8','id,ac_name,ac_category_ref_id',true);//Get All (including account with quantity_close true value)
//print_r($COAData);
$res['data']['received_from'] = array_unique_multidimensional_by_key(array_merge($COAData['1'],$COAData['2'],$COAData['3'],$COAData['4'],$COAData['5'],$COAData['6'],$COAData['8']),'id');
$res['data']['received_in'] = array_unique_multidimensional_by_key(array_merge(array(array('id' => $cash_ref_id, 'ac_name' => 'Cash')),$COAData['5'],$COAData['1'],$COAData['2'],$COAData['3'],$COAData['6'],$COAData['8']),'id');
$res['data']['tr_code'] = getNewRETrCode();

#if has id then get data
if (@$value) {
   $data = dbQuery("
      SELECT id,tr_code,user_br_ref_id,re_date,amount,received_from_ref_id,received_in_ref_id,received_against,received_against_json AS rec_against_data,pay_against,pay_against_json AS pay_against_data,remarks
      FROM $re_table 
      WHERE id = '$value'
   ");
    //print_r($data);
   $data = $data['data'][0];
   $data['received_against'] = $data['received_against'] ? $data['received_against'] : '';
   $data['received_in_ref_id'] = $data['received_in_ref_id'] ? $data['received_in_ref_id'] : '';

   if(!$data['received_against']){$data['rec_against_data'] = '';}
   if(!$data['pay_against']){$data['pay_against_data'] = '';}


   #Get General Journal Entry id
   $getGJId = dbQuery("SELECT id FROM $gj_log_table WHERE re_ref_id = '$value'");
   $data['gj_log_id'] = @$getGJId['data'][0]['id'];

   #Get ids from amount table
   $getPYREAId = dbQuery("SELECT re_rec_link_ids_rows,re_pay_link_ids_rows,link_ids_rows FROM $po_so_amount_table WHERE re_ref_id = '$value'");
   if(sizeof($getPYREAId['data']) > 0){
      foreach($getPYREAId['data'] as $v){
         if(@$v['re_rec_link_ids_rows']){$data['rec_ids'] = $v['re_rec_link_ids_rows'];}
         if(@$v['re_pay_link_ids_rows']){$data['pay_ids'] = $v['re_pay_link_ids_rows'];}
      }//End foreach
      $data['repy_row_ids'] = @$getPYREAId['data'][0]['link_ids_rows'];
   }//End if condition


   $res['formValues'] = $data;
   unset($res['formValues']['key']);

} //End if condition

//$res['data'] = '';
echo json_encode($res,true);
