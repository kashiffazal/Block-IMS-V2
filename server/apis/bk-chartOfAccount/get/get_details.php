<?php  
   $res = dbQuery("SELECT item_details_json FROM $coa_table WHERE id = '$value'");
// print_rp($res);
   $itemDetails = $res['data'][0]['item_details_json'];
   $itemDetails = json_decode($itemDetails,true);
   //print_r($itemDetails);
   $response = array();
   foreach($itemDetails['item_ref_id'] as $key => $vl){
      $item_ref_id = $vl;
      $variety_ref_id = @$itemDetails['variety_ref_id'][$key] ? $itemDetails['variety_ref_id'][$key] : '0';
      $origin_ref_id = @$itemDetails['origin_ref_id'][$key] ? @$itemDetails['origin_ref_id'][$key] : '0';
      $res = dbQuery("
         SELECT it.item_name,
         vr.variety_title,
         ori.origin

         FROM $list_item_table AS it

         LEFT JOIN $list_variety_table AS vr
         ON $variety_ref_id = vr.id

         LEFT JOIN $list_origin_table AS ori
         ON $origin_ref_id = ori.id

         WHERE it.id = '$vl'
      ");
      $res['data'][0]['key'] = $key+1;
      $response[] = $res['data'][0];
   }//End foreach

   $res = array();
   $res['status'] = true;
   $res['data'] = $response;
   echo json_encode($res);
?>