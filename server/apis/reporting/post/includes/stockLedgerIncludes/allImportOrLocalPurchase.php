<?php

  $accountData = explode('=>',$_POST['account']);
  $purchaseTypeRefId = $accountData[1];

  $data = getStockLedger(false,false,false,false,false,false,@$_POST['company_ref_id'],$purchaseTypeRefId,@$_POST['from_date'],@$_POST['to_date']);
  if(!@$data['status']){echo json_encode($data);die();}//End if condition
  //# Create group array with ac_name with total qty balance ====================//
  //@ Create an empty associative array to store the grouped results
  $dataMod = [];
  foreach ($data['data'] as $item) {
    if (!isset($dataMod[$item['ac_name']])) {
      $dataMod[$item['ac_name']] = [
        'ac_name' => $item['ac_name'],
        'company_name' => $item['company_name'],
        'total_quantity_in' => 0.00,
        'total_quantity_out' => 0.00,
        'key' => $item['key']
      ];//End array
    }//End if condition
    $dataMod[$item['ac_name']]['total_quantity_in'] += $item['quantity_in'];
    $dataMod[$item['ac_name']]['total_quantity_out'] += $item['quantity_out'];
  }//End foreach
  //@ If you want to calculate the balance for each group:
  foreach ($dataMod as $key => &$group) {
    $group['balance'] = numberFloatDecimal($group['total_quantity_in'] - $group['total_quantity_out']);
    $group['total_quantity_in'] = numberFloatDecimal($group['total_quantity_in']);
    $group['total_quantity_out'] = numberFloatDecimal($group['total_quantity_out']);
    //@ Remove 0 balance or it's true
    if (!$_POST['zero_balance_accounts'] && $group['balance'] == 0) {unset($dataMod[$key]);}//End if condition
  }//End foreach
  //@ Convert the associative array back to indexed array if needed
  $dataMod = array_values($dataMod);
  $data['data'] = $dataMod;
  //#============================================================================//

  // print_rp($data['data']);die();
  $tableData = array();
  $tableData['data'] = $data['data'];
  $tableData['total_in'] = $data['totalQuantityIn'];
  $tableData['total_out'] = $data['totalQuantityOut'];
  $tableData['balance'] = $data['balance'];
  $minDate = $data['min_date'];

  //@ Set Table Column for Front-End
  $tableCol = array(
    array('title' => 'Purchase Accounts', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '58%', 'filterTitle' => 'Filter Purchase Accounts', 'type' => 'string', 'filterFieldWidth' => '57.6%'),
    array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
  );

  if(@$_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Purchase Accounts', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Purchase Accounts', 'type' => 'string', 'filterFieldWidth' => '43.6%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

?>