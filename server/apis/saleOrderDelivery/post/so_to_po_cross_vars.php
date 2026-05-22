<?php
   $newPost = array();
   $newPost['id'] = @$_POST['cross_por_ref_id'];
   $newPost['receiving_mode'] = 'by_so';
   $newPost['por_date'] = $_POST['sor_date'];
   $newPost['cross_sor_quantity'] = $_POST['cross_por_quantity'];
   $newPost['cross_so_ref_id'] = $_POST['so_ref_id'];
   $newPost['cross_sor_ref_id'] = $sor_ref_id;
   $newPost['cross_sor_gj_log_ref_id'] = $gjId;   
   $newPost['cross_by'] = $cross_by;
   $newPost['po_ref_id'] = $_POST['cross_po_ref_id'];
   $newPost['no_of_bags'] = $_POST['no_of_bags'];
   $newPost['truck_number'] = $_POST['truck_number'];
   $newPost['loader_ref_id'] = $_POST['loader_ref_id'];
   $newPost['transporter_ref_id'] = $_POST['transporter_ref_id'];
   $newPost['remarks'] = $_POST['remarks'];
   $newPost['lot_details'] = array();
   $newPost['isSukriEdit'] = $_POST['isSukriEdit'];

   $data = dbQuery("SELECT brokery_details_json,sukriType,sukriRatio,sukriFixed,allowSukri,purchase_price,quantity FROM $po_table WHERE id = '".$newPost['po_ref_id']."'");
   $data = $data['data'][0];

   #Set Broker Name
   if($data['brokery_details_json']){
      $data['brokery_details_json'] = json_encode(getBrokerNameAndTypeMultiFieldJSON($data['brokery_details_json']));
   }//End if condition

   #Set Brokery ans Sukri
   $amount = ((int) $data['purchase_price'] * (int) $newPost['cross_sor_quantity']);
   $brokery = calculateBrokeryAndSukriPOSO($data['brokery_details_json'],$amount,$newPost['no_of_bags'],$newPost['cross_sor_quantity'],$data['allowSukri'],$data['sukriType'],$data['sukriRatio'],$data['sukriFixed'],$data['quantity']);
   $newPost['sukri'] = $data['allowSukri'] === 'true' ? @$brokery['sukri'] : '';
   $newPost['totalBrokery'] = @$brokery['total'];
   $newPost['eachBrokery'] = @$brokery['each'];

   #Set on Account qty_in to qty_out
   $on_account_qty = json_decode($supVar['on_account_qty'],true);
   foreach($on_account_qty as $k => $v){$on_account_qty[$k]['qty_in'] = $on_account_qty[$k]['qty_out'];unset($on_account_qty[$k]['qty_out']);}
   $supVar['on_account_qty'] = json_encode($on_account_qty);


   $newPost['support'] = array(
      'received_qty' => $supVar['paid_qty'],
      'receivable_qty' => getPORemainingQuantity($newPost['po_ref_id']),#Get PO Receivable quantity
      'lotQtyIds' => '',
      'on_account_qty' => $supVar['on_account_qty'],
      'cross' => 'false',//To avoid infinite crossing
      'amount' => $amount,
      'brokery' => json_encode($brokery),
      'gj_log_ref_id' => @$_POST['cross_por_gj_log_ref_id'],
      'buyer_as_company_ref_id' => $supVar['seller_as_company_ref_id']
   );

   $newPost['support'] = json_encode($newPost['support']);
   $_POST = $newPost;
   $cross = true;
   // print_rp($newPost);
   // print_rp($_POST);
   // print_rp($supVar);
   // die();

   include './purchaseOrderReceive/post/index.php';
    
   if($res['status']){
      $res = dbQuery("UPDATE $sor_table SET cross_por_ref_id = '$por_ref_id',cross_por_gj_log_ref_id = '$gjId' WHERE id = '$sor_ref_id'");
   }//End if condition

?>