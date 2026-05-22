<?php
if (!isset($_POST) or !(sizeof($_POST) > 0)) {die();} //End if condition
$data = $_POST;
// print_r($data);die();
#Variables for GJ Narration
$supVar = json_decode($data['support'], true);
unset($data['support']);

// print_rp($data);
// echo $data['tr_code'].'----------------------';
$data['tr_code'] = checkFormRefNumberChange($data['tr_code'], $data['tr_code_prefix'],@$data['user_br_ref_id'], $data['tr_code_edit_year']);
// print_rp($data['tr_code']);
// die();

#Checking duplicate data in DB
checkExistsDataInDB($ex_table, array(array('tr_code', trim($data['tr_code']))), $data['tr_code'] . ' already exists.', 'Info', @$_POST['id']);
// print_rp($data['tr_code']);
// die();

#Get user branch id from tr code
$data['user_br_ref_id'] = @$data['user_br_ref_id'] ? $data['user_br_ref_id'] : getUserBranchRefIdFromTrCode($data['tr_code'],$data['tr_code_prefix']);

//Set Multiple Paid To Account
if (@$data['paid_to_multi']) {
   // echo 'asdf';
   $paidMulti = multiFieldsJsonSeparate($data['paid_to_multi']);
   $data['paid_to_multi_json'] = $paidMulti['json'];
   $data['paid_to_multi_ref_id'] = $paidMulti['paid_to'];
   $data['paid_to_multi_amount'] = $paidMulti['amount'];
   #Set Amount and other variable for GJ Entry
   $paidToMultiRefId = explode(',', $data['paid_to_multi_ref_id']);
   $paidToMultiAmount = explode(',', $data['paid_to_multi_amount']);
   $data['amount'] = array_sum($paidToMultiAmount);
   #Set group expense status by amounts
   $amountCheck = explode(',', $data['paid_to_multi_amount']);
   $data['group_status'] = has_array_empty_value($amountCheck) ? 'partial' : 'complete';
} //End if condition
unset($data['paid_to_multi']);
// print_rp($data);die();

$data['ex_date'] = date('d-m-Y', strtotime($data['ex_date']));

#Check if given PO/IM/LOT is available or not
$data['ref_number_po'] = (@$data['refBy_ref_id'] === '41') ? $data['ref_number'] : '';
$data['ref_number_im'] = (@$data['refBy_ref_id'] === '42') ? $data['ref_number'] : '';
$data['ref_number_lot'] = (@$data['refBy_ref_id'] === '43') ? $data['ref_number'] : '';
$refNumber = @$data['ref_number'];

//! Set Multi Remarks fields
if (@$data['multi_remarks'] and @$data['multi_remarks_extra']) {
   $data['remarks'] = $data['remarks'] . ' - ' . $data['multi_remarks_extra'];
} //End if condition
if (@$data['multi_remarks']) {
   $multi_remarks = multiFieldsJsonSeparate($data['multi_remarks']);
   $data['multi_remarks_json'] = $multi_remarks['json'];
   $data['multi_remarks_ref_id'] = $multi_remarks['ac_name'];
   $data['multi_remarks_amount'] = $multi_remarks['amount'];
} //End if condition
unset($data['multi_remarks']);


if (!@$data['remarks']) {
   $data['remarks'] = '';
}//End if condition

$gj_log_id = @$data['gj_log_id'];
// $exp_id = @$data['exp_id'];
// $exp_row_ids = @$data['exp_row_ids'];
unset($data['ref_number_year'], $data['tr_code_prefix'], $data['tr_code_edit_year'], $data['ref_number'], $data['gj_log_id'], $data['exp_id'], $data['exp_row_ids']);

if (@$data['ref_number_po']) {
   $poComBrIds = getPOSOCompaniesAndBranchesByPOSOIds($data['ref_number_po'], 'po');
   $data['company_ref_id'] = $poComBrIds[0];
   $data['branch_ref_id'] = $poComBrIds[1];
   $data['is_default_company'] = '';
} //End if condition
if (@$data['ref_number_im']) {
   $imComBrIds = getIMCompaniesAndBranchesByIMIds($data['ref_number_im']);
   $data['company_ref_id'] = $imComBrIds[0];
   $data['branch_ref_id'] = $imComBrIds[1];
   $data['is_default_company'] = '';
} //End if condition
if (@$data['ref_number_lot']) {
   $lotComBrIds = getLOTCompaniesAndBranchesByLOTIds($data['ref_number_lot']);
   $data['company_ref_id'] = $lotComBrIds[0];
   $data['branch_ref_id'] = $lotComBrIds[1];
   $data['is_default_company'] = '';
} //End if condition
if (!@$data['ref_number_po'] and !@$data['ref_number_im'] and !@$data['ref_number_lot']) {
   $data['company_ref_id'] = $_SESSION['defaultCompany']['id'];
   $data['branch_ref_id'] = @$_SESSION['defaultCompany']['default_branch_ref_id'];
   $data['is_default_company'] = 'true';
} //End if condition
// print_rp($data);
// die();
#Make Journal Entry
include './expenseVoucher/post/includes/make_general_entries.php';

if ($res['status']) {

   #GJ Entry details to add in EX
   $data['gj_log_ref_id'] = $gjId;
   $data['gj_entry_all_debit_ref_ids'] = $gjAllDebit;
   $data['gj_entry_all_credit_ref_ids'] = $gjAllCredit;
   $data['gj_entry_desc_ref_id'] = $gjDescId;

   #POST Data
   $res = dbQuery('post', $data, $ex_table);
   $exid = @$res['id'];

   if ($res['status']) {
      #Update EX id in GJ Entries Table
      dbQuery("
            UPDATE $gj_log_table SET ex_ref_id = '$exid' WHERE id = '$gjId';
            UPDATE $gj_entries_table SET ex_ref_id = '$exid' WHERE gj_log_ref_id = '$gjId';
         ");
      $res['amount_decimal'] = addDefaultDecimal($data['amount'], true); //It's for front-end log at runtime  
      $res['successNotify'] = true;
      $res['successNotifyType'] = 'notify';
      if (@$data['id']) {
         $res['successMsg'] = "EX has been updated successfully";
      } else {
         $res['successMsg'] = "EX has been added successfully";
         $res['tr_code'] = $data['tr_code'];
         $res['new_tr_code'] = getNewEXTrCode(@$data['user_br_ref_id']);
      } //End if condition
   } //End if condition
} //End if condition
// print_rp($res);
echo json_encode($res);
?>