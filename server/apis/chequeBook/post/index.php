<?php
if ( !isset( $_POST ) ) {die();}
$data = $_POST;
$supVar = json_decode($data['support'],true);
unset($data['support']);
$data['tr_code'] = checkFormRefNumberChange( $data['tr_code'], $data['tr_code_prefix'],@$data['user_br_ref_id'], $data['tr_code_edit_year'] );
#Checking duplicate data in DB
checkExistsDataInDB( $ch_table,array(array( 'tr_code',trim($data['tr_code']))), $data['tr_code'] . ' already exists.', 'Info', @$_POST['id'] );
// print_rp($data);die();
//Set Initial values and date formats
if(!@$data['received_against']){$data['received_against_data'] = '';}
if(!@$data['pay_against']){$data['pay_against_data'] = '';}
@$data['tr_date'] = $data['tr_date'] ? date('d-m-Y', strtotime($data['tr_date'])) : '';
@$data['cheque_date'] = $data['cheque_date'] ? date('d-m-Y', strtotime($data['cheque_date'])) : '';
@$data['posted_date'] = $data['posted_date'] ? date('d-m-Y', strtotime($data['posted_date'])) : '';
@$data['return_date'] = $data['return_date'] ? date('d-m-Y', strtotime($data['return_date'])) : '';
if(!@$data['remarks']){$data['remarks'] = '';}

//Set Status
$data['status'] = 'pending';
if($data['posted_date']){$data['status'] = 'posted';}
if($data['return_date']){$data['status'] = 'returned';}

//Set Received Against fields
if ( @$data['received_against_data'] ) {
    $received_against = multiFieldsJsonSeparate( $data['received_against_data'] );
    $data['received_against_json'] = $received_against['json'];
    $data['received_against_so_im_number'] = $received_against['so_im_number'];
    $data['received_against_cheque_date'] = $received_against['cheque_date'];
    $data['received_against_amount'] = $received_against['amount'];
    $data['received_against_cheque_number'] = @$received_against['cheque_number'];
    $data['received_against_cheque_bank_ref_id'] = @$received_against['cheque_bank_ref_id'];
    //Set Check Date Format
    $chDate = explode(',',$data['received_against_cheque_date']);
    foreach($chDate as $k => $v){$chDate[$k] = date('d-m-Y', strtotime($v));}//End foreach
    $data['received_against_cheque_date'] = implode(',',$chDate);
    //Set Amount Column
    $data['amount'] = explode(',',$data['received_against_amount']);
    $data['amount'] = array_sum($data['amount']);
}//End if condition

//Set Received Against fields
if ( @$data['pay_against_data'] ) {
    $pay_against = multiFieldsJsonSeparate( $data['pay_against_data'] );
    $data['pay_against_json'] = $pay_against['json'];
    $data['pay_against_po_im_number'] = $pay_against['po_im_number'];
    $data['pay_against_amount'] = $pay_against['payAmountList'];
    //Set pay amount
    if(@$data['received_against_amount']){
        $pyAmount = explode(',',$data['pay_against_amount']);
        $reAmount = explode(',',$data['received_against_amount']);
        foreach($pyAmount as $k => $v){$pyAmount[$k] = $reAmount[$v];}//End foreach
        $data['pay_against_amount'] = implode(',',$pyAmount);
    }else{
        $data['pay_against_amount'] = $data['amount'];
    }//End if condition
}
//End if condition

$gj_log_id = @$data['gj_log_id'];
$rec_ids = @$data['rec_ids'];
$pay_ids = @$data['pay_ids'];
$repy_row_ids = @$data['repy_row_ids'];
unset( $data['tr_code_prefix'] );
unset( $data['tr_code_edit_year'] );
unset( $data['received_against_data'] );
unset( $data['pay_against_data'] );
unset( $data['ch_date'] );
unset( $data['gj_log_id'] );
unset( $data['rec_ids'] );
unset( $data['pay_ids'] );
unset( $data['repy_row_ids'] );

#Set Companies and Branches id(s)
if(@$data['received_against_so_im_number']){
    $soComBrIds = getPOSOCompaniesAndBranchesByPOSOIds($data['received_against_so_im_number'],'so');
    $data['so_company_ref_id'] = $soComBrIds[0];
    $data['so_branch_ref_id'] = $soComBrIds[1];
    $data['is_default_company'] = '';
}//End if condition
if(@$data['pay_against_po_im_number']){
    $poComBrIds = getPOSOCompaniesAndBranchesByPOSOIds($data['pay_against_po_im_number'],'po');
    $data['po_company_ref_id'] = $poComBrIds[0];
    $data['po_branch_ref_id'] = $poComBrIds[1];
    $data['is_default_company'] = '';
}//End if condition
if(!@$data['received_against_so_im_number'] AND !@$data['pay_against_po_im_number']){
    $data['company_ref_id'] = $_SESSION['defaultCompany']['id'];
    $data['branch_ref_id'] = @$_SESSION['defaultCompany']['default_branch_ref_id'];
    $data['is_default_company'] = 'true';
}//End if condition
// print_r($data);die();

$res = dbQuery( 'post', $data, $ch_table );
$ch_ref_id = $res['id'];
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
if ( @$data['id'] ) {
    $res['successMsg'] = 'Cheque has been updated successfully';
} else {
    $res['successMsg'] = 'Cheque has been added successfully';
    $res['tr_code'] = $data['tr_code'];
    $res['new_tr_code'] = getNewCHTrCode(@$data['user_br_ref_id']);
}//End if condition

if ($res['status'] AND $data['posted_date']) {
    include './chequeBook/post/includes/make_general_entries.php';
    include './chequeBook/post/includes/make_so_po_amount_table_entry.php';
}//End if condition

//If in edit mode unselect posted_date then remove general entries and In/Out amount from amount table
if(!$data['posted_date'] AND $gj_log_id){
    dbQuery("DELETE FROM $gj_log_table WHERE id = '$gj_log_id'");
    dbQuery("DELETE FROM $gj_entries_table WHERE gj_log_ref_id = '$gj_log_id'");
    dbQuery("DELETE FROM $po_so_amount_table WHERE ch_rec_link_ids_rows = '$rec_ids'");
    dbQuery("DELETE FROM $po_so_amount_table WHERE ch_pay_link_ids_rows = '$pay_ids'");
}//End if condition

#Other data in response for log update3
$res['data']['logUpdateData'] = array(
    'tr_code' => $data['tr_code'],
    'ram' => @addDefaultDecimalCommaSeparatedAmounts($data['received_against_amount'],' + '),
    'amount_decimal' => addDefaultDecimal($data['amount'],true)
);


echo json_encode( $res );
?>