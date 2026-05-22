<?php
#Add SO Entries
if (@$data['received_against'] == '38') { //If SO is selected
    $amount = explode(',', $data['received_against_amount']);
    $soRefId = explode(',', $data['received_against_so_im_number']);
    $ids = array();
    $recids = @explode(',',@$rec_ids);
    foreach ($soRefId as $k => $v) {
        $re = amountTableSOReceive($v, $data['re_date'], $data['received_from_ref_id'], $amount[$k], @$res['id'], @$recids[$k], @$repy_row_ids,$gjEntriesData, 're_ref_id');
        $ids[] = $re['id'];
    } //End foreach
    $re = dbQuery("UPDATE $po_so_amount_table SET re_rec_link_ids_rows = '" . implode(',', $ids) . "' WHERE id IN (" . implode(',', $ids) . ")");
    //print_r($ids);
}else{
    if(@$rec_ids) {$re = dbQuery("DELETE FROM $po_so_amount_table WHERE re_rec_link_ids_rows = '$rec_ids'");}
} //End function

#Add PO Entries
if (@$data['pay_against'] == '11') { //If PO is selected
    $amount = explode(',', $data['pay_against_amount']);
    $poRefId = explode(',', $data['pay_against_po_im_number']);
    $ids = array();
    $payids = @explode(',',@$pay_ids);
    foreach ($poRefId as $k => $v) {
        $re = amountTablePOPayment($v, $data['re_date'], $data['received_in_ref_id'], $amount[$k], @$res['id'], @$payids[$k], @$repy_row_ids,$gjEntriesData, 're_ref_id');
        $ids[] = $re['id'];
    } //End foreach
    $re = dbQuery("UPDATE $po_so_amount_table SET re_pay_link_ids_rows = '" . implode(',', $ids) . "' WHERE id IN (" . implode(',', $ids) . ")");
    //print_r($ids);
}else{
    if(@$pay_ids) {$re = dbQuery("DELETE FROM $po_so_amount_table WHERE re_pay_link_ids_rows = '$pay_ids'");}
} //End function
