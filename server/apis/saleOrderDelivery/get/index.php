<?php
$res = array();
$res['status'] = true;
$res['data']['loader'] = getLoaderList();
$res['data']['transporter'] = getTransporterList();

if($_GET['soid'] AND $_GET['soid'] !== 'false'){
   $res['data']['godown'] = getGodownListForSOR($_GET['soid']);
   $res['data']['payable_qty'] = getSORemainingQuantity($_GET['soid']);#Get SO payable quantity
}//End if condition

if($_GET['sodetails'] AND $_GET['sodetails'] !== 'false' AND $_GET['soid'] !== 'false'){
   $soRes = getSODetails($_GET['soid']);
   $res['data']['detailData'] = $soRes['data'];
}//End if condition

if($_GET['sorid'] AND $_GET['sorid'] !== 'false'){
   #Get POR data from db
   $data = dbQuery("SELECT id,gj_log_ref_id,sor_date,delivery_mode,godown_ref_id,no_of_bags,truck_number,loader_ref_id,transporter_ref_id,isSukriEdit,sukri,remarks,cross_por_quantity,cross_po_ref_id,cross_por_ref_id,cross_por_gj_log_ref_id,lot_quantity,lot_details_json AS lot_details FROM $sor_table WHERE id = '".$_GET['sorid']."'");
   $data = $data['data'][0];
   if($data['delivery_mode'] === 'by_godown'){
      $sorLotQuantity = array_sum(explode(',',$data['lot_quantity']));
      #Get ids from lot quantity table to update -------------------#
      $lotQuantityIds = dbQuery("SELECT id FROM $lot_quantity_table WHERE sor_ref_id = '".$_GET['sorid']."'");
      $lotQtyId = array();
      foreach($lotQuantityIds['data'] as $vl){$lotQtyId[] = $vl['id'];}//End foreach
      $res['data']['lotQtyIds'] = implode(',',$lotQtyId);
      #----------------------------------------------------------#
   }//End if condition

   #Get SO List if it was crossed
   if($data['delivery_mode'] == 'by_po'){
      $sorLotQuantity = $data['cross_por_quantity'];
      $cont = $res['data']['detailData']['ac_ref_id'];
      $item = $res['data']['detailData']['item_ref_id'];
      $vari = $res['data']['detailData']['variety_ref_id'];
      $orig = $res['data']['detailData']['origin_ref_id'];
      $comp = $res['data']['detailData']['seller_as_company_ref_id'];
      $bran = @$res['data']['detailData']['branch_ref_id'];
      $poid = $data['cross_po_ref_id'];
      $porid = $data['cross_por_ref_id'];
      $poList = getRemainingPOListCross($cont,$item,$vari,$orig,$comp,$bran,$poid,$porid);
      //print_r($poList);
      $res['data']['po_list'] = $poList['data'];
   }//End if condition

   $res['data']['payable_qty'] = ($res['data']['payable_qty'] + $sorLotQuantity);

   #Get ids from PO on account table to update -------------------#
   $onAcIds = dbQuery("SELECT id FROM $po_so_on_account_table WHERE sor_ref_id = '".$_GET['sorid']."'");
   $oaId = array();
   foreach($onAcIds['data'] as $vl){$oaId[] = $vl['id'];}//End foreach
   $res['data']['oaIds'] = implode(',',$oaId);
   #----------------------------------------------------------#

   #Get id from SO amount table to update -------------------#
   $soAmountId = dbQuery("SELECT id FROM $po_so_amount_table WHERE sor_ref_id = '".$_GET['sorid']."'");
   $res['data']['soAmountId'] = $soAmountId['data'][0]['id'];
   #----------------------------------------------------------#

   #Get id from GJ table to update -------------------#
   $res['data']['gj_log_ref_id'] = $data['gj_log_ref_id'];
   #----------------------------------------------------------#


   unset($data['key']);
   unset($data['gj_log_ref_id']);
   unset($data['lot_quantity']);
   $res['data']['sorData'] = $data;

}//End if condition

echo json_encode($res);
