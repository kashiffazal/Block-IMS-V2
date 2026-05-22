<?php

// $k = getOriginByVarietyItemAndContract($_GET['acid'],$_GET['itemid'],'20');
// print_r($k);
// die();


   $var_data = getVarietyByItemAndContract($_GET['acid'],$_GET['itemid']);
   //print_r($var_data);
   #Check if there is more then single item or not
   if(checkArrSingleLength($var_data)){//If it's single
      $var_id = $var_data['data'][0]['id'];//Set variety id
      $var_data['single_data']['variety_single_data'] = $var_data['data'];//Set variety data
      unset($var_data['data']);//Remove data value
      $ori_data = getOriginByVarietyItemAndContract($_GET['acid'],$_GET['itemid'],$var_id);
      if(checkArrSingleLength($ori_data)){//If it's single
         $ori_id = $ori_data['data'][0]['id'];//Set origin id
         $var_data['single_data']['origin_single_data'] = $ori_data['data'];//Set origin data
         $com_data = getCompanyByVarietyItemOriginAndContract($_GET['acid'],$_GET['itemid'],$var_id,$ori_id);
         $var_data['single_data']['company_data'] = $com_data['data'];
      }//End if condition
   }//End if condition

   //echo json_encode($var_data);

   if(@!$not_json){
      echo json_encode($var_data);
   }else{
      if(@$var_data['single_data']){
         $var_data = $var_data['single_data']['variety_single_data'];
      }else{
         $var_data = $var_data['data'];
      }//End if condition
   }//End if condition

?>