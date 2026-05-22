<?php

include './generalJournal/post/includes/narrationVarSetting.php';

$trData = array_merge($data,$supVar);
$nrData = $_SESSION['dst']['form']['gj']['gjNarration'];
//echo $gj_log_id;
// print_r($trData);
// print_r($nrData);die();

$gjArr = array(
   'id' => $gj_log_id,
   'gj_date' => date('Y-m-d', strtotime($data['gj_date'])),
   'gj_ref_no' => $data['tr_code'],
   'gj_ref_id' => $gjid,
   'company_ref_id' => $data['company_ref_id'],
   'branch_ref_id' => $data['branch_ref_id'],
   'is_default_company' => $data['is_default_company'],
   'debit' => array(),
   'credit' => array(),
   'type' => 'GJ'
);

// $debitArr = array();
// $creditArr = array();
foreach ($dt['account_title'] as $k => $item) {
    $trData['description'] = $dt['description'][$k];
    if($dt['debit'][$k]){
        $gjArr['debit'][] = array(
            $item,
            $dt['debit'][$k],
            makeGJNarration($trData,$nrData['debit'])
        );
    }//End if condition
    if($dt['credit'][$k]){
        $gjArr['credit'][] = array(
            $item,
            $dt['credit'][$k],
            makeGJNarration($trData,$nrData['credit'])
        );
    }//End if condition
}//End foreach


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
// print_r($gjArr);die();
$entryRes = makeGJEntries($gjArr);
if($entryRes['status']){
    dbQuery("
        UPDATE $gj_table 
        SET gj_log_ref_id = '".$entryRes['id']."'
        WHERE id = '$gjid'"
    );
}else{
    //@ Delete Entry if GJ could not be created
    if(!@$gj_log_id){dbQuery("DELETE FROM $gj_table WHERE id = '$gjid'");}
    $res = $entryRes;
}//End if condition
// print_r($entryRes);
