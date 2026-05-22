<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
$data = $_POST;
$data['po_number'] = checkFormRefNumberChange($data['po_number'], $data['po_number_prifix'],@$data['user_br_ref_id'], $data['po_number_edit_year']);
#Checking duplicate data in DB
checkExistsDataInDB($po_table, array(array('po_number', trim($data['po_number']))), $data['po_number'] . ' already exists.', 'Info', @$_POST['id']);
include './purchaseOrderMobile/post/partials/1_createVars.php';
// print_r($_FILES);die();
// print_r($data);die();
$res = dbQuery('post', $data, $po_table);
$insertedIdPO = $res['id'];
if ($res['status']) {
  include './purchaseOrderMobile/post/partials/2_uploadFiles.php';
  include './purchaseOrderMobile/post/partials/3_insertPOR.php';
  include './purchaseOrderMobile/post/partials/4_insert_lot.php';
  include './purchaseOrderMobile/post/partials/5_add_amount.php';
  include './purchaseOrderMobile/post/partials/6_gj_entry.php';
} //End if conditoin
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
if (@$data['id']) {
    $res['successMsg'] = "PO has been updated successfully";
} else {
    $res['successMsg'] = "PO has been added successfully";
    $res['new_po_number'] = getNewPONumber();
} //End if condition
echo json_encode($res);
