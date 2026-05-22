<?php
$trData = array_merge($data,$supVar);
$nrData = $_SESSION['dst']['form']['py']['gjNarration'];
//echo $gj_log_id;
//print_r($trData);
//print_r($nrData);die();

#Get category id to make relevant narration
$catId = getCatIdByAccountId($data['paid_from_ref_id']);
if(!$catId){
    $debitNR = $nrData['debit_cash'];
    $creditNR = $nrData['credit_cash'];
}//End if condition
if($catId){
    $debitNR = $nrData['debit_bank'];
    $creditNR = $nrData['credit_bank'];
}//End if condition

if(!@$trData['ref_number']){
    @$trData['ref_number'] = '';
    @$trData['item'] = '';
}//End if condition


$gjArr = array(
   'id' => $gj_log_id,
   'gj_date' => date('Y-m-d', strtotime($data['py_date'])),
   'gj_ref_no' => $data['tr_code'],
   'py_ref_id' => $pyid,
   'company_ref_id' => $data['company_ref_id'],
   'branch_ref_id' => $data['branch_ref_id'],
   'is_default_company' => $data['is_default_company'],
   //'company_ref_id' => $supVar['seller_ref_id'],
   'debit' => array(array($data['paid_to_ref_id'],$data['amount'],makeGJNarration($trData,$debitNR))),
   'credit' => array(array($data['paid_from_ref_id'],$data['amount'],makeGJNarration($trData,$creditNR))),
   'type' => 'PY'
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
//print_r($gjArr);
$entryRes = makeGJEntries($gjArr);
// print_r($entryRes);
$gjEntriesData = array();
$gjEntriesData[0] = $entryRes['id'];
$gjEntriesData[1] = implode(',',$entryRes['ids']['debit_ids']);
$gjEntriesData[2] = implode(',',$entryRes['ids']['credit_ids']);
$gjEntriesData[3] = $entryRes['ids']['credit_ids'][0];

if($entryRes['status']){
    dbQuery("
        UPDATE $py_table 
        SET gj_log_ref_id = '".$gjEntriesData[0]."', 
        gj_entry_all_debit_ref_ids = '".$gjEntriesData[1]."',
        gj_entry_all_credit_ref_ids = '".$gjEntriesData[2]."',
        gj_entry_desc_ref_id = '".$gjEntriesData[3]."'
        WHERE id = '$pyid'"
    );
}//End if condition