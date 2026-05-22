<?php
$trData = array_merge($data,$supVar);
//print_r($trData);
$nrData = $_SESSION['dst']['form']['re']['gjNarration'];

#Get category id to make relevant narration
if(!$catId){
    $debitNR = $nrData['debit_cash'];
    $creditNR = $nrData['credit_cash'];
}//End if condition
if($catId AND $catId == '5'){
    $debitNR = $nrData['debit_bank'];
    $creditNR = $nrData['credit_bank'];
}//End if condition
if($catId AND $catId != '5'){
    $debitNR = $nrData['debit_book'];
    $creditNR = $nrData['credit_book'];
}//End if condition

if(!@$trData['ref_number_so_im']){
    @$trData['ref_number_so_im'] = '';
    @$trData['ref_number_so_im_with_amount'] = '';
    @$trData['so_item'] = '';
}//End if condition

if(!@$trData['ref_number_po_im']){
    @$trData['ref_number_po_im'] = '';
    @$trData['ref_number_po_im_with_amount'] = '';
    @$trData['po_item'] = '';
}//End if condition

#Set Companies and Branches id Variables
$companyId = (isset($data['so_company_ref_id']) ? @$data['so_company_ref_id'] : (isset($data['po_company_ref_id']) ? @$data['po_company_ref_id'] : @$data['company_ref_id']));
$branchId = (isset($data['so_branch_ref_id']) ? @$data['so_branch_ref_id'] : (isset($data['po_branch_ref_id']) ? @$data['po_branch_ref_id'] : @$data['branch_ref_id']));

$gjArr = array(
    'id' => @$gj_log_id,
    'gj_date' => date('Y-m-d', strtotime($data['re_date'])),
    'gj_ref_no' => $data['tr_code'],
    'gj_cross_ref_no' => @$data['rep_code'],
    're_ref_id' => $res['id'],
    'company_ref_id' => $companyId,
    'branch_ref_id' => $branchId,
    'is_default_company' => @$data['is_default_company'],
    //'company_ref_id' => $supVar['seller_ref_id'],
    'debit' => array(array($data['received_in_ref_id'],$data['amount'],makeGJNarration($trData,$debitNR))),
    'credit' => array(array($data['received_from_ref_id'],$data['amount'],makeGJNarration($trData,$creditNR))),
    'type' => 'RE'
);

if($cash > 0){
    $gjArr['debit'][0][1] = $gjArr['debit'][0][1] - $cash;
    array_unshift($gjArr['debit'],array($cash_ref_id,$cash,makeGJNarration($trData,$nrData['debit_cash'])));
}//End if condition
//print_r($gjArr);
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
// $gjEntriesData[1] = $entryRes['ids']['debit_ids'][($cash > 0) ? 1 : 0];
$gjEntriesData[1] = implode(',',$entryRes['ids']['debit_ids']);
$gjEntriesData[2] = implode(',',$entryRes['ids']['credit_ids']);
$gjEntriesData[3] = $entryRes['ids']['credit_ids'][0];
if($entryRes['status']){
    dbQuery("
        UPDATE $re_table 
        SET gj_log_ref_id = '".$gjEntriesData[0]."', 
        gj_entry_all_debit_ref_ids = '".$gjEntriesData[1]."',
        gj_entry_all_credit_ref_ids = '".$gjEntriesData[2]."',
        gj_entry_desc_ref_id = '".$gjEntriesData[3]."'
        WHERE id = '$re_ref_id'"
    );
}//End if condition

