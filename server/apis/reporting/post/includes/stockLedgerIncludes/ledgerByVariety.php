<?php

  $varId = explode('=>',$_POST['variety_ref_id'])[0];
  $data = getStockLedger(@$_POST['ac_ref_id'],@$_POST['item_ref_id'],$varId,@$_POST['origin_ref_id'],@$_POST['godown_ref_id'],@$_POST['lot_ref_id'],@$_POST['company_ref_id'],false,@$_POST['from_date'],@$_POST['to_date']); 
  if(!@$data['status']){echo json_encode($data);die();}//End if condition
  // print_rp($data);
  $tableData = array();
  $tableData['data'] = $data['data'];
  $tableData['total_in'] = $data['totalQuantityIn'];
  $tableData['total_out'] = $data['totalQuantityOut'];
  $tableData['balance'] = $data['balance'];
  $minDate = $data['min_date'];

  //@ Set Table Column for Front-End
  $tableCol = array(
    'date' => array('title' => 'Date', 'dataIndex' => 'tr_date', 'align' => 'left', 'width' => '8%', 'filterTitle' => 'Filter Date', 'type' => 'string', 'filterFieldWidth' => '7.9%'),
    'refNo' => array('title' => 'Ref No', 'dataIndex' => 'tr_code', 'align' => 'center', 'width' => '8%', 'filterTitle' => 'Filter Ref No', 'type' => 'string', 'filterFieldWidth' => '7.9%'),
    'ac_name' => array('title' => 'Account Title', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '20%', 'filterTitle' => 'Filter Ref No', 'type' => 'string', 'filterFieldWidth' => '20%'),
    'godown' => array('title' => 'Godown Name', 'dataIndex' => 'godown_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Filter Godown', 'type' => 'string', 'filterFieldWidth' => '10.9%'),
    'lot' => array('title' => 'Lot Number', 'dataIndex' => 'lot_number', 'align' => 'center', 'width' => '9%', 'filterTitle' => 'Lot Number', 'type' => 'string', 'filterFieldWidth' => '8.9%'),
    'company' => array('title' => 'Company Name', 'dataIndex' => 'company_name', 'align' => 'left', 'width' => '11%', 'filterTitle' => 'Company Name', 'type' => 'string', 'filterFieldWidth' => '10.9%'),
    'variety' => array('title' => 'Variety', 'dataIndex' => 'variety_abbr', 'align' => 'center', 'width' => '6%', 'filterTitle' => 'Variety', 'type' => 'string', 'filterFieldWidth' => '5.9%'),
    'origin' => array('title' => 'Origin', 'dataIndex' => 'origin_abbr', 'align' => 'center', 'width' => '6%', 'filterTitle' => 'Origin', 'type' => 'string', 'filterFieldWidth' => '6%'),
    'qtyIn' => array('title' => 'Qty In', 'dataIndex' => 'quantity_in', 'align' => 'right', 'width' => '7%', 'filterTitle' => 'Qty In', 'type' => 'number', 'filterFieldWidth' => '6.9%'),
    'qtyOut' => array('title' => 'Qty Out', 'dataIndex' => 'quantity_out', 'align' => 'right', 'width' => '7%', 'filterTitle' => 'Qty Out', 'type' => 'number', 'filterFieldWidth' => '6.9%'),
    'balance' => array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '7%', 'filterTitle' => 'Balance', 'type' => 'number', 'filterFieldWidth' => '7.5%'),
  );

  //@ Set table column on behalf of given condition
  if(@$_POST['ac_ref_id']){unset($tableCol['ac_name']);}
  if(@$_POST['variety_ref_id']){unset($tableCol['variety']);}
  if(@$_POST['origin_ref_id']){unset($tableCol['origin']);}
  if(@$_POST['godown_ref_id']){unset($tableCol['godown']);}
  if(@$_POST['lot_ref_id']){unset($tableCol['lot']);}
  if(@$_POST['company_ref_id']){unset($tableCol['company']);}
  $tableColMod = array();
  foreach ($tableCol as $k => $v) {$tableColMod[] = $tableCol[$k];}//End foreach
  $tableCol = $tableColMod;
  // print_rp($tableCol);
?>