<?php
#If there is a cash transaction then avoid amount entries
if ($supVar['seller_ref_id'] !== $cash_ref_id) {

    //Remove all previous po amount and add new amount data on update on same po and por
    $poAmountId = explode(",", $poAmountId);
    foreach ($poAmountId as $key => $vl) {$res = dbQuery("DELETE FROM $po_so_amount_table WHERE id = '$vl'");} //End foreach
    foreach ($item as $key => $vl) {
        $temp = array(
            'po_ref_id' => $insertedIdPO,
            'por_ref_id' => $insertedIdPOR,
            'company_ref_id' => $supVar['buyer_as_company_ref_id'],
            'branch_ref_id' => $supVar['branch_ref_id'],
            'seller_ref_id' => $supVar['seller_ref_id'],
            'item_ref_id' => $item[$key],
            'model_ref_id' => $model[$key],
            'brand_ref_id' => $brand[$key],
            'variety_ref_id' => $variety[$key],
            'ac_ref_id' => $supVar['ac_ref_id'],
            'amount_in' => ($price[$key] * $quantity[$key]),
        ); //End foreach
        $res = dbQuery('post', $temp, $po_so_amount_table);
    } //End foreach
} //End if condition
