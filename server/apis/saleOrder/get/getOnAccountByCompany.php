<?php
   $acId = $_GET['acid'];
   $itemId = $_GET['itemid'];
   $vrid = $_GET['vrid'];
   $orid = $_GET['orid'];
   $coid = $_GET['coid'] ? explode('=>',$_GET['coid'])[0] : '';
   $brid = ((@$_GET['brid'] AND @$_GET['brid'] !== 'false') ? $_GET['brid'] : '');
   $soid = @$_GET['soid'];

   //@ Get all available qty from PO 
   $onAcc_data = getOnAccountByCompanyOriginVarietyItemAndContractPO($acId,$itemId,$vrid,$orid,$coid,$brid);
   $onAccountList = $onAcc_data['data']['onAccountList'];
   // print_rp($onAccountList);

   //@ Get qty from SO of same contract with same item and other info (Remove Pending and Partial SO from onAccountList - not Delivered and not Deleted)
   $deliveredSOId = [];
   $query = "SELECT id,on_acc_buyer_reduce_id,on_acc_buyer_reduce_qty,status FROM $so_table WHERE ac_ref_id = '$acId' AND item_ref_id = '$itemId' AND variety_ref_id = '$vrid' AND origin_ref_id = '$orid' AND seller_as_company_ref_id = '$coid' AND branch_ref_id = '$brid' AND status != 'deleted' AND COALESCE(quantity_close, '') != 'true'";
   $pdo_res = executePDO($query);
   while($row = $pdo_res['data']->fetch()){
      // print_r($row);
      foreach(explode(',',$row['on_acc_buyer_reduce_id']) as $ky => $vl){
         //# Check and reduce available SO qty from PO qty by id
         foreach($onAccountList as $k => $oav){
            if($oav['id'] === $vl AND $row['status'] !== 'delivered'){
               $qty = explode(',',$row['on_acc_buyer_reduce_qty']);
               if($soid !== $row['id']){//If SO in edit mode
                  $onAccountList[$k]['quantity'] = ($onAccountList[$k]['quantity'] - $qty[$ky]);
               }//End if condition
            }//End if condition
            //@ Save Delivered SO Id for removing from onAccountList
            if($row['status'] === 'delivered'){$deliveredSOId[] = $row['id'];}
         }//End foreach
      }//End foreach
   }//End while loop
   // print_rp($onAccountList);

   //@ Get delivered qty from po_so_on_account_table and remove from onAccountList 
   if(sizeof($deliveredSOId) > 0){
      $query = "SELECT so_ref_id,qty_out,on_account_ref_id FROM $po_so_on_account_table WHERE so_ref_id IN (".implode(',',array_unique($deliveredSOId)).")";
      $pdo_res = executePDO($query);
      while($row = $pdo_res['data']->fetch()){
         //print_r($row);
         foreach($onAccountList as $k => $oav){
            if($oav['id'] === $row['on_account_ref_id']){
               $onAccountList[$k]['quantity'] = ($onAccountList[$k]['quantity'] - $row['qty_out']);
            }//End if condition
         }//End foreach
      }//End while loop
      // print_rp($onAccountList);
   }//End if condition  


   //@ If SO in edit mode then add reduced quantity in list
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
   
   //@ Remove empty values (If buyer has no value to reduce)
   foreach($onAccountList as $k =>  $value){if($value['quantity'] <= 0){unset($onAccountList[$k]);}}//End foreach   

   $onAcc_data['data']['onAccountList'] = array_values($onAccountList);
   $onAcc_data['data']['totalQuantity'] = multidimensional_array_sum_by_key($onAcc_data['data']['onAccountList'],'quantity');
   //print_rp($onAcc_data);


   if(@!$not_json){
      echo json_encode($onAcc_data);
   }else{
      $onAcc_data = $onAcc_data['data'];
   }//End if condition


  // echo json_encode($onAcc_data);

?>