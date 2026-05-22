<?php
    
  $onAccountRefId = $_POST['on_account_ref_id'] === 'all=>all' ? false : $_POST['on_account_ref_id'];

  $data = getOnAccountStockLedger(false,false,false,false,false,$onAccountRefId,@$_POST['company_ref_id'],@$_POST['from_date'],@$_POST['to_date']); 
  if(!@$data['status']){echo json_encode($data);die();}//End if condition
  
// $arr = [];
// foreach ($data['data'] as $key => $value) {
//   $arr[$key] = $value['ac_title=>company=>onAccount_ac_name'];
// }
// print_rp($arr);die();

  //# Create group array with variety_title OR + item_name or + origin with total qty balance ====================//
  //@ Create an empty associative array to store the grouped results

  $groupColName = 'onAccount_ac_name';

  if($_POST['separate_with_item']){$groupColName = 'item=>onAccount_ac_name';}
  if($_POST['separate_with_variety']){$groupColName = 'variety=>onAccount_ac_name';}
  if($_POST['separate_with_origin']){$groupColName = 'origin=>onAccount_ac_name';}
  if($_POST['separate_with_godown']){$groupColName = 'godown=>onAccount_ac_name';}
  if(@$_POST['separate_with_company']){$groupColName = 'company=>onAccount_ac_name';}
  if($_POST['separate_with_ac_title']){$groupColName = 'ac_title=>onAccount_ac_name';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety']){$groupColName = 'item=>variety=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin']){$groupColName = 'item=>origin=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_godown']){$groupColName = 'item=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_company']){$groupColName = 'item=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin']){$groupColName = 'variety=>origin=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_godown']){$groupColName = 'variety=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_ac_title']){$groupColName = 'variety=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_company']){$groupColName = 'variety=>company=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown']){$groupColName = 'origin=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){$groupColName = 'origin=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'origin=>company=>onAccount_ac_name';}
  if($_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'ac_title=>company=>onAccount_ac_name';}  

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin']){$groupColName = 'item=>variety=>origin=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown']){$groupColName = 'item=>variety=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>variety=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){$groupColName = 'item=>origin=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>origin=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'item=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'variety=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){$groupColName = 'variety=>origin=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){$groupColName = 'variety=>origin=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>company=>onAccount_ac_name';} 
  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'origin=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'origin=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'origin=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'godown=>ac_title=>company=>onAccount_ac_name';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){$groupColName = 'item=>variety=>origin=>godown=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>variety=>origin=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>origin=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>variety=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>origin=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>godown=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'variety=>origin=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'origin=>godown=>ac_title=>company=>onAccount_ac_name';}

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){$groupColName = 'item=>variety=>origin=>godown=>ac_title=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>origin=>godown=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>godown=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>origin=>godown=>ac_title=>company=>onAccount_ac_name';}
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'variety=>origin=>godown=>ac_title=>company=>onAccount_ac_name';} 

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){$groupColName = 'item=>variety=>origin=>godown=>ac_title=>company=>onAccount_ac_name';} 
  

  $dataMod = [];
  foreach ($data['data'] as $item) {
    if (!isset($dataMod[$item[$groupColName]])) {
      $dataMod[$item[$groupColName]] = [
        'onAccount_ac_name' => $item['onAccount_ac_name'],
        'item_name' => $item['item_name'],
        'variety_title' => $item['variety_title'],
        'origin' => $item['origin'],
        'godown_name' => $item['godown_name'],
        'ac_name' => $item['ac_name'],
        'company_name' => $item['company_name'],
        'total_quantity_in' => 0.00,
        'total_quantity_out' => 0.00,
        'key' => $item['key']
      ];//End array
    }//End if condition
    // echo $groupColName;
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
  // print_rp($dataMod);
  $dataMod = array_values($dataMod);
  //@ Sort array onAccount_ac_name wise
  $key_values = array_column($dataMod, 'onAccount_ac_name'); 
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
    array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '58%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '57.6%'),
    array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
    array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
  );

  if($_POST['separate_with_item']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '36%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '35.7%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '22%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '22%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'center', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '36%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '35.7%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '22%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '22%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if(@$_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '20%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '44%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '43.7%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '25.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '18%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '25.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '18%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '25.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '18%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '17%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '37%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '37%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '17%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '37%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '37%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '29.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '39.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '39.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '25.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '18%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '14%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '14%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '14.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '39.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '39.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.8%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '17%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '37%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '37%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '39.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '34%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '33.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '16.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '27.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition
  
  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '30%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '30%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '21%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11.1%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '40%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '32.1%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '7.6%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '7.4%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '7.8%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '25.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition
  
  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '23%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '22.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '27%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '27%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '33%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '33%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '18.9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '27%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '26.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company ', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Quantity In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '11.9%'),
      array('title' => 'Quantity Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '12%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '12%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '12.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '25%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '24.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '25%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '24.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '25%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '24.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '25%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '24.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '25%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '24.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '15%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.8%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '14%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '19%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '19%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '18%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '17.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '28%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '27.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '19.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company Name', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '10%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '10.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12.8%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '16.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12.8%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '26%', 'filterTitle' => 'Filter Purchase', 'type' => 'string', 'filterFieldWidth' => '26%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '16.8%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '8%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '8.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10.1%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '14%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '13.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '16%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '15.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '11%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10.1%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '17%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '16.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '16%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '16%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '12.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12.9%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10.1%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '15%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '14.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition

  if($_POST['separate_with_item'] AND $_POST['separate_with_variety'] AND $_POST['separate_with_origin'] AND $_POST['separate_with_godown'] AND $_POST['separate_with_ac_title'] AND $_POST['separate_with_company']){
    $tableCol = array(
      array('title' => 'On Account', 'dataIndex' => 'onAccount_ac_name', 'align' => 'left', 'width' => '12%', 'filterTitle' => 'Filter On Account', 'type' => 'string', 'filterFieldWidth' => '12%'),
      array('title' => 'Item Name', 'dataIndex' => 'item_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Item Name', 'type' => 'string', 'filterFieldWidth' => '10%'),
      array('title' => 'Variety', 'dataIndex' => 'variety_title', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Variety', 'type' => 'string', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Origin', 'dataIndex' => 'origin', 'align' => 'left', 'width' => '9%', 'filterTitle' => 'Filter Origin', 'type' => 'string', 'filterFieldWidth' => '8.9%'),
      array('title' => 'Godown', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Purchase Account', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '13%', 'filterTitle' => 'Filter Purchase Account', 'type' => 'string', 'filterFieldWidth' => '13%'),
      array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '10%', 'filterTitle' => 'Filter Company', 'type' => 'string', 'filterFieldWidth' => '9.9%'),
      array('title' => 'Qty In', 'dataIndex' => 'total_quantity_in', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty In', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Qty Out', 'dataIndex' => 'total_quantity_out', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Filter Qty Out', 'type' => 'number', 'filterFieldWidth' => '9%'),
      array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '9%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '9.4%'),
    );
  }//End if condition




  // print_rp($tableCol);
  // print_rp($tableData['data']);

?>