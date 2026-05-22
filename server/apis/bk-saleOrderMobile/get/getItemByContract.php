<?php
   $item_data = getItemFromContractSO($value);
   #Check if there is more then single item or not
   if(checkArrSingleLength($item_data)){//If it's single
      $it_id = $item_data['data'][0]['id'];//Set item id
      $item_data['single_data']['item_single_data'] = $item_data['data'];//Set item data
      unset($item_data['data']);//Remove data value

      $var_data = getVarietyByItemAndContract($value,$it_id);//Get variety by item
      if(checkArrSingleLength($var_data)){//If it's single
         $var_id = $var_data['data'][0]['id'];//Set variety id
         $item_data['single_data']['variety_single_data'] = $var_data['data'];//Set variety data
         
         $ori_data = getOriginByVarietyItemAndContract($value,$it_id,$var_id);
         if(checkArrSingleLength($ori_data)){//If it's single
            $ori_id = $ori_data['data'][0]['id'];//Set origin id
            $item_data['single_data']['origin_single_data'] = $ori_data['data'];//Set origin data
            $com_data = getCompanyByVarietyItemOriginAndContract($value,$it_id,$var_id,$ori_id);
            $item_data['single_data']['company_data'] = $com_data['data'];
         }//End if condition
      }//End if condition
   }//End if condition

   if(@!$not_json){
      echo json_encode($item_data);
   }else{
      if(@$item_data['single_data']){
         $item_data = $item_data['single_data']['item_single_data'];
      }else{
         $item_data = $item_data['data'];
      }//End if condition
   }//End if condition
   
?>