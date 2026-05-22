<?php
#Update lot quantity table for in our balance ------#
if ($_POST['delivery_mode'] === 'by_godown') {
    #Insert all lot quantity one by one (lot could be more then one)
    $lotNumberArr = explode(",", $data['lot_ref_id']);
    $lotQuantityArr = explode(",", $data['lot_quantity']);
    $lotQtyIds = explode(",", $lotQtyIds);
    $loopVar = maxLengthArray($lotQtyIds, $lotNumberArr);

    foreach ($loopVar as $key => $vl) {
        $lotData = array(
            'lot_ref_id' => @$lotNumberArr[$key],
            'godown_ref_id' => $data['godown_ref_id'],
            'ac_ref_id' => $supVar['ac_ref_id'],
            'quantity_out' => @$lotQuantityArr[$key],
            'company_ref_id' => $supVar['seller_as_company_ref_id'],
            'branch_ref_id' => $supVar['branch_ref_id'],
            'item_ref_id' => $item_ref_id[0],
            'variety_ref_id' => $variety_ref_id[0],
            'origin_ref_id' => $origin_ref_id[0],
            'so_ref_id' => $data['so_ref_id'],
            'sor_ref_id' => $sor_ref_id,
            'id' => @$lotQtyIds[$key],
        );
        #If one or more lot is removed with Less btn in front-end then remove it from DB
        if (isset($lotQtyIds[$key]) and !isset($lotQuantityArr[$key])) {
            $res = dbQuery("DELETE FROM $lot_quantity_table WHERE id = '" . $lotQtyIds[$key] . "'");
        } else {
            #Otherwise update quantity
            $res = dbQuery('post', $lotData, $lot_quantity_table);
        } //End if condition
    } //End foreach
} //End if  condition
#If in edit 'Receiving Mode' is changed from 'by_godown' to 'by_po' then remove lot quantity if available before
if (($_POST['delivery_mode'] === 'by_po') and isset($lotQtyIds)) {
    $lotQtyIds = explode(",", $lotQtyIds);
    foreach ($lotQtyIds as $key => $vl) {$res = dbQuery("DELETE FROM $lot_quantity_table WHERE id = '$vl'");} //End foreach
} //End if condition
#---------------------------------------------------#