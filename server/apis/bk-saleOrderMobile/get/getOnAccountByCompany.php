<?php
   $acId = $_GET['acid'];
   $itemId = $_GET['itemid'];
   $vrid = $_GET['vrid'];
   $orid = $_GET['orid'];
   $coid = $_GET['coid'];
   $brid = @$_GET['brid'];
   $soid = @$_GET['soid'];

   //Get all available qty from PO 
   $onAcc_data = getOnAccountByCompanyOriginVarietyItemAndContractPO($acId,$itemId,$vrid,$orid,$coid,$brid);
   $onAccountList = $onAcc_data['data']['onAccountList'];
//   print_r($onAccountList);

   //Get qty from SO of same contract with same item and other info
   $pdo_res = executePDO("SELECT id,on_acc_buyer_reduce_id,on_acc_buyer_reduce_qty FROM $so_table WHERE ac_ref_id = '$acId' AND item_ref_id = '$itemId' AND variety_ref_id = '$vrid' AND origin_ref_id = '$orid' AND seller_as_company_ref_id = '$coid' AND branch_ref_id = '$brid' AND COALESCE(quantity_close, '') != 'true'");
   while($row = $pdo_res['data']->fetch()){
      //print_r($row);
      foreach(explode(',',$row['on_acc_buyer_reduce_id']) as $ky => $vl){
         //Check and reduce available SO qty from PO qty by id
         foreach($onAccountList as $k => $oav){
            if($oav['id'] === $vl){
               $qty = explode(',',$row['on_acc_buyer_reduce_qty']);
               if($soid !== $row['id']){//If SO in edit mode
                  $onAccountList[$k]['quantity'] = ($onAccountList[$k]['quantity'] - $qty[$ky]);
               }//End if condition
            }//End if condition
         }//End foreach
      }//End foreach
   }//End while loop
   // print_r($onAccountList);


   //If SO in edit mode then add reduced quantity in list
   if(@$so_ref_id){
      $reduceJSON = json_decode($so_buyer_reduce_json,true);
      foreach($reduceJSON as $value){
         foreach($onAccountList as $ky => $vl){
            if($value['id'] === $vl['id']){
               $onAccountList[$ky]['quantity'] = ($onAccountList[$ky]['quantity'] + $value['reduceQty']);
            }//End if condition
         }//End foreach
      }//End foreach
   }//End if condition
   
   //Remove empty values (If buyer has no value to reduce)
   foreach($onAccountList as $k =>  $value){if($value['quantity'] <= 0){unset($onAccountList[$k]);}}//End foreach   

   $onAcc_data['data']['onAccountList'] = array_values($onAccountList);
   $onAcc_data['data']['totalQuantity'] = multidimensional_array_sum_by_key($onAcc_data['data']['onAccountList'],'quantity');
   //print_r($onAcc_data);


   if(@!$not_json){
      echo json_encode($onAcc_data);
   }else{
      $onAcc_data = $onAcc_data['data'];
   }//End if condition


  // echo json_encode($onAcc_data);

?>