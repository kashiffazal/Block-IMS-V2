<?php

if (!isset($_POST) or !(sizeof($_POST) > 0)) {die();}
$dt = $_POST;
//@ Checking duplicate data in DB
if (empty($dt['id'])) {
  checkExistsDataInDB($coa_table, array(array('ac_name', trim($dt['ac_name'])), array('ac_name', $dt['ac_name'])));
} //End if condition

if (@$dt['item_details']) {
  $item_details = multiFieldsJsonSeparate($dt['item_details']);
  $dt['item_details_json'] = @$item_details['json'];
  $dt['item_ref_id'] = @$item_details['item_ref_id'];
  $dt['variety_ref_id'] = @$item_details['variety_ref_id'];
  $dt['origin_ref_id'] = @$item_details['origin_ref_id'];
  $dt['company_ref_id'] = @$item_details['company_ref_id'];
  $dt['godown_ref_id'] = @$item_details['godown_ref_id'];
  $dt['lot_ref_id'] = @$item_details['lot_ref_id'];
  $dt['on_account_ref_id'] = @$item_details['on_account_ref_id'];
  //@Set date format if stock date is available
  if($item_details['op_stock_date']){
    $sd = explode(',', $item_details['op_stock_date']);
    $nsd = array();
    foreach ($sd as $vl) {$nsd[] = $vl ? date('d-m-Y',strtotime($vl)) : '';}//End foreach
    $dt['op_stock_date'] = implode(',', $nsd);
  }//End if condition
  $dt['op_stock_qty'] = @$item_details['op_stock_qty'];
} //End if condition
$item_details = @$dt['item_details'] ? json_decode($dt['item_details'],true) : null;
$lot_qty_table_ref_ids = $dt['lot_qty_table_ref_ids'];
$on_account_table_ref_id = $dt['on_account_table_ref_id'];

unset($dt['item_details'],$dt['lot_qty_table_ref_ids'],$dt['on_account_table_ref_id']);

$dt['op_balance_date'] = @$dt['op_balance_date'] ? date('d-m-Y', strtotime($dt['op_balance_date'])) : '';

// print_rp($dt);
// print_rp($item_details);
// die();
$res = dbQuery('post', $dt, $coa_table);
$coaId = $res['id'];
//@ Insert/Update Stock if it's given
if ($res['status'] AND $item_details) {
  $stockIds = array();
  $onAccountIds = array();
  $lotQtyTableRefIds = explode(',', $lot_qty_table_ref_ids);
  $onAccountTableRefId = explode(',', $on_account_table_ref_id);
  $keyInSequence = 0;
  foreach ($item_details['op_stock_date'] as $k => $vl) {
    if(@$item_details['op_stock_qty'][$k]){
      $company = explode('=>', $item_details['company_ref_id'][$k]);
      //@ Data for Stock
      $post = array(
        'id' => @$lotQtyTableRefIds[$keyInSequence],
        'lot_ref_id' => $item_details['lot_ref_id'][$k],
        'godown_ref_id' => $item_details['godown_ref_id'][$k],
        'ac_ref_id' => $coaId,
        'quantity_in' => $item_details['op_stock_qty'][$k],
        'item_ref_id' => $item_details['item_ref_id'][$k],
        'variety_ref_id' => $item_details['variety_ref_id'][$k],
        'origin_ref_id' => $item_details['origin_ref_id'][$k],
        'company_ref_id' => $company[0],
        'branch_ref_id' => @$company[1],
        'inserted_date' => $server_date,
        'inserted_time' => $server_time,
        'inserted_by' => @$_SESSION['user_id'],
      );
      //@Insert Stock in DB
      $rp = dbQuery('post', $post, $lot_quantity_table);
      $res['stockQuery'][] = $rp;
      $stockIds[] = $rp['id'];
      
      //@Data for On Account
      if ($dt['on_account_ref_id']) {
        $post = array(
          'id' => @$onAccountTableRefId[$keyInSequence],
          'company_ref_id' => $company[0],
          'branch_ref_id' => @$company[1],
          'on_account_ref_id' => $item_details['on_account_ref_id'][$k],
          'item_ref_id' => $item_details['item_ref_id'][$k],
          'variety_ref_id' => $item_details['variety_ref_id'][$k],
          'origin_ref_id' => $item_details['origin_ref_id'][$k],
          'ac_ref_id' => $coaId,
          'qty_in' => $item_details['op_stock_qty'][$k],
          'status' => 'opening',
          'inserted_date' => $server_date,
          'inserted_time' => $server_time,
          'inserted_by' => @$_SESSION['user_id'],
        );
        //@Insert On Account in DB
        $rp = dbQuery('post', $post, $po_so_on_account_table);
        $res['onAccountQuery'][] = $rp;
        $onAccountIds[] = $rp['id'];
      }//End if condition
    }//End if condition
    $keyInSequence++;
  }//End foreach
  //@ Update Stock Inserted / Updated Ids in COA table
  if (sizeof($stockIds) > 0) {
    $post = array('id' => $coaId, 'lot_qty_table_ref_ids' => implode(',', $stockIds), 'on_account_table_ref_id' => implode(',', $onAccountIds));
    $res = dbQuery('post', $post, $coa_table);
  }//End if condition
}//End if condition


//@ Get Joint Cat name if available
if (@$dt['ac_category_ref_id_joint']) {
  $res['ac_category_ref_id_joint_names'] = getJointCategoryNameByIds($dt['ac_category_ref_id_joint']);
} //End if condition

//@ Get New or Updated data for Front-End Updates without Refresh
if ($res['status']) {
  $res['new_or_updated_data'] = getCOAViewDetails($coaId)['data'];
}//End if condition

$res['id'] = $coaId;
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
if (@$dt['id']) {
  $res['successMsg'] = "Chart of Account has been updated successfully";
} else {
  $res['successMsg'] = "Chart of Account has been added successfully";
} //End if condition
echo json_encode($res);

?>