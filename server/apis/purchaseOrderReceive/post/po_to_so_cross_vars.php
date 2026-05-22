<?php
   $newPost = array();
   $newPost['id'] = @$_POST['cross_sor_ref_id'];
   $newPost['delivery_mode'] = 'by_po';
   $newPost['sor_date'] = $_POST['por_date'];
   $newPost['cross_por_quantity'] = $_POST['cross_sor_quantity'];
   $newPost['cross_po_ref_id'] = $_POST['po_ref_id'];
   $newPost['cross_por_ref_id'] = $por_ref_id;
   $newPost['cross_por_gj_log_ref_id'] = $gjId;   
   $newPost['cross_by'] = $cross_by;
   $newPost['so_ref_id'] = $_POST['cross_so_ref_id'];
   $newPost['no_of_bags'] = $_POST['no_of_bags'];
   $newPost['truck_number'] = $_POST['truck_number'];
   $newPost['loader_ref_id'] = $_POST['loader_ref_id'];
   $newPost['transporter_ref_id'] = $_POST['transporter_ref_id'];
   $newPost['remarks'] = $_POST['remarks'];
   $newPost['lot_details'] = array();
   $newPost['isSukriEdit'] = $_POST['isSukriEdit'];

   $data = dbQuery("SELECT brokery_details_json,on_acc_buyer_reduce_json,sukriType,sukriRatio,sukriFixed,allowSukri,selling_price,quantity FROM $so_table WHERE id = '".$newPost['so_ref_id']."'");
   $data = $data['data'][0];

   #Set Broker Name
   if($data['brokery_details_json']){
      $data['brokery_details_json'] = json_encode(getBrokerNameAndTypeMultiFieldJSON($data['brokery_details_json']));
   }//End if condition
   
   #Set Brokery and Sukri
   $amount = ((int) $data['selling_price'] * (int) $newPost['cross_por_quantity']);
   $brokery = calculateBrokeryAndSukriPOSO($data['brokery_details_json'],$amount,$newPost['no_of_bags'],$newPost['cross_por_quantity'],$data['allowSukri'],$data['sukriType'],$data['sukriRatio'],$supVar['sukriFixed'],$data['quantity']);
   $newPost['sukri'] = $data['allowSukri'] === 'true' ? @$brokery['sukri'] : '';
   $newPost['totalBrokery'] = @$brokery['total'];
   $newPost['eachBrokery'] = @$brokery['each'];

   #Set On Account Buyer and Reduce Type Name
   if($data['on_acc_buyer_reduce_json']){
      $onAccBuyerReduceJSON = getOnAccountReduceNameAndTypeFromJSON($data['on_acc_buyer_reduce_json']);
      
      #Set on Account qty_in to qty_out
      $on_account_qty = json_decode($supVar['on_account_qty'],true);
      foreach($on_account_qty as $k => $v){
         $on_account_qty[$k]['on_account_percentage'] = $onAccBuyerReduceJSON[$k]['reduceByPercentage'];
         $on_account_qty[$k]['qty_out'] = $on_account_qty[$k]['qty_in'];
         unset($on_account_qty[$k]['qty_in']);
      }//End foreach
      $supVar['on_account_qty'] = json_encode($on_account_qty);
      $data['on_acc_buyer_reduce_json'] = json_encode($onAccBuyerReduceJSON);
   }//End if condition

   $newPost['support'] = array(
      'paid_qty' => $supVar['received_qty'],
      'payable_qty' => getSORemainingQuantity($newPost['so_ref_id']),#Get SO payable quantity,
      'lotQtyIds' => '',
      'on_account_details' => $data['on_acc_buyer_reduce_json'],
      'on_account_qty' => $supVar['on_account_qty'],
      'cross' => 'false',//To avoid infinite crossing,
      'amount' => $amount,
      'brokery' => json_encode($brokery),
      'gj_log_ref_id' => @$_POST['cross_sor_gj_log_ref_id'],
      'seller_as_company_ref_id' => $supVar['buyer_as_company_ref_id']
   );

   $newPost['support'] = json_encode($newPost['support']);
   $_POST = $newPost;
   $cross = true;
   // print_rp($newPost);
   // print_rp($_POST);
   // print_rp($supVar);
   // die();

   include './saleOrderDelivery/post/index.php';
    
   if($res['status']){
      $res = dbQuery("UPDATE $por_table SET cross_sor_ref_id = '$sor_ref_id',cross_sor_gj_log_ref_id = '$gjId'  WHERE id = '$por_ref_id'");
   }//End if condition



?>