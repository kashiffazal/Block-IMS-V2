<?php
$res = array();
$res['status'] = true;
$res['data']['godown'] = getGodownList();
$res['data']['loader'] = getLoaderList();
$res['data']['transporter'] = getTransporterList();

if($_GET['poid'] AND $_GET['poid'] !== 'false'){
   $res['data']['receivable_qty'] = getPORemainingQuantity($_GET['poid']);#Get PO receivable weight
}//End if condition

if($_GET['podetails'] AND $_GET['podetails'] !== 'false' AND $_GET['poid'] !== 'false'){
   $poRes = getPODetails($_GET['poid']);
   $res['data']['detailData'] = $poRes['data'];
}//End if condition

if($_GET['porid'] AND $_GET['porid'] !== 'false'){
   #Get POR data from db
   $data = dbQuery("SELECT id,gj_log_ref_id,por_date,receiving_mode,godown_ref_id,no_of_bags,truck_number,loader_ref_id,transporter_ref_id,isSukriEdit,sukri,remarks,cross_sor_quantity,cross_so_ref_id,cross_sor_ref_id,cross_sor_gj_log_ref_id,lot_quantity,lot_details_json AS lot_details FROM $por_table WHERE id = '".$_GET['porid']."'");
   // print_rp($data);
   $data = $data['data'][0];
   if($data['receiving_mode'] === 'by_godown'){
      $porLotQuantity = array_sum(explode(',',$data['lot_quantity']));
      #Get ids from lot quantity table to update -------------------#
      $lotQuantityIds = dbQuery("SELECT id FROM $lot_quantity_table WHERE por_ref_id = '".$_GET['porid']."'");
      $lotQtyId = array();
      foreach($lotQuantityIds['data'] as $vl){$lotQtyId[] = $vl['id'];}//End foreach
      $res['data']['lotQtyIds'] = implode(',',$lotQtyId);
   }//End if condition

   #Get SO List if it was crossed
   if($data['receiving_mode'] == 'by_so'){
      $porLotQuantity = $data['cross_sor_quantity'];
      $cont = $res['data']['detailData']['ac_ref_id'];
      $item = explode('%',$res['data']['detailData']['item_ref_id'])[0];
      $vari = explode('%',$res['data']['detailData']['variety_ref_id'])[0];
      $orig = explode('%',$res['data']['detailData']['origin_ref_id'])[0];
      $comp = $res['data']['detailData']['buyer_as_company_ref_id'];
      $bran = $res['data']['detailData']['branch_ref_id'];
      $soid = $data['cross_so_ref_id'];
      $sorid = $data['cross_sor_ref_id'];
      $soList = getRemainingSOListCross($cont,$item,$vari,$orig,$comp,$bran,$soid,$sorid);
      $res['data']['so_list'] = $soList['data'];
   }//End if condition   
   
   $res['data']['receivable_qty'] = strval($res['data']['receivable_qty'] + $porLotQuantity);

   #Get ids from PO on account table to update -------------------#
   $onAcIds = dbQuery("SELECT id FROM $po_so_on_account_table WHERE por_ref_id = '".$_GET['porid']."'");
   $oaId = array();
   foreach($onAcIds['data'] as $vl){$oaId[] = $vl['id'];}//End foreach
   $res['data']['oaIds'] = implode(',',$oaId);
   #----------------------------------------------------------#

   #Get id from PO amount table to update -------------------#
   $poAmountId = dbQuery("SELECT id FROM $po_so_amount_table WHERE por_ref_id = '".$_GET['porid']."'");
   $res['data']['poAmountId'] = @$poAmountId['data'][0]['id'];
   #----------------------------------------------------------#


   #Get id from GJ table to update -------------------#
   $res['data']['gj_log_ref_id'] = $data['gj_log_ref_id'];
   #----------------------------------------------------------#

   unset($data['key']);
   unset($data['gj_log_ref_id']);
   unset($data['lot_quantity']);
   $res['data']['porData'] = $data;

}//End if condition




echo json_encode($res);
