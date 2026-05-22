<?php

#Getting total amount of purchase
$amount = array();
$price = explode(',', $supVar['purchase_price']);
$quantity = explode(',', $supVar['quantity']);
foreach ($price as $k => $vl) {$amount[] = $price[$k] * $quantity[$k];} //End foreach
$supVar['amount'] = array_sum($amount);

#Set credir narration for makeGJNarration function
$credirNarration = ($supVar['seller_ref_id'] == $cash_ref_id) ? 'cash' : 'seller';

#Set $trData variable for GJ Narration
$trData = array_merge($data,$supVar);
//print_r($trData);die();
$nrData = $_SESSION['dst']['form']['po']['gjNarration'];
$gjArr = array(
  'id' => @$gjId,
  'gj_date' => date('Y-m-d', strtotime($data['por_date'])),
  'gj_ref_no' => $supVar['po_number'],
  'po_ref_id' => $insertedIdPO,
  'por_ref_id' => $insertedIdPOR,
  'company_ref_id' => $supVar['buyer_as_company_ref_id'],
  'branch_ref_id' => $supVar['branch_ref_id'],
  'debit' => array(array($supVar['ac_ref_id'],$supVar['amount'],makeGJNarration($trData,$nrData['purchase']))),
  'credit' => array(array($supVar['seller_ref_id'],$supVar['amount'],makeGJNarration($trData,$nrData[$credirNarration]))),
  'type' => 'PO'
);

/*
Debit Credit Format : array(account title,amount,desc)
array(
    'id' => 
    'po_ref_id' => 8
    'por_ref_id' => 
    'debit' => array(array(3,284650,'This is demo desc debit'))
    'credit' => array(
            array(10,500,'This is sukri desc'),
            array(11,900,'This is brokery desc'),
            array(10,500,'This is brokery desc'),
            array(11,750,'This is brokery desc'),
            array(10,2000,'This is brokery desc'),
            array(7,280000,'This is demo desc credit')
        )
    );
*/
//print_r($gjArr);die();
$entryRes = makeGJEntries($gjArr);
//print_r($entryRes);
if($entryRes['status']){dbQuery("UPDATE $por_table SET gj_log_ref_id = '".$entryRes['id']."' WHERE id = '$insertedIdPOR'");}//End if condition

?>