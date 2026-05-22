<?php
if ( !isset( $_POST ) ) {die();}
$data = $_POST;
$supVar = json_decode($data['support'],true);
unset($data['support']);
$data['tr_code'] = checkFormRefNumberChange( $data['tr_code'], $data['tr_code_prefix'],@$data['user_br_ref_id'], $data['tr_code_edit_year'] );
#Checking duplicate data in DB
checkExistsDataInDB( $re_table, array( array( 'tr_code',trim($data['tr_code']))), $data['tr_code'] . ' already exists.', 'Info', @$_POST['id'] );

//Set Initial values and date formats
if(!@$data['received_against']){$data['rec_against_data'] = '';}
if(!@$data['pay_against']){$data['pay_against_data'] = '';}
$data['re_date'] = date('d-m-Y', strtotime($data['re_date']));
if(!@$data['remarks']){$data['remarks'] = '';}


//Set Received Against fields
if ( @$data['rec_against_data'] ) {
    $received_against = multiFieldsJsonSeparate( $data['rec_against_data'] );
    $data['received_against_json'] = $received_against['json'];
    $data['received_against_so_im_number'] = $received_against['so_im_number'];
    $data['received_against_amount'] = $received_against['amount_re'];
    $reAmount = explode(',',$data['received_against_amount']);
    $reAmount = array_sum($reAmount);
}
//End if condition

//Set Received Against fields
if ( @$data['pay_against_data'] ) {
    $pay_against = multiFieldsJsonSeparate( $data['pay_against_data'] );
    $data['pay_against_json'] = $pay_against['json'];
    $data['pay_against_po_im_number'] = $pay_against['po_im_number'];
    $data['pay_against_amount'] = $pay_against['amount_py'];
    //Set pay amount
    $pyAmount = explode(',',$data['pay_against_amount']);
    $pyAmount = array_sum($pyAmount);
}
//End if condition

#Set exact received amount and cash after payment
$data['amount'] = (@$reAmount ? $reAmount : (@$pyAmount ? $pyAmount : $data['amount']));
$cash = (@$reAmount ? $reAmount : 0) - (@$pyAmount ? $pyAmount : 0);
if($cash > 0 AND !@$pyAmount){$cash = 0; }//End if condition


#If it's cross then set REP Tr Code
$catId = getCatIdByAccountId($data['received_in_ref_id']);
if(@$pyAmount OR ($catId AND $catId != '5')){
  $rep_code = explode('-',$data['tr_code']);
  $data['rep_code'] = 'REP-'.$rep_code[1].'-'.$rep_code[2];
}else{#if payment is avoid in edit
  $data['rep_code'] = '';
}//End if condition



$gj_log_id = @$data['gj_log_id'];
$rec_ids = @$data['rec_ids'];
$pay_ids = @$data['pay_ids'];
$repy_row_ids = @$data['repy_row_ids'];
unset( $data['tr_code_prefix'] );
unset( $data['tr_code_edit_year'] );
unset( $data['rec_against_data'] );
unset( $data['pay_against_data'] );
// unset( $data['ch_date'] );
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

$res = dbQuery( 'post', $data, $re_table );
$re_ref_id = $res['id'];
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
$res['rep_code'] = $data['rep_code'];//It's for front-end log at runtime
$res['amount'] = $data['amount'];//It's for front-end log at runtime
$res['amount_decimal'] = addDefaultDecimal($data['amount'],true);//It's for front-end log at runtime
if ( @$data['id'] ) {
    $res['successMsg'] = 'Receipt has been updated successfully';
} else {
    $res['successMsg'] = 'Receipt has been added successfully';
    $res['tr_code'] = $data['tr_code'];
    $res['new_tr_code'] = getNewRETrCode(@$data['user_br_ref_id']);
}//End if condition

if ($res['status']) {
    include './receiptVoucher/post/includes/make_general_entries.php';
    include './receiptVoucher/post/includes/make_so_po_amount_table_entry.php';
}//End if condition

echo json_encode( $res );
?>