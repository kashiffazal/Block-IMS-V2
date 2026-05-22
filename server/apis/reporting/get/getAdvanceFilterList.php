<?php
  
  // print_rp($_SESSION);

  $data = dbQuery("SELECT report_main_table,filter_data FROM $report_column_preset_title_table WHERE id = '$value'");
  $reportTable = $data['data'][0]['report_main_table'];
  $data = json_decode($data['data'][0]['filter_data'],true);
  // print_rp($data);die();


  function getListDataForFilter($v,$reportTable,$prefix = ''){
    global $cash_ref_id;
    $v['whereCon'] = @$v['whereCon'.$prefix];
    $v['colName'] = $v['colName'.$prefix];
    $v['tableName'] = $v['tableName'.$prefix];

    if(@$v['leftJoin']){$v['leftJoin'] = $v['leftJoin'.$prefix];}
    $leftJoin = (@$v['leftJoin'] ? "LEFT JOIN ".$v['leftJoin'][0]." ON ".$v['leftJoin'][1] : "");
    #Add cash on Received In list in RE
    if(($reportTable === 'bi_voucher_re' AND $v['value'] === 'received_in_ref_id') OR ($reportTable === 'bi_voucher_py' AND $v['value'] === 'paid_from_ref_id')){
      $v['whereCon'] = $v['whereCon']." OR id = '$cash_ref_id'";
    }//End id condition
    $inData = dbQuery("SELECT ".$v['colName']." FROM ".$v['tableName'].(@$leftJoin ? " ".$leftJoin : "").(@$v['whereCon'] ? " WHERE ".$v['whereCon'] : ""));
    // print_r($inData);
    return $inData['data'];
  }//End function


  foreach($data as $k => $v){
    if($v['type'] === 'mutual' OR (strpos($_SESSION['appType'],$v['type']) !== false)){
      if(@$v['tableName']){
        $data[$k]['data'] = getListDataForFilter($v,$reportTable);
      }//End if condition 
      if(@$v['tableName2']){
        $data[$k]['data'] = array_merge($data[$k]['data'],getListDataForFilter($v,$reportTable,'2'));
      }//End if condition 
      if(@$v['dropdownValue']){
        $data[$k]['data'] = $data[$k]['dropdownValue'];
      }//End if condition
    }else{unset($data[$k]);}//End if condition
  }//End foreach
  $data = array_values($data);
  // print_rp($data);die();


  $conditionOperator = array(
    array('label' => 'AND', 'value' => 'AND'),
    array('label' => 'OR', 'value' => 'OR'),
  );

  $logicalOperator = array(
    '1' => array(
      array('label' => 'Equal To', 'value' => '='),
      array('label' => 'Not Equal To', 'value' => '!='),
    ),
    '2' => array(
      array('label' => 'Equal To', 'value' => '='),
      array('label' => 'Not Equal To', 'value' => '!='),
      array('label' => 'Greater Than', 'value' => '>'),
      array('label' => 'Greater Than OR Equal To', 'value' => '>='),
      array('label' => 'Less Than', 'value' => '<'),
      array('label' => 'Less Than OR Equal To', 'value' => '<='),
    ),
    '3' => array(
      array('label' => 'Equal To', 'value' => 'LIKE'),
      array('label' => 'Not Equal To', 'value' => 'NOT LIKE'),
    )
  );

  echo  json_encode(
    array('status' => true, 'data' => array(
      'data' => $data, 
      'logicalOperator' => $logicalOperator,
      'conditionOperator' => $conditionOperator
    )));

?>