<?php
  //Remove all previous lot and add new lots data on update on same po and por
  $lotQtyIds = explode(",", $lotQtyIds);
  foreach ($lotQtyIds as $key => $vl) {$res = dbQuery("DELETE FROM $lot_quantity_table WHERE id = '$vl'");} //End foreach
  #Insert all lot quantity one by one (lot could be more then one)
  $lotQuantityArr = explode(",", $data['lot_quantity']);
  foreach ($item as $key => $vl) {
      $lotData = array(
          'lot_ref_id' => $data['lot_ref_id'],
          'godown_ref_id' => $data['godown_ref_id'],
          'ac_ref_id' => $supVar['ac_ref_id'],
          'quantity_in' => $lotQuantityArr[$key],
          'company_ref_id' => $supVar['buyer_as_company_ref_id'],
          'branch_ref_id' => $supVar['branch_ref_id'],
          'item_ref_id' => $item[$key],
          'model_ref_id' => $model[$key],
          'brand_ref_id' => $brand[$key],
          'variety_ref_id' => $variety[$key],
          'po_ref_id' => $insertedIdPO,
          'por_ref_id' => $insertedIdPO
      );
      $res = dbQuery('post', $lotData, $lot_quantity_table);
  } //End foreach
?>