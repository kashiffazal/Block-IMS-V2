<?php
  // $year = (@$_GET['year'] ? @$_GET['year'] : date('Y')).'%';//Year for get entries for specific year
  $type = $_GET['type'];
  $queryCol = "
    gj_log_table.id,
    gj_log_table.voucher_no,
    gj_log_table.gj_date,
    gj_log_table.gj_ref_no,
    gj_log_table.amount,
    gj_log_table.inserted_date,
    gj_log_table.inserted_time,
    user_ins.first_name AS inserted_by_first_name,
    user_ins.last_name AS inserted_by_last_name  
  ";
  
  $joins = " LEFT JOIN $users_table AS user_ins ON gj_log_table.inserted_by = user_ins.id";

  if($type === 'GJ'){
    $queryCol .=",gj_table.entry_name,gj_log_table.gj_ref_id";
    $joins .= " LEFT JOIN $gj_table AS gj_table ON gj_log_table.gj_ref_id = gj_table.id";
  }//End if condition

  if($type === 'PO'){$queryCol .=",gj_log_table.po_ref_id,gj_log_table.por_ref_id";}//End if condition
  if($type === 'SO'){$queryCol .=",gj_log_table.so_ref_id,gj_log_table.sor_ref_id";}//End if condition
  if($type === 'PY'){$queryCol .=",gj_log_table.py_ref_id";}//End if condition
  if($type === 'RE'){$queryCol .=",gj_log_table.re_ref_id,gj_log_table.gj_cross_ref_no";}//End if condition
  if($type === 'EX'){$queryCol .=",gj_log_table.ex_ref_id";}//End if condition
  if($type === 'CH'){$queryCol .=",gj_log_table.ch_ref_id";}//End if condition

  $query = "
    SELECT 
      $queryCol 
      FROM $gj_log_table AS gj_log_table 
      $joins 
      WHERE 
      ".setTransactionYearForLog(false,'gj_log_table.gj_date')." AND
      gj_log_table.type = '$type'
    ";
 
  $pdo_res = executePDO($query);
  // print_rp($pdo_res['errorMsg']);
  $arr = array();
  $i = 1;
  while($row = $pdo_res['data']->fetch()){
    $row['key'] = $i;
    if(!@$row['entry_name']){$row['entry_name'] = '-';}
    if(!@$row['gj_cross_ref_no']){$row['gj_cross_ref_no'] = '--';}
    $row['gj_date'] = dateFormat($row['gj_date'],false,'d-m-Y');
    $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
    $row['inserted_date'] = dateFormat($row['inserted_date'],$row['inserted_time']);
    $row['inserted_by'] = $row['inserted_by_first_name'].' '.$row['inserted_by_last_name'];
    unset($row['inserted_time']);
    unset($row['inserted_by_first_name']);
    unset($row['inserted_by_last_name']);
    $arr[] = $row;
    $i++;
  }//End while loop

  $res = array('status' => true, 'data' => array_reverse($arr));

  //@ Get Default and User Settings
  $res['appDefaultAndUserSetting'] = $_SESSION['settings'];

  echo json_encode($res);


?>