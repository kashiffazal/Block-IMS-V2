<?php
#When it posted from posted list
if(!@$supVar){
    // $id = $res['id'];
    // $k = dbQuery("
    //     SELECT 
    //     ch.remarks,
    //     coa_re_table.ac_name AS received_from,
    //     coa_py_table.ac_name AS received_in
    //     FROM $ch_table AS ch
    //     LEFT JOIN $coa_table AS coa_re_table ON ch.cheque_from_ref_id = coa_re_table.id
    //     LEFT JOIN $coa_table AS coa_py_table ON ch.cheque_to_ref_id = coa_py_table.id 
    //     WHERE ch.id = '$id'    
    // ");
    //print_r($k);
    $supVar = array();
    $supVar['received_from'] = $data['ch_from'];
    $supVar['received_in'] = $data['ch_to'];

    if($data['received_against'] === '38'){// SO
        $soNumberData = dbQuery("SELECT id,so_number,item_ref_id FROM $so_table WHERE id IN (".$data['received_against_so_im_number'].")",array('indexAsId' => true));
        $soNumberData = insertItemInSOPORemainingList($soNumberData['data']);
        $varArray = array('soNumber' => array(), 'soNumWithAmount' => array(), 'soItem' => array());
        $soNumber = array();
        $soNumberWithAmount = array();
        $soItem = array();
        foreach($soNumberData as $sov){
            $varArray['soNumber'][] = $sov['so_number'];
            $varArray['soItem'][] = $sov['item_name'];
            $ramSample = explode(',',$data['ram_simple']);
            $varArray['soNumWithAmount'][] = $sov['so_number'].' '.$ramSample[array_search($v['id'],explode(',',$data['received_against_so_im_number']))];
        }//End foreach
        $supVar['ref_number_so_im'] = implode(', ', $varArray['soNumber']);
        $supVar['ref_number_so_im_with_amount'] = implode(', ',$varArray['soNumWithAmount']);
        $supVar['so_item'] = implode(', ',$varArray['soItem']);
    }//End if condition

    if($data['pay_against'] === '11'){// PO
        $poNumberData = dbQuery("SELECT id,po_number,item_ref_id FROM $po_table WHERE id IN (".$data['pay_against_po_im_number'].")",array('indexAsId' => true));
        $poNumberData = insertItemInSOPORemainingList($poNumberData['data']);
        $varArray = array('poNumber' => array(), 'poNumWithAmount' => array(), 'poItem' => array());
        $poNumber = array();
        $poNumberWithAmount = array();
        $poItem = array();
        foreach($poNumberData as $pov){
            $varArray['poNumber'][] = $pov['po_number'];
            $varArray['poItem'][] = $pov['item_name'];
            $pamSample = explode(',',$data['pam']);
            $varArray['poNumWithAmount'][] = $pov['po_number'].' '.$pamSample[array_search($v['id'],explode(',',$data['pay_against_po_im_number']))];
        }//End foreach
        $supVar['ref_number_po_im'] = implode(', ', $varArray['poNumber']);
        $supVar['ref_number_po_im_with_amount'] = implode(', ',$varArray['poNumWithAmount']);
        $supVar['po_item'] = implode(', ',$varArray['poItem']);
    }//End if condition
}//End if condition
$trData = array_merge($data,$supVar);
// print_r($trData);die();
$nrData = $_SESSION['dst']['form']['ch']['gjNarration'];

#Get category id to make relevant narration
$catId = getCatIdByAccountId($data['cheque_to_ref_id']);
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
    'gj_date' => date('Y-m-d', strtotime($data['posted_date'])),
    'gj_ref_no' => $data['tr_code'],
    'ch_ref_id' => $res['id'],
    'company_ref_id' => $companyId,
    'branch_ref_id' => $branchId,
    'is_default_company' => @$data['is_default_company'],
    //'company_ref_id' => $supVar['seller_ref_id'],
    'debit' => array(array($data['cheque_to_ref_id'],$data['amount'],makeGJNarration($trData,$debitNR))),
    'credit' => array(array($data['cheque_from_ref_id'],$data['amount'],makeGJNarration($trData,$creditNR))),
    'type' => 'CH'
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
// print_r($entryRes);
$gjEntriesData = array();
$gjEntriesData[0] = $entryRes['id'];
$gjEntriesData[1] = implode(',',$entryRes['ids']['debit_ids']);
$gjEntriesData[2] = implode(',',$entryRes['ids']['credit_ids']);
$gjEntriesData[3] = $entryRes['ids']['credit_ids'][0];

if($entryRes['status']){
    dbQuery("
        UPDATE $ch_table 
        SET gj_log_ref_id = '".$gjEntriesData[0]."', 
        gj_entry_all_debit_ref_ids = '".$gjEntriesData[1]."',
        gj_entry_all_credit_ref_ids = '".$gjEntriesData[2]."',
        gj_entry_desc_ref_id = '".$gjEntriesData[3]."'
        WHERE id = '$ch_ref_id'"
    );
}//End if condition


