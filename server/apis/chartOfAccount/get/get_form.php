<?php

$res = array();
#Getting account type
$res['accountType'] = getAccountType();
$res['category'] = getCOACategory();
$res['group'] = getCOAGroupLinkType();
$res['subGroup'] = getCOASubGroup();
$res['item']['itemList'] = getItemList('id AS value,item_name AS label');
$res['item']['originList'] = getOriginList('id AS value,origin AS label');
$res['item']['companyListWithBranches'] = getCompanyListWithBranches();
$res['item']['godownList'] = getGodownList('id AS value,godown_name AS label');
$res['item']['onAccountBuyers'] = getCOAByCatId('2', 'id AS value,ac_name AS label', true)['2'];
$res['purchaseCat'] = getDropdownByListName('coa_purchase_type')['coa_purchase_type'];
$res['expenseCategories'] = dbQuery("SELECT id AS value,name AS label FROM $ex_cat_table ORDER BY id DESC")['data'];
$response = array();
$response['status'] = true;
$response['data'] = $res;


if (@$value) {
  $data = dbQuery("SELECT * FROM $coa_table WHERE id = '$value'")['data'][0];
  $data['sub_group_ref_id'] = explode(',', $data['sub_group_ref_id']);
  $data['is_op_balance'] = $data['is_op_balance'] === 'true' ? true : false;
  $data['is_item_fields'] = $data['is_item_fields'] === 'true' ? true : false; 
  $data['item_details'] = $data['item_details_json'] ? json_decode($data['item_details_json'],true) : '';
  // print_rp($data['item_details']);
  if ($data['item_details']) {
    foreach ($data['item_details']['item_ref_id'] as $k => $vl) {
      $data['varietyData'][$vl] = getVarietyList($vl, 'id AS value, variety_title AS label');
      $data['lotData'][$data['item_details']['godown_ref_id'][$k]] = getLotListByGodown($data['item_details']['godown_ref_id'][$k], 'id AS value, lot_number AS label');
      $data['item_details']['op_stock_date'][$k] = date('d-m-Y', strtotime($data['item_details']['op_stock_date'][$k]));
    }//End foreach
  }//End if condition
  $response['formValues'] = $data;
} //End if condition

echo json_encode($response);
//print_rp($response);
?>