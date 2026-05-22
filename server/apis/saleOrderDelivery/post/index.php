<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   $supVar = json_decode($data['support'],true);
   unset($data['support']);
  //  print_r($data);print_r($supVar);die();

   $data['sor_date'] = date('d-m-Y', strtotime($data['sor_date']));

   include './saleOrderDelivery/post/includes/1_lot_details.php';
   include './saleOrderDelivery/post/includes/2_set_status.php'; #- $lotQtyIds, $status
   
   if($data['delivery_mode'] === 'by_po'){
    $cross_by = @$cross_by ? $cross_by : 'so';
    $data['cross_by'] = $cross_by;
    unset($data['lot_details']);
   }else{
    unset($data['cross_po_ref_id']);
    unset($data['cross_por_quantity']);
   }//End if condition

  //  print_rp($data);die();

   if(!@$data['remarks']){$data['remarks'] = '';}
   
   #Get SO Data
   $soData = getSODetails($data['so_ref_id'])['data'];
	 unset($soData['id']);//Remove id to avoid conflict in merging
   $supVar = array_merge($supVar,$soData);
   $supVar['amount'] = ($supVar['paid_qty'] * $supVar['selling_price']);
   include './saleOrderDelivery/post/includes/4_make_general_entries.php';
   
   if($res['status']){

    #GJ Entry details to add in POR
		$data['gj_log_ref_id'] = $gjId;
		$data['gj_entry_all_debit_ref_ids'] = $gjAllDebit;
		$data['gj_entry_all_credit_ref_ids'] = $gjAllCredit;
		$data['gj_entry_desc_ref_id'] = $gjDescId;

    #Set last Entry column
		dbQuery("UPDATE $sor_table SET last_partial = '' WHERE so_ref_id = '".$data['so_ref_id']."'");
		$data['last_partial'] = ($status === 'delivered') ? 'true' : '';
    $res = dbQuery('post', $data, $sor_table);
    $sor_ref_id = $res['id'];
    //print_r($res);
    if($res['status']){

 			#Update SOR id in GJ Entries Table
			dbQuery("
        UPDATE $gj_log_table SET sor_ref_id = '$sor_ref_id' WHERE id = '$gjId';
        UPDATE $gj_entries_table SET por_ref_id = '$sor_ref_id' WHERE gj_log_ref_id = '$gjId';
      ");

      #Avoid values like 1%0 to use in below includes
      $item_ref_id = explode('%',$supVar['item_ref_id']);
      $variety_ref_id = explode('%',$supVar['variety_ref_id']);
      $origin_ref_id = explode('%',$supVar['origin_ref_id']);

      #Close PO if it's able to close (Will not show in some list at front-end)
      if($status == 'delivered'){
        quantityClosePO($supVar['ac_ref_id'],$item_ref_id[0],$variety_ref_id[0],$origin_ref_id[0]);
      }//End if condition

      #Update status in SO table---------------------------#
      $res = dbQuery("UPDATE $so_table SET status = '$status' WHERE id = '".$data['so_ref_id']."'");
      include './saleOrderDelivery/post/includes/3_add_update_lot_table.php';
      // include './saleOrderDelivery/post/includes/4_make_general_entries.php';
      include './saleOrderDelivery/post/includes/5_add_in_on_account_table.php';
      include './saleOrderDelivery/post/includes/5_1_add_in_amount_table.php';

      //Cross by SO to PO
      if($data['delivery_mode'] === 'by_po' AND $supVar['cross'] === 'true'){
        include './saleOrderDelivery/post/so_to_po_cross_vars.php';
        die();//If it's crosses then response will be delivered from above include
      }//End if condition

      $res['successNotify'] = true;
      $res['successNotifyType'] = 'notify';
      if(@$data['id']){
        $res['successMsg'] = @$cross ? 'PO SO Cross updated successfully' : 'SO Delivery has been updated successfully';
      }else{
        $res['successMsg'] = @$cross ? 'PO SO Cross added successfully' : 'SO Delivery has been added successfully';
      }//End if condition
    }//End if condition
  }//End if condition
   

   
  echo json_encode($res);
  
