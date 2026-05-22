<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   $supVar = json_decode($data['support'],true);
   unset($data['support']);
  //  print_r($data);print_r($supVar);die();

   $data['por_date'] = date('d-m-Y', strtotime($data['por_date']));

   include './purchaseOrderReceive/post/includes/1_lot_details.php';
   include './purchaseOrderReceive/post/includes/2_set_status.php'; #- $lotQtyIds, $status

   if($data['receiving_mode'] === 'by_so'){
    $cross_by = @$cross_by ? $cross_by : 'po';
    $data['cross_by'] = $cross_by;
    unset($data['lot_details']);
   }else{
		unset($data['cross_so_ref_id']);
    unset($data['cross_sor_quantity']);
	 }//End if condition

   if(!@$data['remarks']){$data['remarks'] = '';}
  
   #Get PO Data
   $poData = getPODetails($data['po_ref_id'])['data'];
	 unset($poData['id']);//Remove id to avoid conflict in merging
   $supVar = array_merge($supVar,$poData);
   $supVar['amount'] = ($supVar['received_qty'] * $supVar['purchase_price']);


	//  include './purchaseOrderReceive/post/po_to_so_cross_vars.php';die();
   include './purchaseOrderReceive/post/includes/4_make_general_entries.php';

   if($res['status']){

		#GJ Entry details to add in POR
		$data['gj_log_ref_id'] = $gjId;
		$data['gj_entry_all_debit_ref_ids'] = $gjAllDebit;
		$data['gj_entry_all_credit_ref_ids'] = $gjAllCredit;
		$data['gj_entry_desc_ref_id'] = $gjDescId;

		#Set last Entry column
		dbQuery("UPDATE $por_table SET last_partial = '' WHERE po_ref_id = '".$data['po_ref_id']."'");
		$data['last_partial'] = ($status === 'received') ? 'true' : '';
		$res = dbQuery('post', $data, $por_table);
		$por_ref_id = @$res['id'];
		//print_r($res);
		if($res['status']){

			#Update POR id in GJ Entries Table
			dbQuery("
				UPDATE $gj_log_table SET por_ref_id = '$por_ref_id' WHERE id = '$gjId';
				UPDATE $gj_entries_table SET por_ref_id = '$por_ref_id' WHERE gj_log_ref_id = '$gjId';
			");

			#Avoid values like 1%0 to use in below includes
			$item_ref_id = explode('%',$supVar['item_ref_id']);
			$variety_ref_id = explode('%',$supVar['variety_ref_id']);
			$origin_ref_id = explode('%',$supVar['origin_ref_id']);

			#Update status in PO table---------------------------#
			$res = dbQuery("UPDATE $po_table SET status = '$status' WHERE id = '".$data['po_ref_id']."'");
			include './purchaseOrderReceive/post/includes/3_add_update_lot_table.php';
			// include './purchaseOrderReceive/post/includes/4_make_general_entries.php';
			include './purchaseOrderReceive/post/includes/5_add_in_on_account_table.php';
			include './purchaseOrderReceive/post/includes/5_1_add_in_amount_table.php';

			//Cross by PO to SO
			if($data['receiving_mode'] === 'by_so' AND $supVar['cross'] === 'true') {
				include './purchaseOrderReceive/post/po_to_so_cross_vars.php';
				die();//If it's crosses then response will be delivered from above include
			}//End if condition

			$res['successNotify'] = true;
			$res['successNotifyType'] = 'notify';
			
			if(@$data['id']){
				$res['successMsg'] = @$cross ? 'SO PO Cross update successfully' : 'PO Receive has been updated successfully';
			}else{
				$res['successMsg'] = @$cross ? 'SO PO Cross added successfully' : 'PO Receive has been added successfully';
			}//End if condition

		}//End if condition
  }//End if condition
  echo json_encode($res);