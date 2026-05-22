<?php

  $godRefId = $_POST['godown_ref_id'] === 'all=>all' ? false : $_POST['godown_ref_id'];

  $data = getStockLedger(false,false,false,false,$godRefId,false,@$_POST['company_ref_id'],false,@$_POST['from_date'],@$_POST['to_date']); 
  if(!@$data['status']){echo json_encode($data);die();}//End if condition
  // print_rp($data);
  //# Create group array with item_name OR + variety_title or + origin with total qty balance ====================//
  //@ Create an empty associative array to store the grouped results


  $groupColName = 'godown_name';
  if($_POST['separate_with_item']){$groupColName = 'item=>godown';}
  if($_POST['separate_with_variety']){$groupColName = 'variety=>godown';}
  if($_POST['separate_with_origin']){$groupColName = 'origin=>godown';}
  if($_POST['separate_with_lot']){$groupColName = 'godown=>lot';}
  if($_POST['separate_with_company']){$groupColName = 'godown=>company';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety']){$groupColName = 'item=>variety=>godown';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin']){$groupColName = 'item=>origin=>godown';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_lot']){$groupColName = 'item=>godown=>lot';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_company']){$groupColName = 'item=>godown=>company';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin']){$groupColName = 'variety=>origin=>godown';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_lot']){$groupColName = 'variety=>godown=>lot';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_company']){$groupColName = 'variety=>godown=>company';}  
  if($_POST['separate_with_origin'] AND $_POST['separate_with_lot']){$groupColName = 'origin=>godown=>lot';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'origin=>godown=>company';}
  if($_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'godown=>lot=>company';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin']){$groupColName = 'item=>variety=>origin=>godown';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_lot']){$groupColName = 'item=>variety=>godown=>lot';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>godown=>company';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){$groupColName = 'item=>origin=>godown=>lot';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>godown=>company';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'item=>godown=>lot=>company';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){$groupColName = 'variety=>origin=>godown=>lot';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>godown=>company';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'variety=>godown=>lot=>company';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'origin=>godown=>lot=>company';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){$groupColName = 'item=>variety=>origin=>godown=>lot';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>origin=>godown=>company';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>godown=>lot=>company';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>godown=>lot=>company';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>godown=>lot=>company';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>origin=>godown=>lot=>company';}
  
  $dataMod = [];
  foreach ($data['data'] as $item) {
    if (!isset($dataMod[$item[$groupColName]])) {
      $dataMod[$item[$groupColName]] = [
        'item_name' => $item['item_name'],
        'variety_title' => $item['variety_title'],
        'origin' => $item['origin'],
        'godown_name' => $item['godown_name'] ? $item['godown_name'] : '-',
        'lot_number' => $item['lot_number'] ? $item['lot_number'] : '-',
        'company_name' => $item['company_name'],
        'total_quantity_in' => 0.00,
        'total_quantity_out' => 0.00,
        'key' => $item['key']
      ];//End array
    }//End if condition
    $dataMod[$item[$groupColName]]['total_quantity_in'] += $item['quantity_in'];
    $dataMod[$item[$groupColName]]['total_quantity_out'] += $item['quantity_out'];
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
  //@ Sort array godown_name wise
  $key_values = array_column($dataMod, 'godown_name'); 
  array_multisort($key_values, SORT_ASC, $dataMod);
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
    array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '58%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '57.6%'),
    array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
  );


  














  




  













  






  







  if($_POST['separate_with_item']){
    $tableCol = array(
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety']){
    $tableCol = array(
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition
  
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '22%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '21.8%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '22%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '22%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition
 
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '13.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '30%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Lot number', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition
 
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.8%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '27.8%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '24%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '23.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '10.1%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.5%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.1%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.5%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.1%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.5%'),
    );
  }//End if condition
 
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.1%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.5%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '10.1%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '24%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '23.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.5%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_lot'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown Name', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Lot No', 'dataIndex' => 'lot_number', 'align' => 'left', 'width' => '7%', 'filterTitle' => 'Filter Lot Number', 'type' => 'string', 'filterFieldWidth' => '7%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.1%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.5%'),
    );
  }//End if condition



  



  
?>