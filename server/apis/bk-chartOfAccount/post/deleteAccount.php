<?php

$acId = $value;
//$im_table = "bi_im";
$tableArr = array(
    $po_table => array('name' => 'PO Form', 'number' => 'po_number', 'col' => array('ac_ref_id', 'seller_ref_id', 'broker_ref_id', 'on_account_ref_id')),
    $so_table => array('name' => 'SO Form', 'number' => 'so_number', 'col' => array('ac_ref_id', 'buyer_ref_id', 'broker_ref_id')),
    $py_table => array('name' => 'PY Form', 'number' => 'tr_code', 'col' => array('paid_to_ref_id', 'paid_from_ref_id')),
    $re_table => array('name' => 'RE Form', 'number' => 'tr_code', 'col' => array('received_from_ref_id', 'received_in_ref_id')),
    $ch_table => array('name' => 'CH Book', 'number' => 'tr_code', 'col' => array('cheque_from_ref_id', 'cheque_to_ref_id')),
    $gj_entries_table => array('name' => 'GJ Entries', 'number' => 'gj_ref_no', 'col' => array('gjt.account_ref_id')),
);

$usedList = array();
foreach ($tableArr as $k => $vl) {
    $col = array();
    foreach ($vl['col'] as $v) {$col[] = "$v = '$acId'";} //End foreach
    if ($gj_entries_table == $k) {
        $res = dbQuery("SELECT gj." . $vl['number'] . " FROM $k AS gjt INNER JOIN $gj_log_table AS gj ON gjt.gj_log_ref_id = gj.id WHERE (" . implode(' OR ', $col).") AND gj.gj_ref_no LIKE 'GJ-%'");
    } else {
        $res = dbQuery("SELECT " . $vl['number'] . " FROM $k WHERE " . implode(' OR ', $col));
    } //End if condition
    if ($res['status']) {
        foreach ($res['data'] as $p) {
            $usedList[$vl['name']][] = $p[$vl['number']];
        } //End foreach
    } //End if condition
} //End foreach
//print_rp($usedList);

if(!(sizeof($usedList) > 0)){
  $res = dbQuery("DELETE FROM $coa_table WHERE id = $acId");
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successMsg'] = "Account(s) has been deleted successfully";
}else{
  $res = array('status' => true, 'data' => $usedList, 'failedDeleteStatus' => true, 'msgTitle' => 'Account cannot be deleted, because it\'s used in the following module(s).');
}//End if condition

echo json_encode($res);