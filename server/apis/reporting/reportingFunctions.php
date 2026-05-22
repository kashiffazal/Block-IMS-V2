<?php

  function getGJEntries($gjType, $fromDate = false, $toDate = false){
    global $gj_log_table;
    global $gj_entries_table;
    global $coa_table;
    $query = "
      SELECT
      gj_log_table.gj_date,gj_log_table.gj_ref_no,gj_log_table.gj_cross_ref_no,gj_log_table.id,gj_log_table.voucher_no,
      gje_table.*,
      coa_table.ac_name
      FROM $gj_log_table AS gj_log_table
      LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
      LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
    ";

    if ($fromDate) {$fromDate = date('Y-m-d', strtotime($fromDate));}
    if ($toDate) {$toDate = date('Y-m-d', strtotime($toDate));}

    #Add Where if any condition is available
    if ($gjType !== 'all' or $fromDate or $toDate) {
        $query .= ' WHERE ';
    } //End if condition

    if ($gjType === 'gj_book') {$query .= "gj_log_table.type = 'GJ' ";} //End if condtion
    if ($gjType === 'po_receive') {$query .= "gj_log_table.type = 'PO' ";} //End if condtion
    if ($gjType === 'so_delivery') {$query .= "gj_log_table.type = 'SO' ";} //End if condtion
    if ($gjType === 'rec_voucher') {$query .= "gj_log_table.type = 'RE' ";} //End if condtion
    if ($gjType === 'pay_voucher') {$query .= "gj_log_table.type = 'PY' ";} //End if condtion
    if ($gjType === 'cheque_book') {$query .= "gj_log_table.type = 'CH' ";} //End if condtion

    if ($fromDate) {$dateCondition = ($gjType !== 'all' ? 'AND ' : '') . "DATE(gj_log_table.gj_date) >= '$fromDate'";} //End if condtion
    if ($toDate) {$dateCondition = ($gjType !== 'all' ? 'AND ' : '') . "DATE(gj_log_table.gj_date) <= '$toDate'";} //End if condtion
    if ($fromDate and $toDate) {$dateCondition = ($gjType !== 'all' ? 'AND ' : '') . "DATE(gj_log_table.gj_date) BETWEEN '$fromDate' AND '$toDate'";} //End if condtion

    $query = $query . @$dateCondition . 'ORDER BY DATE(gj_log_table.gj_date)';

    return dbQuery($query);
  } //End function

  function getColumnPreset(){
    global $report_column_preset_title_table, $report_column_preset_data_table, $list_item_table, $list_godown_table;
    $resTitle = dbQuery("SELECT id AS value, report_title AS label, possible_status, date_col_name, date_col_label FROM $report_column_preset_title_table");
    $resTitle = $resTitle['data'];
    $resData = dbQuery("SELECT id AS value, preset_name AS label,report_title_ref_id FROM $report_column_preset_data_table");
    $resData = $resData['data'];
    // print_rp($resTitle);die();
    foreach ($resData as $vl) {
        foreach ($resTitle as $k => $v) {
            if ($vl['report_title_ref_id'] === $v['value']) {
              // $resTitle[$k]['possible_status'] = ($v['possible_status'] AND gettype($v['possible_status']) !== 'array') ? json_decode($v['possible_status'],true) : array();
              // $resTitle[$k]['possible_status'] = (gettype($v['possible_status']) !== 'arr/ay' && json_decode($v['possible_status'],true) );
              if(gettype($v['possible_status']) !== 'array'){
                $resTitle[$k]['possible_status'] = json_decode($v['possible_status'],true);
              }//End if condition
              $resTitle[$k]['data'][] = $vl;
            } //End if condition
        } //End foreach
        foreach($resTitle as $k => $v){
          if(!@$v['data']){$v['data'] = array();}
          if(!@$v['possible_status']){$v['possible_status'] = array();}
          $resTitle[$k] = $v;
        }//End foreach
    } //End foreach

    foreach($resTitle as $k => $v){
      if($v['value'] === '6'){
        $dt = dbQuery("SELECT id AS value,item_name AS label FROM $list_item_table");
        $v['possible_item'] = $dt['data'];
      }//End if condition
      if($v['value'] === '15'){
        $dt = dbQuery("SELECT id AS value,godown_name AS label FROM $list_godown_table");
        $v['possible_godown'] = $dt['data'];
      }//End if condition
      
      //@ Setting date col name and label
      $dateColName = explode(',',$v['date_col_name']);
      $dateColLabel = explode(',',$v['date_col_label']);
      $v['date_col_name'] = array();
      foreach ($dateColName as $dk => $value) {$v['date_col_name'][] = array('value' => $value, 'label' => $dateColLabel[$dk]);}
      unset($v['date_col_label']);
      

      $resTitle[$k] = $v;
    }//End function

    // print_rp($resTitle);
    return $resTitle;
  } //End function

  function getPresetColNameAndTable($presetId){
    global $report_column_preset_data_table, $report_column_preset_title_table;
    $res = dbQuery("
      SELECT
      cpd.*,
      cpt.*
      FROM $report_column_preset_data_table AS cpd
      INNER JOIN $report_column_preset_title_table AS cpt ON cpd.report_title_ref_id = cpt.id
      WHERE cpd.id = '" . $presetId . "'");
    $res = $res['data'][0];
    $res['col_data'] = json_decode($res['col_data'], true);
    $res['columnRefIds'] = explode(',', $res['columnRefIds']);
    $res['columnWidths'] = explode(',', $res['columnWidths']);
    $res['columnAlign'] = explode(',', $res['columnAlign']);
    // print_r($res);
    $tableAndColName = array(
      'tableName' => $res['report_main_table'], 
      // 'dateColName' => explode(',',$res['date_col_name']),
      // 'dateColLabel' => explode(',',$res['date_col_label']),
      'reportTitle' => $res['report_title'],
      'presetName' => $res['preset_name'],
      'whereCondition' => $res['where_condition'],
      'colName' => array(), 
      'customColName' => array(),
      'leftJoinData' => array(),
      'leftJoinWithIdData' => array(),
      'leftJoinIdDataPrefix' => array(),
      // 'leftJoinWithIdColName' => array(),
      'tableColArr' => array(),
      'customFilterCol' => array()
    );

    #Add requiredCustomCol into columnRefIds array
    foreach ($res['col_data'] as $k => $v) {
      if(@$v['requiredCustomCol']){
        foreach($v['requiredCustomCol'] as $rv){
          $r = search_array_in_multidimensional($res['col_data'],'colName','po_purchase_price');
          if(array_search($res['col_data'][$r]['value'], $res['columnRefIds']) === false){
            $res['col_data'][$r]['requiredCustomColStatus'] = true;
            $res['columnRefIds'][] = $res['col_data'][$r]['value'];
          }
        }//End foreach
      }//End if condition
    }//End foreach
    // print_rp($res);die(); 

    foreach ($res['col_data'] as $k => $v) {
        $index = array_search($v['value'], $res['columnRefIds']);
        if ($index !== false) {
          if(@!$v['requiredCustomColStatus']){
            $col = array(
                'title' => $v['label'],
                'width' => @$res['columnWidths'][$index],
                'align' => @$res['columnAlign'][$index],
                'dataIndex' =>  $v['colName'],
                'sorter' =>  $v['sortType'],
            );
            $tableAndColName['tableColArr'][$index] = $col;
            $tableAndColName['customFilterCol'][$index] = array('label' => $col['title'], 'value' => $col['dataIndex']);
          }//End if condition
            // $tableAndColName['colName'][] = $v['colName'];

            #Add Required Col
            if(@$v['requiredCol']){
              foreach($v['requiredCol'] as $rv){$tableAndColName['colName'][] = $rv;}//End foreach
              if(@$v['status'] !== 'empty' AND @$v['status'] !== 'custom'){$tableAndColName['colName'][] = $v['colName'];}
            }else{
              if($v['colName'] !== 'key'){
                $tableAndColName['colName'][] = $v['colName'];
              }//End if condition
            }//end if condition

            #Add Custom Required column
            // if(@$v['requiredCustomCol']){
            //   foreach($v['requiredCustomCol'] as $rv){
            //     $tableAndColName['colName'][] = $rv;
            //     $tableAndColName['customColName'][] = $rv;
            //   }//End foreach
            // }//End if condition

            #Add Left Join data for Left Join in Query
            if(@$v['status'] === 'leftJoin'){
              $tableAndColName['leftJoinData'][] = array_merge(array($v['colName'],$v['leftJoinPrefix']),$v['leftJoinData']);
            }//End if condition

            if(@$v['status'] === 'leftJoinWithId'){
              if(@$v['leftJoinWithIdData'][3]){$v['leftJoinWithIdData'][3] = $v['colName'];}
              $tableAndColName['leftJoinWithIdData'][] = $v['leftJoinWithIdData'];
              $tableAndColName['leftJoinIdDataPrefix'][] = $v['leftJoinIdDataPrefix'];
            }//End if condition
        } //End if condition
    } //End 

    #Sort an associative array in ascending order, according to the key
    ksort($tableAndColName['tableColArr']);
    ksort($tableAndColName['customFilterCol']);

    $tableAndColName['colName'] = array_unique($tableAndColName['colName']);
    $tableAndColName['customColName'] = array_unique($tableAndColName['customColName']);

    // print_r($tableAndColName);die();
    // print_r($tableAndColName['colName']);
    // print_r($tableAndColName['customColName']);die();
    return $tableAndColName; 
  } //End function

  function setSelectColAndLeftJoin($data){
    $selectCols = '';
    $leftJoin = '';
    foreach($data['leftJoinData'] as $v){
      if(array_search($v[0],$data['colName']) !== false){
        if (strpos($v[2], ',') !== false) {
          $c = explode(',',$v[2]);
          $selectCols .= " ,CONCAT($v[1].$c[0],' ',$v[1].$c[1])";
        }else{
          $selectCols .= ",$v[1].$v[2]";
        }//End if condition
        $selectCols .= " AS $v[0]";
        $leftJoin .= " LEFT JOIN $v[3] AS $v[1] ON mt.$v[0] = $v[1].id";
      }//End if condition
    }//End foreach
    return array(@$selectCols,@$leftJoin);
  }//End function

  function setSelectColAndLeftJoinWithID($data){
    $selectCols = '';
    $leftJoin = '';
    $leftJoinSecondLayers = '';
    $tableArr = array();
    $prefixArr1 = array();
    // print_r($data);
    foreach($data['leftJoinWithIdData'] as $k => $v){
      $tableArr[$v[2].'=>'.$v[1]][] = array(array(@$v[5],$data['leftJoinIdDataPrefix'][$k].'2'),array($v[0],(@$v[3] ? @$v[3] : $v[0]),(@$v[4] ? @$v[4] : false)));
      $prefixArr1[] = $data['leftJoinIdDataPrefix'][$k].'1';
    }//End foreach
    // print_r($prefixArr1);
    // print_r($tableArr);
    $i = 0;
    foreach($tableArr as $k => $value){
      // print_r($value);
      // $prefix1 = uniqid('prefixLJID_1_');
      $prefix1 = $prefixArr1[$i];
      $i++;
      // $prefix2 = uniqid('prefixLJID_2_');
      foreach($value as $vl){
 
        if(@$vl[0][0]){
          
          if (strpos($vl[1][2], ',') !== false) {
            $c = explode(',',$vl[1][2]);
            $selectCols .= " ,CONCAT(".$vl[0][1].".$c[0],' ',".$vl[0][1].".$c[1]) AS ".$vl[1][1];
          }else{
            $selectCols .= ",".$vl[0][1].".".$vl[1][2]." AS ".$vl[1][1];
          }//End if condition
          $leftJoinSecondLayers .= " LEFT JOIN ".$vl[0][0]." AS ".$vl[0][1]." ON $prefix1.".$vl[1][0]." = ".$vl[0][1].".id";
          
          // echo $vl[1][0].' | ';
          $index = array_search($vl[1][0],$data['colName']);
          unset($data['colName'][$index]);

        }else{
          $selectCols .= ", $prefix1.".$vl[1][0]." AS ".$vl[1][1];
          if($vl[1][0] !== $vl[1][1]){
            $index = array_search($vl[1][1],$data['colName']);
            unset($data['colName'][$index]);
          }//En dif condition
        }//End if condition

      }//End foreach
      $k = explode('=>',$k);
      $leftJoin .= " LEFT JOIN $k[0] AS $prefix1 ON mt.$k[1] = $prefix1.id";
      $leftJoin .= $leftJoinSecondLayers;

      // if(@$k[2]){
      //   $leftJoin .= " LEFT JOIN $k[2] AS $prefix2 ON $prefix1.$v[0] = $prefix2.id";
      // }

    }//End foreach
    return array($selectCols,$leftJoin,$data);
  }//End if condition

  function setCustomFilter($flt,$lfj){
    $flt = json_decode($flt,true);
    // print_r($flt);
    $fl = array();
    foreach($flt['column'] as $k => $v){
      $colPrefix = 'mt';
      #Remove '%' from column name (given for front-end on same column dropdown issue)
      if (strpos($v, '%') !== false) {$v = str_replace('%','',$v);}


      #Set left join If this this is not available
      $lt = @$flt['leftJoinParent'][$k];
      if($lt){
        if(@$lt[3]){
          $colPrefix = $lt[3];
          $leftJoin = 'LEFT JOIN '.$lt[0].' AS '.$lt[1].' ON '.$lt[3].'.'.$v.' = '.$lt[1].'.'.$lt[2];
        }else{
          $leftJoin = 'LEFT JOIN '.$lt[0].' AS '.$lt[1].' ON mt.'.$lt[2].' = '.$lt[1].'.id';
        }//End if condition
        if (strpos($lfj, $leftJoin) === false) {$lfj .= ' '.$leftJoin;}
      }//End if condition  

      if (strpos($v, 'parent_filter_') !== false) {
        $colPrefix = @$lt[1];
        $v = str_replace('parent_filter_','',$v);
      }//End if condition


      $col = $colPrefix.'.'.$v;
      $value = $flt['value'][$k];
      if($flt['mode'][$k] === 'int'){$col = "CONVERT($col,DECIMAL)";}
      if($flt['mode'][$k] === 'json' OR $flt['mode'][$k] === 'jsonInt'){$value = "%$value%";}
      if($flt['mode'][$k] === 'date'){$col = "DATE_FORMAT(STR_TO_DATE($col,'%d-%m-%Y'),'%Y-%m-%d')";}
      if($flt['mode'][$k] === 'time'){$col = "TIME_FORMAT($col,'%h %i %s %p')";}
      if($flt['mode'][$k] === 'intLess'){$col = "$col AND (CONVERT($col,DECIMAL) - IF(".$flt['lessCol'][$k].",CONVERT(".$flt['lessCol'][$k].",DECIMAL),0))";}
      $fl[] = $col. ' '.$flt['logicalOperator'][$k]." '".$value."' ".((@$flt['conditionOperator'] AND @$flt['conditionOperator'][$k]) ? $flt['conditionOperator'][$k].' ' : ''); 
     
    }//End foreach
    $fl = implode('',$fl);
    // echo $fl;
    // die();
    return array($fl,$lfj);
  }//End function

  function getTableDataListWithPreset($presetId, $fromDate = false, $toDate = false, $dateColName = false, $status = false,$item = false,$godown = false,$filters = false){
    $data = getPresetColNameAndTable($presetId);
    
    $selectColAndLeftJoin = setSelectColAndLeftJoin($data);
    $selectCols = $selectColAndLeftJoin[0];
    $leftJoin = $selectColAndLeftJoin[1];
    foreach($data['customColName'] as $k => $v){
      $index = array_search($v,$data['colName']);
      if($index !== false){unset($data['colName'][$index]);}//End if condition
    }//End foreach
    #=======================================================================#

    $selectColAndLeftJoinWithId = setSelectColAndLeftJoinWithID($data);
    $selectCols .= $selectColAndLeftJoinWithId[0];
    $leftJoin .= $selectColAndLeftJoinWithId[1];
    $data = $selectColAndLeftJoinWithId[2];
    // print_r($selectColAndLeftJoinWithId);die();

    #Fetch with specific status
    if($status){
      $whereArr = array();
      foreach (explode(',',$status) as $v) {$whereArr[] = "mt.status = '$v'";}
      $whereClose = "WHERE (".implode(' OR ',$whereArr).")";
      // print_rp($status);die();
    }//End if condition
    if($item){$whereClose = "WHERE mt.item_ref_id = '$item'";}//End if condition
    if($godown){$whereClose = "WHERE mt.godown_ref_id = '$godown'";}//End if condition
    if($filters){
      $flt = setCustomFilter($filters,$leftJoin);
      $filters = $flt[0];
      $leftJoin = $flt[1];
      $whereClose = (@$whereClose ? $whereClose." AND " : "WHERE ") . "(".$filters.")";
    }//End if condition

    #Add date range if available ===========================================#
    if(!$dateColName){$dateColName = 'inserted_date';}
    if($dateColName !== 'inserted_date'){
      $dateCol = "DATE_FORMAT(STR_TO_DATE(mt.".$dateColName.",'%d-%m-%Y'),'%Y-%m-%d')";
    }else{
      $dateCol = "DATE(mt.".$dateColName.")";
    }//End if condition
    if ($fromDate or $toDate) {
      if ($fromDate) {$fromDate = date('Y-m-d', strtotime($fromDate));}
      if ($toDate) {$toDate = date('Y-m-d', strtotime($toDate));}
      if ($fromDate AND !$toDate) {$dateCondition = "$dateCol >= '$fromDate'";} //End if condition
      if (!$fromDate AND $toDate) {$dateCondition = "$dateCol <= '$toDate'";} //End if condition
      if ($fromDate and $toDate) {$dateCondition = "$dateCol BETWEEN '$fromDate' AND '$toDate'";} //End if condition
      $whereClose = (@$whereClose ? $whereClose." AND " : "WHERE ") . @$dateCondition;
    } //End if condition
    #=======================================================================#
    
    #Set where condition from preset table if it's given
    if($data['whereCondition']){
      $whereClose = (@$whereClose ? $whereClose." AND " : "WHERE ") . @$data['whereCondition'];
    }//End if condition
    
    #Creating Main Query and execute
    $query = "SELECT mt.".implode(',mt.',$data['colName']).$selectCols.' FROM '.$data['tableName'].' AS mt '.$leftJoin.' '.@$whereClose.' ORDER BY '.($dateColName ? $dateCol : 'mt.id');
    // echo $query.' -------------------- ';die();
    $res = runQueryForPresetTable($query);
    $res['presetData'] = $data;
    return $res;
  }//End function

  function runQueryForPresetTable($query){
    global $coa_table,$dropdown_table,$lot_list_table,$coa_account_category_table,$coa_sub_group_table,$po_table,$so_table,$list_general_bank_table;
    $pdo_res = executePDO($query);
    $errorMsg = $pdo_res['errorMsg'];
    if(!$errorMsg){
      // echo $pdo_res['errorMsg'];
      #Separate Columns for make separate query then add main data or table array
      $colSeparate = array(
        'broker_ref_id' => array(),
        'broker_type_ref_id' => array(),
        'po_broker_ref_id' => array(),
        'po_broker_type_ref_id' => array(),
        'so_broker_ref_id' => array(),
        'so_broker_type_ref_id' => array(),
        'on_account_ref_id' => array(),
        'on_account_type_ref_id' => array(),
        'po_on_account_ref_id' => array(),
        'po_on_account_type_ref_id' => array(),
        'lot_ref_id' => array(),
        'on_acc_buyer_reduce_id' => array(),
        'on_acc_buyer_reduce_type' => array(),
        'so_on_acc_buyer_reduce_id' => array(),
        'so_on_acc_buyer_reduce_type' => array(),
        'buyer_ref_id' => array(),
        'so_buyer_ref_id' => array(),
        'ac_category_ref_id_joint' => array(),
        'sub_group_ref_id' => array(),
        'pay_against_po_im_number' => array(),
        'received_against_so_im_number' => array(),
        'received_against_cheque_bank_ref_id' => array()
      );
      
      $arr = array();$i = 1;
      $emptyPlaceholder = '- ';
      while($row = $pdo_res['data']->fetch()) {
        #Set Separate Col Array
        foreach($colSeparate as $k => $v){if(@$row[$k]){foreach(explode(',',$row[$k]) as $ev){$colSeparate[$k][] = $ev;}}}//End foreach
        $row['key'] = $i;
        if(@$row['receiving_mode']){$row['receiving_mode'] = str_replace(array('_','so','godown'),array(' ','SO','Godown'),ucwords($row['receiving_mode']));}
        if(@$row['delivery_mode']){$row['delivery_mode'] = str_replace(array('_','po','godown'),array(' ','PO','Godown'),ucwords($row['delivery_mode']));}
        if(@$row['cross_by']){$row['cross_by'] = strtoupper($row['cross_by']);}
        if(@$row['status']){$row['status'] = ucfirst($row['status']);}
        if(@$row['po_status']){$row['po_status'] = ucfirst($row['po_status']);}
        if(@$row['so_status']){$row['so_status'] = ucfirst($row['so_status']);}
        if(@$row['sukriRatio']){$row['sukriRatio'] = $row['sukriRatio'].'%';}
        if(@$row['po_sukriRatio']){$row['po_sukriRatio'] = $row['po_sukriRatio'].'%';}
        if(@$row['so_sukriRatio']){$row['so_sukriRatio'] = $row['so_sukriRatio'].'%';}

        if(@$row['lot_quantity'] OR @$row['cross_sor_quantity'] OR @$row['cross_por_quantity']){
          if(@$row['lot_quantity']){
            $row['lotOrCrossSOQuantity'] = array_sum(explode(',',$row['lot_quantity']));
            $row['lotOrCrossPOQuantity'] = array_sum(explode(',',$row['lot_quantity']));
          }//End fi condition
          if(@$row['cross_sor_quantity']){$row['lotOrCrossSOQuantity'] = $row['cross_sor_quantity'];}
          if(@$row['cross_por_quantity']){$row['lotOrCrossPOQuantity'] = $row['cross_por_quantity'];}
        }//End if condition
        if(@$row['po_purchase_price'] AND (@$row['lotOrCrossPOQuantity'] OR @$row['lotOrCrossSOQuantity'])){
          $row['por_amount'] = addDefaultDecimal($row['po_purchase_price'] * (@$row['lotOrCrossPOQuantity'] ? @$row['lotOrCrossPOQuantity'] : @$row['lotOrCrossSOQuantity']),true);
        }//End if condition
        if(@$row['so_selling_price'] AND (@$row['lotOrCrossPOQuantity'] OR @$row['lotOrCrossSOQuantity'])){
          $row['sor_amount'] = addDefaultDecimal($row['so_selling_price'] * (@$row['lotOrCrossPOQuantity'] ? @$row['lotOrCrossPOQuantity'] : @$row['lotOrCrossSOQuantity']),true);
        }//End if condition
        if(@$row['totalBrokery']){
          $row['po_net_brokery'] = addDefaultDecimal(((int) $row['totalBrokery'] - (int) @$row['sukri']),true);
          $row['so_net_brokery'] = addDefaultDecimal(((int) $row['totalBrokery'] - (int) @$row['sukri']),true);
          $row['totalBrokery'] = addDefaultDecimal($row['totalBrokery'],true);
        }//End if condition

        if(@$row['rep_code']){$row['tr_code'] = $row['rep_code'];}//End if condition
        if(@$row['sukri']){$row['sukri'] = addDefaultDecimal($row['sukri'],true);}

        if(@$row['received_against_amount']){
          $paa = explode(',',$row['received_against_amount']);
          $row['total_received_against_amount'] = array_sum($paa);
          $row['total_received_against_amount_mod'] = addDefaultDecimal(array_sum($paa),true);
          // $row['received_against_amount'] = implode(' | ', $paa);
          foreach($paa as $k => $v){$paa[$k] = addDefaultDecimal($v,true);}//End foreach
          $row['received_against_amount'] = implode(' | ', $paa);
        }else{
          $row['total_received_against_amount'] = '0';
          $row['total_received_against_amount_mod'] = $emptyPlaceholder;
          $row['received_against_amount'] = $emptyPlaceholder;
          // $row['received_against_amount_mod'] = $emptyPlaceholder;
        }//End if condition
        if(@$row['pay_against_amount']){
          $paa = explode(',',$row['pay_against_amount']);
          $row['total_pay_against_amount'] = array_sum($paa);
          $row['total_pay_against_amount_mod'] = addDefaultDecimal(array_sum($paa),true);
          // $row['pay_against_amount'] = implode(' | ', $paa);
          foreach($paa as $k => $v){$paa[$k] = addDefaultDecimal($v,true);}//End foreach
          $row['pay_against_amount'] = implode(' | ', $paa);
        }else{
          $row['total_pay_against_amount'] = '0';
          $row['total_pay_against_amount_mod'] = $emptyPlaceholder;
          $row['pay_against_amount'] = $emptyPlaceholder;
          // $row['pay_against_amount_mod'] = $emptyPlaceholder;
        }//End if condition

        if(@$row['amount']){$row['amount_mod'] = addDefaultDecimal($row['amount'],true);}//End if condition


        if(@$row['inserted_date']){
          $row['inserted_date'] = dateFormat($row['inserted_date'],false,'d-m-Y');
          $row['inserted_date_time'] = $row['inserted_date'].', '.$row['inserted_time'];
        }else{
          $row['inserted_date_time'] = $emptyPlaceholder;
        }//End if condition
        if(@$row['updated_date']){
          $row['updated_date'] = dateFormat($row['updated_date'],false,'d-m-Y');
          $row['updated_date_time'] = $row['updated_date'].', '.$row['updated_time'];
        }else{
          $row['updated_date_time'] = $emptyPlaceholder;
        }//End if condition  
        
        $r = array();
        foreach($row as $k => $v){$r[$k] = (isset($row[$k])) ? $row[$k] : $emptyPlaceholder;}//End foreach
        $row = $r;


        $arr[] = $row;
        $i++;
      } //End while loop
      // print_r($arr);
      #Fetch missing or separated columns ===================================================================#
      $brokerAndBuyerOnAccountIds = array_unique(array_merge($colSeparate['broker_ref_id'],$colSeparate['po_broker_ref_id'],$colSeparate['so_broker_ref_id'],$colSeparate['on_account_ref_id'],$colSeparate['po_on_account_ref_id'],$colSeparate['on_acc_buyer_reduce_id'],$colSeparate['so_on_acc_buyer_reduce_id'],$colSeparate['buyer_ref_id'],$colSeparate['so_buyer_ref_id']));
      if(sizeof($brokerAndBuyerOnAccountIds) > 0){
        $brokerData = dbQuery("SELECT id,ac_name AS name FROM $coa_table WHERE id IN(".implode(',',$brokerAndBuyerOnAccountIds).")",array('indexAsId' => true));
        $colSeparate['broker_ref_id'] = $brokerData['data'];
        $colSeparate['po_broker_ref_id'] = $brokerData['data'];
        $colSeparate['so_broker_ref_id'] = $brokerData['data'];   
        $colSeparate['on_account_ref_id'] = $brokerData['data'];
        $colSeparate['po_on_account_ref_id'] = $brokerData['data'];
        $colSeparate['on_acc_buyer_reduce_id'] = $brokerData['data'];
        $colSeparate['so_on_acc_buyer_reduce_id'] = $brokerData['data'];
        $colSeparate['buyer_ref_id'] = $brokerData['data'];
        $colSeparate['so_buyer_ref_id'] = $brokerData['data'];
        // print_r($brokerData);
      }//End if condition
      $brokeryAndAccountType = array_unique(array_merge($colSeparate['broker_type_ref_id'],$colSeparate['po_broker_type_ref_id'],$colSeparate['so_broker_type_ref_id'],$colSeparate['on_account_type_ref_id'],$colSeparate['po_on_account_type_ref_id'],$colSeparate['on_acc_buyer_reduce_type'],$colSeparate['so_on_acc_buyer_reduce_type']));
      if(sizeof($brokeryAndAccountType) > 0){
        $brokerType = dbQuery("SELECT id,name FROM $dropdown_table WHERE id IN(".implode(',',$brokeryAndAccountType).")",array('indexAsId' => true));
        $colSeparate['broker_type_ref_id'] = $brokerType['data'];
        $colSeparate['po_broker_type_ref_id'] = $brokerType['data'];
        $colSeparate['so_broker_type_ref_id'] = $brokerType['data'];
        $colSeparate['on_account_type_ref_id'] = $brokerType['data'];
        $colSeparate['po_on_account_type_ref_id'] = $brokerType['data'];
        $colSeparate['on_acc_buyer_reduce_type'] = $brokerType['data'];
        $colSeparate['so_on_acc_buyer_reduce_type'] = $brokerType['data'];
        // print_r($brokerType);
      }//End if condition
      if(sizeof($colSeparate['lot_ref_id']) > 0){
        $lotNumber = dbQuery("SELECT id,lot_number AS name FROM $lot_list_table WHERE id IN(".implode(',',array_unique($colSeparate['lot_ref_id'])).")",array('indexAsId' => true));
        $colSeparate['lot_ref_id'] = $lotNumber['data'];
      }//End if condition
      if(sizeof($colSeparate['ac_category_ref_id_joint']) > 0){
        $acCatName = dbQuery("SELECT id,category AS name FROM $coa_account_category_table WHERE id IN(".implode(',',array_unique($colSeparate['ac_category_ref_id_joint'])).")",array('indexAsId' => true));
        $colSeparate['ac_category_ref_id_joint'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['sub_group_ref_id']) > 0){
        $acCatName = dbQuery("SELECT id,sub_group_name AS name FROM $coa_sub_group_table WHERE id IN(".implode(',',array_unique($colSeparate['sub_group_ref_id'])).")",array('indexAsId' => true));
        $colSeparate['sub_group_ref_id'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['sub_group_ref_id']) > 0){
        $acCatName = dbQuery("SELECT id,sub_group_name AS name FROM $coa_sub_group_table WHERE id IN(".implode(',',array_unique($colSeparate['sub_group_ref_id'])).")",array('indexAsId' => true));
        $colSeparate['sub_group_ref_id'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['sub_group_ref_id']) > 0){
        $acCatName = dbQuery("SELECT id,sub_group_name AS name FROM $coa_sub_group_table WHERE id IN(".implode(',',array_unique($colSeparate['sub_group_ref_id'])).")",array('indexAsId' => true));
        $colSeparate['sub_group_ref_id'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['pay_against_po_im_number']) > 0){
        $acCatName = dbQuery("SELECT id,po_number AS name FROM $po_table WHERE id IN(".implode(',',array_unique($colSeparate['pay_against_po_im_number'])).")",array('indexAsId' => true));
        $colSeparate['pay_against_po_im_number'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['received_against_so_im_number']) > 0){
        $acCatName = dbQuery("SELECT id,so_number AS name FROM $so_table WHERE id IN(".implode(',',array_unique($colSeparate['received_against_so_im_number'])).")",array('indexAsId' => true));
        $colSeparate['received_against_so_im_number'] = $acCatName['data'];
      }//End if condition
      if(sizeof($colSeparate['received_against_cheque_bank_ref_id']) > 0){
        $acCatName = dbQuery("SELECT id,bank_title AS name FROM $list_general_bank_table WHERE id IN(".implode(',',array_unique($colSeparate['received_against_cheque_bank_ref_id'])).")",array('indexAsId' => true));
        $colSeparate['received_against_cheque_bank_ref_id'] = $acCatName['data'];
      }//End if condition
      #======================================================================================================#
      // print_r($colSeparate);
      #Update data or table array with separate column data
      foreach($arr as $key => $value){
        foreach($colSeparate as $k => $v){
          // print_rp(@$value);
          if(@$value[$k] AND @$value[$k] !== $emptyPlaceholder){
            $value[$k] = explode(',',$value[$k]);
            $dt = array();
            foreach($value[$k] as $id){
              // print_rp(@$v);
              $dt[] = @$v[$id]['name'];
            }//End foreach
            $arr[$key][$k] = implode(', ',$dt);
            // $arr[$key][$k] = $value[$k];
          }//End if condition
        }//End foreach
      }//End foreach
      #===================================================#
      // print_r($arr);
      $res = array('status' => true, 'data' => $arr);
    }else{
      $res = array('status' => false, 'errorMsg' => $errorMsg, 'errorNotifyType' => 'notify');
    }//End if condition of ErrorMsg
    return $res;
  }//End function

  function createHTMLTableForListData($tableCol,$tableData,$placeholder = true){
    // print_rp($tableCol);
    $placeholder = $placeholder ? '-' : '';
    $html = '<table class="list_table" width="100%" cellspacing="0"><tr>';
    foreach($tableCol as $v){$html .= '<th width="'.$v['width'].'%" align="'.$v['align'].'">'.$v['title'].'</th>';}//End foreach
    $html .= '</tr>';
    foreach ($tableData as $key => $value) {
      $html .= '<tr>';
      foreach($tableCol as $k => $v){$html .= '<td align="'.$v['align'].'">' .(@$value[$v['dataIndex']] ? $value[$v['dataIndex']] : $placeholder). '</td>';}//End foreach
      $html .= '</tr>';
    } //End foreach
    $html .= '</table>';
    return $html;
  }//End function

  function ledgerSOPOAmount($type,$refId,$allowHistory = false,$fromDate = false,$toDate = false){
    global $po_table,$por_table,$so_table,$sor_table,$gj_entries_table,$po_so_amount_table,$re_table,$py_table,$ch_table;
    $refCol = ($type == 'so') ? 'so_ref_id' : 'po_ref_id'; 
    $negativeToBracket = $_SESSION['dst']['reporting']['negativeValues']['negativeToBracket'];
    #Get SO/PO number and Soda Amount----------------------------------------#
    if($type == 'so'){
      $refCol = 'so_ref_id';
      $balanceUpon = $_SESSION['dst']['form']['re']['allowSOAmountOnDeliveryOrSoda'];
      // $res = dbQuery("
      //   SELECT so.so_date,so.so_number,so.selling_price * so.quantity AS amount, gje.description FROM $so_table AS so
      //   LEFT JOIN $sor_table AS sor ON so.id = sor.so_ref_id
      //   LEFT JOIN $gj_entries_table AS gje ON sor.gj_entry_desc_ref_id = gje.id
      //   WHERE so.id = '$refId' ORDER BY sor.id ASC LIMIT 1
      // ");
      // $res['data'][0]['title'] = 'Receipt Ledger for '.$res['data'][0]['so_number'];

      $res = dbQuery("
        SELECT so.so_date,so.so_number,
        so.selling_price * so.quantity AS amount,
        so.selling_price,
        SUM(sor.lot_quantity) AS total_lot_quantity,
        SUM(sor.cross_por_quantity) AS total_cross_por_quantity,
        gje.description FROM $so_table AS so
        LEFT JOIN $sor_table AS sor ON so.id = sor.so_ref_id
        LEFT JOIN $gj_entries_table AS gje ON sor.gj_entry_desc_ref_id = gje.id
        WHERE so.id = '$refId' ORDER BY sor.id ASC LIMIT 1
      ");
      $dt = $res['data'][0];
      $dt['title'] = 'Receipt Ledger for '.$dt['so_number'];
      $dt['amount'] = (($dt['total_lot_quantity'] + $dt['total_cross_por_quantity']) * $dt['selling_price']);
      $res['data'][0] = $dt;
      // print_r($res);die();

    }else{
      $refCol = 'po_ref_id';
      $balanceUpon = $_SESSION['dst']['form']['py']['allowPOAmountOnReceivingOrSoda'];
      
      // $res = dbQuery("
      //   SELECT po.po_date,po.po_number,po.purchase_price * po.quantity AS amount, gje.description FROM $po_table AS po
      //   LEFT JOIN $por_table AS por ON po.id = por.po_ref_id
      //   LEFT JOIN $gj_entries_table AS gje ON por.gj_entry_desc_ref_id = gje.id
      //   WHERE po.id = '$refId' ORDER BY por.id ASC LIMIT 1
      // ");
      // $res['data'][0]['title'] = 'Payment Ledger for '.$res['data'][0]['po_number'];

      $res = dbQuery("
        SELECT po.po_date,po.po_number,
        po.purchase_price,
        SUM(por.lot_quantity) AS total_lot_quantity,
        SUM(por.cross_por_quantity) AS total_cross_sor_quantity,
        gje.description FROM $po_table AS po
        LEFT JOIN $por_table AS por ON po.id = por.po_ref_id
        LEFT JOIN $gj_entries_table AS gje ON por.gj_entry_desc_ref_id = gje.id
        WHERE po.id = '$refId' ORDER BY por.id ASC LIMIT 1
      ");
      $dt = $res['data'][0];
      $dt['title'] = 'Payment Ledger for '.$dt['po_number'];
      $dt['amount'] = (($dt['total_lot_quantity'] + $dt['total_cross_sor_quantity']) * $dt['purchase_price']);
      $res['data'][0] = $dt;
      // print_r($res);die();
      
    }//End if condition
    $res['data'] = $res['data'][0];
    // print_rp($res);die();
    if(!$allowHistory){$balanceUpon = '1';}//If history is not allow then ignore setting and force ledger
    $res['data']['ledgerType'] = $balanceUpon;
    #-------------------------------------------------------------------------#
  
    #Add date range if available ===========================================#
    $dateCol = "DATE_FORMAT(STR_TO_DATE(sopoam.tr_date,'%d-%m-%Y'),'%Y-%m-%d')";
    $dateCondition = gjEntriesDateRangeVariable($fromDate,$toDate,'AND',$dateCol);
    #=======================================================================#

    #Add date range if available ===========================================#
    if($dateCondition AND @$fromDate){
      $opDateCol = "DATE_FORMAT(STR_TO_DATE(tr_date,'%d-%m-%Y'),'%Y-%m-%d')";
      $amountCon = $type == 'so' ? "COALESCE(amount_in, '') != ''" : "COALESCE(amount_out, '') != ''";
      $lastDateForBalance = date('Y-m-d', strtotime($fromDate.'-1 days'));
      $dt = dbQuery("SELECT SUM(amount_in) AS amount_in, SUM(amount_out) AS amount_out FROM $po_so_amount_table WHERE $refCol = '$refId' AND $amountCon AND $opDateCol <= '$lastDateForBalance' ORDER BY $opDateCol ASC");
      // print_r($dt);
      $dt = $dt['data'][0];
      $res['data']['so_date'] = date('d-m-Y',strtotime($lastDateForBalance));
      $res['data']['po_date'] = date('d-m-Y',strtotime($lastDateForBalance));
      $res['data']['amount'] = $res['data']['amount'] + ($type == 'po' ? ($dt['amount_in'] - $dt['amount_out']) : ($dt['amount_out'] - $dt['amount_in']));
      $res['data']['description'] = 'Opening Balance';
    }//End if condition
    #======================================================================#

    #Get PO/SO Amount and Tr Code---------------------------------------------#
    $data = dbQuery("
      SELECT 
      sopoam.tr_date,sopoam.amount_in,sopoam.amount_out,
      reTable.tr_code AS reTrCode, reTable.rep_code AS repTrCode,
      pyTable.tr_code AS pyTrCode,
      chTable.tr_code AS chTrCode,
      chTable.id,
      gje.description
      FROM $po_so_amount_table AS sopoam 
      LEFT JOIN $re_table AS reTable ON sopoam.re_ref_id = reTable.id
      LEFT JOIN $py_table AS pyTable ON sopoam.py_ref_id = pyTable.id
      LEFT JOIN $ch_table AS chTable ON sopoam.ch_ref_id = chTable.id
      LEFT JOIN $gj_entries_table AS gje ON sopoam.gj_entry_desc_ref_id = gje.id
      WHERE sopoam.$refCol = '$refId' $dateCondition ORDER by $dateCol ASC
    ");
    // print_rp($data);die();
    $data = $data['data'];
    #-------------------------------------------------------------------------#
  
    //If it's Soda then set soda as balance otherwise set '0'
    $ledger = array();
    $totalDebit = array();
    $totalCredit = array();
    $allDates = array();
    //$acNature = ($type === 'so' ? '1' : '0');
    $acNature = '1';
    if($balanceUpon == '1'){
      $balance = $res['data']['amount'];
      $date = ($type == 'so' ? $res['data']['so_date'] : $res['data']['po_date']);
      $debit = ($type == 'po' ? $res['data']['amount'] : '0');
      $credit = ($type == 'po' ? '0' : $res['data']['amount']);
      $ledger = array(
        array(
          'key' => 0, 
          'tr_date' => $date, 
          'tr_code' => ($type == 'so' ? $res['data']['so_number'] : $res['data']['po_number']), 
          'debit' => $debit,
          'credit' => $credit,
          'description' => $res['data']['description'], 
          'balance' => addDefaultDecimal($res['data']['amount'],true)
        ));
        $ledger[0] = getAmountInOutVariable($ledger[0],$acNature);
        $ledger[0]['debit'] = addDefaultDecimal($ledger[0]['debit'],true);
        $ledger[0]['credit'] = addDefaultDecimal($ledger[0]['credit'],true);
        $totalDebit[] = $debit;
        $totalCredit[] = $credit;
        $allDates[] = $date;
    }else{
      // unset($data[0]);
      $balance = 0; 
    }//End if condition
  
    foreach($data as $k => $v){
      #Set Date--------------------------------------#
      // if($v['reDate']){$v['tr_date'] = $v['reDate'];}
      // if($v['pyDate']){$v['tr_date'] = $v['pyDate'];}
      // if($v['chDate']){$v['tr_date'] = $v['chDate'];}
      // if($v['sor_date']){$v['tr_date'] = $v['sor_date'];}
      // if($v['por_date']){$v['tr_date'] = $v['por_date'];}
      #-----------------------------------------------#
       if($type == 'so'){
        $v['reTrCode'] = $v['chTrCode'] ? $v['chTrCode'] : ($v['repTrCode'] ? $v['repTrCode'] : $v['reTrCode']);
        if($balanceUpon == '1'){//Set as Soda
          if(!$v['amount_in']){continue;}
          // $v['tr_code'] = 'Received ('.$v['reTrCode'].')';
          $v['tr_code'] = $v['reTrCode'];
          $balance = $balance - $v['amount_in'];
        }else{
          $v['tr_code'] = $v['reTrCode'];
          // $v['tr_code'] = $v['amount_out'] ? 'Goods Delivery' : 'Received Amount ('.$v['reTrCode'].')';
          $balance = $balance + $v['amount_out'];
          $balance = $balance - $v['amount_in'];
        }//End if condition
        $v['debit'] = $v['amount_in'];
        $v['credit'] = $v['amount_out'];
      }else{
        $v['pyTrCode'] = $v['chTrCode'] ? $v['chTrCode'] : ($v['repTrCode'] ? $v['repTrCode'] : $v['pyTrCode']);
        if($balanceUpon == '1'){//Set as Soda
          if(!$v['amount_out']){continue;}
          $v['tr_code'] = $v['pyTrCode'];
          // $v['tr_code'] = 'Paid ('.$v['pyTrCode'].')';
          $balance = $balance - $v['amount_out'];
        }else{
          $v['tr_code'] = $v['pyTrCode'];
          // $v['tr_code'] = $v['amount_in'] ? 'Goods Received' : 'Paid ('.$v['pyTrCode'].')';
          $balance = $balance + $v['amount_in'];
          $balance = $balance - $v['amount_out'];
        }//End if condition
        $v['debit'] = $v['amount_in'];
        $v['credit'] = $v['amount_out'];
      }//End if condition
      #Set total Debit Credit
      $totalDebit[] = $v['debit'];
      $totalCredit[] = $v['credit'];
      $allDates[] = $v['tr_date'];
      unset($v['amount_in']);
      unset($v['amount_out']);
      unset($v['reTrCode']);
      unset($v['repTrCode']);
      unset($v['pyTrCode']);
      unset($v['chTrCode']);
      unset($v['reDate']);
      unset($v['pyDate']);
      unset($v['chDate']);
      unset($v['sor_date']);
      unset($v['por_date']);
      $v = getAmountInOutVariable($v,$acNature);
      $v['debit'] = addDefaultDecimal($v['debit'],true);
      $v['credit'] = addDefaultDecimal($v['credit'],true);
      // $v['balance'] = addDefaultDecimal($balance,true);
      $v['balance'] = (($negativeToBracket AND $balance < 0) ? "(".addDefaultDecimal(abs($balance),true).")" : addDefaultDecimal($balance,true));
      $ledger[] = $v;
    }//End foreach
  
    $balance = ($type == 'po' ? (array_sum($totalDebit) - array_sum($totalCredit)) : array_sum($totalCredit) - array_sum($totalDebit));
    $currentMod = 'Nill';
    if($type === 'so' AND $balance > 0){$currentMod = 'Receivable';}//End if condition  
    if($type === 'so' AND $balance < 0){$currentMod = 'Payable';}//End if condition  
    if($type === 'po' AND $balance < 0){$currentMod = 'Receivable';}//End if condition
    if($type === 'po' AND $balance > 0){$currentMod = 'Payable';}//End if condition

    $res['data']['ledger'] = $ledger;
    $res['data']['totalDebit'] = addDefaultDecimal(array_sum($totalDebit),true);
    $res['data']['totalCredit'] = addDefaultDecimal(array_sum($totalCredit),true);
    $res['data']['type'] = $type;
    $res['data']['current_mod'] = $currentMod;
    $res['data']['min_date'] = date('d-m-Y',strtotime(min($allDates)));
    // $res['data']['balance'] = addDefaultDecimal($balance,true);
    $res['data']['balance'] = (($negativeToBracket AND $balance < 0) ? "(".addDefaultDecimal(abs($balance),true).")" : addDefaultDecimal($balance,true));
    // print_rp($res);
    return $res;
  }//End function

  function getLedgerRowBalance($debit,$credit,$balance,$acNature){
    // echo $debit.' - '.$credit.' - '.$balance.' === ';
    // print_r($balance);
    // #If join cat setting is off from setting then get Real category of account
    // #It effect on debit credit rule
    // if(!$_SESSION['dst']['reporting']['ledger']['joinCatEffectOnAccounts']){
    //   if($accountCatRefId === '1'){$catId = '1';}
    //   if($accountCatRefId === '2'){$catId = '2';}
    //   if($accountCatRefId === '3'){$catId = '3';}
    // }//End if condition
    $balance = (float) $balance;
    if($acNature === '0'){
      #Payable
      $balance = $balance + (float) $credit;
      $balance = $balance - (float) $debit;
      $label = $balance > 0 ? 'CR' : 'DR';      
    }//End if condition
    if($acNature === '1'){
      #Receivable
      $balance = $balance + (float) $debit;
      $balance = $balance - (float) $credit;
      $label = $balance > 0 ? 'DR' : 'CR';
    }//End if condition
    return array('balance' => $balance, 'drcrLabel' => $label);
  }//End function

  function getLedgerRowDebitCreditBalance($balance,$acNature){
    if($balance > 0){
      if($acNature === '0'){
        #Payable
        $debit = 0;
        $credit = abs($balance);
      }//End if condition  
      if($acNature === '1'){
        #Receivable
        $debit = abs($balance);
        $credit = 0;
      }//End if condition
    }else{
      if($acNature === '0'){
        #Payable
        $debit = abs($balance);
        $credit = 0;
      }//End if condition  
      if($acNature === '1'){
        #Receivable
        $debit = 0;
        $credit = abs($balance);
      }//End if condition
    }//End if condition
    return array('debit' => $debit, 'credit' => $credit);
  }//End function

  function getAmountInOutVariable($data,$acNature = false){
    // if(!$_SESSION['dst']['reporting']['ledger']['joinCatEffectOnAccounts']){
    //   if($accountCatRefId === '1'){$catId = '1';}
    //   if($accountCatRefId === '2'){$catId = '2';}
    //   if($accountCatRefId === '3'){$catId = '3';}
    // }//End if condition
    if($acNature === '0'){
      #Payable  
      $data['out'] = addDefaultDecimal($data['debit'],true);
      $data['in'] = addDefaultDecimal($data['credit'],true);
      $data['out_notFormat'] = $data['debit'] ? $data['debit'] : '';
      $data['in_notFormat'] = $data['credit'] ? $data['credit'] : '';
    }//End if condition  
    if($acNature === '1'){
      #Receivable
      $data['out'] = addDefaultDecimal($data['credit'],true);
      $data['in'] = addDefaultDecimal($data['debit'],true);
      $data['out_notFormat'] = $data['credit'] ? $data['credit'] : '';
      $data['in_notFormat'] = $data['debit'] ? $data['debit'] : '';
    }//End if condition
    return $data;
  }//End function

  function gjEntriesDateRangeVariable($fromDate,$toDate,$operator = false, $dateCol = 'DATE(gj_date)'){
    $dateCondition = '';
    if ($fromDate OR $toDate) {
      if ($fromDate) {$fromDate = date('Y-m-d', strtotime($fromDate));}
      if ($toDate) {$toDate = date('Y-m-d', strtotime($toDate));}
      if ($fromDate AND !$toDate) {$dateCondition = "$dateCol >= '$fromDate'";} //End if condition
      if (!$fromDate AND $toDate) {$dateCondition = "$dateCol <= '$toDate'";} //End if condition
      if ($fromDate and $toDate) {$dateCondition = "$dateCol BETWEEN '$fromDate' AND '$toDate'";} //End if condition
      #Set operator if available
      if($operator){$dateCondition = " $operator ".$dateCondition;}
    } //End if condition
    return $dateCondition;
  }//End function

  #Params : "(buyer/broker/seller),(34/74),fromDate,toDate"
  function getAccountsLedger($entriesFrom,$accountRefId,$fromDate,$toDate){
    global $coa_table,$gj_entries_table,$coa_account_type_table;
    $negativeToBracket = $_SESSION['dst']['reporting']['negativeValues']['negativeToBracket'];
    #Getting First Opening Balance from COA ================================//
    $arr = dbQuery("SELECT ac_type_ref_id,ac_name,op_balance_date,op_balance_dr,op_balance_cr FROM $coa_table WHERE id = '$accountRefId'")['data'][0];
    #Getting Account nature for Debit credit rules
    $acnData = dbQuery("SELECT type,nature FROM $coa_account_type_table WHERE id = '".$arr['ac_type_ref_id']."'")['data'][0];
    $accountType = $acnData['type'];
    $acNature = $acnData['nature'];
    #=======================================================================//

    #Set Opening Balance ===================================================//
    $opBalance = getLedgerRowBalance($arr['op_balance_dr'],$arr['op_balance_cr'],0,$acNature)['balance'];
    $opData = array('tr_date' => $arr['op_balance_date'], 'tr_code' => '', 'debit' => $arr['op_balance_dr'], 'credit' => $arr['op_balance_cr'],'description' => 'Opening Balance', 'balance' => $opBalance);
    $acName = $arr['ac_name'];
    #=======================================================================//

    #Add date range if available ===========================================#
    $dateCondition = gjEntriesDateRangeVariable($fromDate,$toDate,'AND');
    #=======================================================================#

    #Add date range if available ===========================================#
    if($dateCondition AND @$fromDate){
      $lastDateForBalance = date('Y-m-d', strtotime($fromDate.'-1 days'));
      $dt = dbQuery("SELECT SUM(debit) AS debit,SUM(credit) AS credit FROM $gj_entries_table WHERE account_ref_id = '".$_POST['account']."' AND DATE(gj_date) <= '$lastDateForBalance' ORDER BY DATE(gj_date) ASC");
      $dt = $dt['data'][0];
      $opData['tr_date'] = date('d-m-Y',strtotime($lastDateForBalance));
      $opData['debit'] = (int) $opData['debit'] + (int) $dt['debit'];
      $opData['credit'] = (int) $opData['credit'] + (int) $dt['credit']; 
      $opData['balance'] = getLedgerRowBalance($dt['debit'],$dt['credit'],$opData['balance'],$acNature)['balance'];
    }//End if condition
    #======================================================================#

    #Getting all General Journal Entries for this account ==================//
    $query = "SELECT gj_date AS tr_date,gj_ref_no AS tr_code,gj_cross_ref_no,debit,credit,description FROM $gj_entries_table WHERE account_ref_id = '".$_POST['account']."' $dateCondition  ORDER BY DATE(gj_date) ASC";
    $pdo_res = executePDO($query);
    $data = array();
    #Set Opening Balance if available
    $balance = 0;
    $totalDebit = array();
    $totalCredit = array();
    $allDates = array();
    if($opData['balance']){
      $balance = $opData['balance'];
      $totalDebit[] = @$opData['debit'];
      $totalCredit[] = @$opData['credit'];
      $allDates[] = $opData['tr_date'];
      #Add number format
      $opData = getAmountInOutVariable($opData,$acNature);
      $opData['debit_notFormat'] = @$opData['debit'] ? @$opData['debit'] : '';
      $opData['credit_notFormat'] = @$opData['credit'] ? @$opData['credit'] : '';
      $opData['balance_notFormat'] = @$opData['balance'];
      $opData['debit'] = addDefaultDecimal(@$opData['debit'],true);
      $opData['credit'] = addDefaultDecimal(@$opData['credit'],true);
      // $opData['balance'] = addDefaultDecimal(@$opData['balance'],true);
      $opData['balance'] = (($negativeToBracket AND $opData['balance'] < 0) ? "(".addDefaultDecimal(abs($opData['balance']),true).")" : addDefaultDecimal($opData['balance'],true));
      $opData['key'] = 0;
      $data[] = $opData;
    }//End if condition
    $i = 1;
    while($v = $pdo_res['data']->fetch()) {
      $v['key'] = $i;
      if($v['gj_cross_ref_no']){$v['tr_code'] = $v['gj_cross_ref_no'];}
      $v['tr_date'] = date('d-m-Y',strtotime($v['tr_date']));
      $balance = getLedgerRowBalance($v['debit'],$v['credit'],$balance,$acNature)['balance'];
      $v['balance_notFormat'] = $balance;
      unset($v['gj_cross_ref_no']);
      $v = getAmountInOutVariable($v,$acNature);
      $totalDebit[] = @$v['debit'];
      $totalCredit[] = @$v['credit'];
      $allDates[] = $v['tr_date'];
      $v['debit_notFormat'] = $v['debit'] ? $v['debit'] : '';
      $v['credit_notFormat'] = $v['credit'] ? $v['credit'] : '';
      #Add number format
      $v['debit'] = addDefaultDecimal($v['debit'],true);
      $v['credit'] = addDefaultDecimal($v['credit'],true);
      $v['balance'] = (($negativeToBracket AND $balance < 0) ? "(".addDefaultDecimal(abs($balance),true).")" : addDefaultDecimal($balance,true));
      $data[] = $v;
      $i++;
    } //End while loop

    $currentMod = 'Nill';
    if($acNature === '0' AND $balance < 0){$currentMod = 'Receivable';}//End if condition  
    if($acNature === '0' AND $balance > 0){$currentMod = 'Payable';}//End if condition  
    if($acNature === '1' AND $balance < 0){$currentMod = 'Payable';}//End if condition
    if($acNature === '1' AND $balance > 0){$currentMod = 'Receivable';}//End if condition

    $arr = array(
      'data' => $data, 
      'current_mod' => $currentMod,
      'ac_name' => $acName, 
      'account_type' => $accountType,
      'total_debit' => addDefaultDecimal(array_sum($totalDebit),true),
      'total_credit' => addDefaultDecimal(array_sum($totalCredit),true),
      'min_date' => sizeof($allDates) > 0  ? date('d-m-Y',strtotime(min($allDates))) : ' - ',
      'balance' => (($negativeToBracket AND $balance < 0) ? "(".addDefaultDecimal(abs($balance),true).")" : addDefaultDecimal($balance,true))
    );
    // $res = array('status' => true, 'data' => $data);
    return $arr;
  }//End function


  function getStockLedger($acRefId,$itemRefId,$varietyRefId,$originRefId,$godownRefId,$lotRefId,$companyRefId,$purchaseTypeRefId = false,$fromDate,$toDate){
    global $lot_quantity_table,$coa_table,$po_table,$so_table,$lot_list_table,$list_godown_table,$companies_table,$branches_table,$list_item_table,$list_variety_table,$list_origin_table;
    
    $fromDate = $fromDate ? date('Y-m-d', strtotime($fromDate)) : '';
    $toDate = $toDate ? date('Y-m-d', strtotime($toDate)) : '';

    //@ Main Query
    $query = "
      SELECT 
      lq.id, lq.quantity_in, lq.quantity_out, lq.po_ref_id, lq.so_ref_id, lq.inserted_date AS tr_date,lq.status, lq.adjustmentType,
      po.po_number,
      so.so_number,
      lot.lot_number,
      gd.godown_name,
      co.company_name,
      br.branch,
      
      coa.ac_name,

      it.item_abbr,it.item_name,
      vr.variety_abbr,vr.variety_title,
      ori.origin_abbr,ori.origin
      
      FROM $lot_quantity_table AS lq
      LEFT JOIN $po_table AS po ON lq.po_ref_id = po.id
      LEFT JOIN $so_table AS so ON lq.so_ref_id = so.id
      LEFT JOIN $lot_list_table AS lot ON lq.lot_ref_id = lot.id
      LEFT JOIN $list_godown_table AS gd ON lq.godown_ref_id = gd.id
      LEFT JOIN $companies_table AS co ON lq.company_ref_id = co.id
      LEFT JOIN $branches_table AS br ON lq.branch_ref_id = br.id

      INNER JOIN $coa_table AS coa ON lq.ac_ref_id = coa.id

      INNER JOIN $list_item_table AS it ON lq.item_ref_id = it.id
      INNER JOIN $list_variety_table AS vr ON lq.variety_ref_id = vr.id
      INNER JOIN $list_origin_table AS ori ON lq.origin_ref_id = ori.id
    ";
    
    //@ Where condition
    $whereCondition = array();
    if($acRefId){$whereCondition[] = "lq.ac_ref_id = '$acRefId'";}
    if($itemRefId){$whereCondition[] = "lq.item_ref_id = '$itemRefId'";}
    if($varietyRefId){$whereCondition[] = "lq.variety_ref_id = '$varietyRefId'";}
    if($originRefId){$whereCondition[] = "lq.origin_ref_id = '$originRefId'";}
    if($godownRefId){$whereCondition[] = "lq.godown_ref_id = '$godownRefId'";}
    if($lotRefId){$whereCondition[] = "lq.lot_ref_id = '$lotRefId'";}
    if($companyRefId){
      $companyRefId = explode('=>',$companyRefId);
      $whereCondition[] = "lq.company_ref_id = '".$companyRefId[0]."'";
      $whereCondition[] = "lq.branch_ref_id = '".@$companyRefId[1]."'";
    }//End if condition
    
    if($purchaseTypeRefId AND $purchaseTypeRefId !== 'all'){$whereCondition[] = "coa.purchase_type_ref_id = '$purchaseTypeRefId'";} 
    
    $whereDateCondition = array();
    if ($fromDate AND $toDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) BETWEEN '$fromDate' AND '$toDate'";
    }else if($fromDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) >= '$fromDate'";
    }else if($toDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) <= '$toDate'";
    } //End if condtion

    //@ Set where condition in query
    if(!empty($whereCondition) AND !empty($whereDateCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereCondition).' AND '.implode(' AND ',$whereDateCondition);
    }else if(!empty($whereCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereCondition);
    }else if(!empty($whereDateCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereDateCondition);
    }//End if condition
    
    // echo $query;die();
    //@ Getting Stock Data fom DB
    $data = dbQuery($query)['data'];

    //@ If there is no data then send this message
    if(sizeof($data) === 0){
      return array(
        'status' => false,
        'errorNotifyType' => 'message',
        'errorTitle' => 'Not Available',
        'errorMsg' => 'No data found'
      );
    }//End if condition for data count


    //@ Add date range if available ===========================================#
    if($fromDate){
      $lastDateForBalance = date('Y-m-d', strtotime($fromDate.'-1 days'));
      $dt = dbQuery("SELECT SUM(lq.quantity_in) AS quantity_in,SUM(lq.quantity_out) AS quantity_out FROM $lot_quantity_table AS lq WHERE ".(!empty($whereCondition) ? implode(' AND ',$whereCondition).' AND ' : '')." DATE(lq.inserted_date) <= '$lastDateForBalance' ORDER BY DATE(lq.inserted_date) ASC");
      $dt = $dt['data'][0];
      $dt['tr_date'] = $lastDateForBalance;
      $dt['tr_code'] = 'OP Balance';
      $dt['key'] = 0;
      // print_rp($opData);
      if($dt['quantity_in'] OR $dt['quantity_out']){array_unshift($data,$dt);}
    }//End if condition
    //@ ======================================================================#

    // print_rp($data);
    $totalIn = 0;
    $totalOut = 0;
    $allDates = array();
    foreach($data as $k => $v) {
      // $v['tr_code'] = '-';
      if(@$v['po_ref_id']){$v['tr_code'] = $v['po_number'];}
      if(@$v['so_ref_id']){$v['tr_code'] = $v['so_number'];}
      if(@$v['status'] === 'adjustment'){$v['tr_code'] = 'Adj By '.$v['adjustmentType'];}
      if(@$v['status'] === 'transfer'){$v['tr_code'] = 'Transfer ';}
      if(@!$v['tr_code']){$v['tr_code'] = '-';}
      unset($v['po_number'],$v['so_number']);

      $v['quantity_in'] = numberFloatDecimal($v['quantity_in']);
      $v['quantity_out'] = numberFloatDecimal($v['quantity_out']);

      $totalIn = $totalIn + $v['quantity_in'];
      $totalOut = $totalOut + $v['quantity_out'];

      $v['balance'] =  numberFloatDecimal($totalIn - $totalOut);
      $v['company_name'] = @$v['company_name'] ? $v['company_name'].($v['branch'] ? ' - '.$v['branch'] : '') : '';
      $allDates[] = $v['tr_date'];
      $v['tr_date'] = date('d-m-Y',strtotime($v['tr_date']));

      //@ Separate with variety and origin option in report
      if(!$itemRefId){
        $v['item=>variety'] = $v['item_name'].'=>'.$v['variety_title'];
        $v['item=>variety=>origin'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'];
        $v['item=>variety=>godown'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'];
        $v['item=>variety=>lot'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['lot_number'];
        $v['item=>variety=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['company_name'];

        $v['item=>variety=>origin=>godown'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'];
        $v['item=>variety=>origin=>lot'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['lot_number'];
        $v['item=>variety=>origin=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['company_name'];
        $v['item=>variety=>origin=>lot=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['lot_number'].'=>'.$v['company_name'];


        $v['item=>variety=>godown=>lot'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['item=>variety=>godown=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['item=>variety=>godown=>lot=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>variety=>lot=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>variety=>origin=>godown=>lot'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['item=>variety=>origin=>godown=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['item=>variety=>origin=>godown=>lot=>company'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>origin'] = $v['item_name'].'=>'.$v['origin'];
        $v['item=>origin=>godown'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'];
        $v['item=>origin=>lot'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['lot_number'];
        $v['item=>origin=>company'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['company_name'];
        $v['item=>origin=>godown=>lot'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['item=>origin=>godown=>company'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['item=>origin=>lot=>company'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['lot_number'].'=>'.$v['company_name'];
        $v['item=>origin=>godown=>lot=>company'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>godown'] = $v['item_name'].'=>'.$v['godown_name'];
        $v['item=>godown=>lot'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['item=>godown=>company'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['item=>godown=>lot=>company'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>lot'] = $v['item_name'].'=>'.$v['lot_number'];
        $v['item=>lot=>company'] = $v['item_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['item=>company'] = $v['item_name'].'=>'.$v['company_name'];

        /////////////////////////////////////////////////////////////////////////
        $v['variety=>origin'] = $v['variety_title'].'=>'.$v['origin'];
        $v['variety=>godown'] = $v['variety_title'].'=>'.$v['godown_name'];
        $v['variety=>lot'] = $v['variety_title'].'=>'.$v['lot_number'];
        $v['variety=>lot=>company'] = $v['variety_title'].'=>'.$v['lot_number'].'=>'.$v['company_name'];
        $v['variety=>company'] = $v['variety_title'].'=>'.$v['company_name'];
        
        $v['variety=>godown=>lot'] = $v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['variety=>godown=>company'] = $v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['variety=>godown=>lot=>company'] = $v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['variety=>origin=>godown'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'];
        $v['variety=>origin=>godown=>lot'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['variety=>origin=>godown=>company'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['variety=>origin=>godown=>lot=>company'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        $v['variety=>origin=>lot'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['lot_number'];
        $v['variety=>origin=>lot=>company'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['lot_number'].'=>'.$v['company_name'];
        $v['variety=>origin=>company'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['company_name'];
        
        ////////////////////////////////////////////////////////////////////
        $v['origin=>variety'] = $v['origin'].'=>'.$v['variety_title'];
        $v['origin=>godown'] = $v['origin'].'=>'.$v['godown_name'];
        $v['origin=>lot'] = $v['origin'].'=>'.$v['lot_number'];
        $v['origin=>company'] = $v['origin'].'=>'.$v['company_name'];
        $v['origin=>godown=>lot'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'];
        $v['origin=>godown=>company'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'];
        $v['origin=>lot=>company'] = $v['origin'].'=>'.$v['lot_number'].'=>'.$v['company_name'];
        $v['origin=>godown=>lot=>company'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];

        /////////////////////////////////////////////////////////////////
        $v['godown=>lot'] = $v['godown_name'].'=>'.$v['lot_number'];
        $v['godown=>lot=>company'] = $v['godown_name'].'=>'.$v['lot_number'].'=>'.$v['company_name'];
        $v['godown=>company'] = $v['godown_name'].'=>'.$v['company_name'];
        /////////////////////////////////////////////////////////////////
        $v['lot=>company'] = $v['lot_number'].'=>'.$v['company_name'];
        
      }//End if condition
      $data[$k] = $v;
    }//End foreach
    // print_rp($data);

    //@ Getting Header data like contract name, item, variety, origin, godown and lot name etc.
    //@ To show in report header at front-end
    //@ Using 1 instead of 0 because opening balance could be on index 0
    // $index = $fromDate ? 1 : 0;
    $headerData = array(
      'stock_for' => ($acRefId && !empty($data)) ? $data[0]['ac_name'] : 'All',
      'ac_name' => ($acRefId && !empty($data)) ? $data[0]['ac_name'] : 'All',
      'item_name' => ($itemRefId && !empty($data)) ? $data[0]['item_name'] : 'All',
      'variety_title' => ($varietyRefId && !empty($data)) ? $data[0]['variety_title'] : 'All',
      'origin' => ($originRefId && !empty($data)) ? $data[0]['origin'] : 'All',
      'godown_name' => ($godownRefId && !empty($data)) ? $data[0]['godown_name'] : 'All',
      'lot_number' => ($lotRefId && !empty($data)) ? $data[0]['lot_number'] : 'All',
      'company_name' => ($companyRefId && !empty($data)) ? $data[0]['company_name'] : 'All',
    );
    //@=======================================================================================//

    return array(
      'status' => true,
      'data' => $data, 
      'totalQuantityIn' => $totalIn,
      'totalQuantityOut' => $totalOut,
      'balance' => ($totalIn - $totalOut),
      'min_date' => !empty($allDates) ? date('d-m-Y',strtotime(min($allDates))) : '',
      'header' => $headerData
    );
  }//End function

  function getOnAccountStockLedger($acRefId,$itemRefId,$varietyRefId,$originRefId,$godownRefId,$onAccount,$companyRefId,$fromDate,$toDate){
    global $po_so_on_account_table,$coa_table,$po_table,$so_table,$list_godown_table,$companies_table,$branches_table,$list_item_table,$list_variety_table,$list_origin_table;
    
    $fromDate = $fromDate ? date('Y-m-d', strtotime($fromDate)) : '';
    $toDate = $toDate ? date('Y-m-d', strtotime($toDate)) : '';

    //@ Main Query
    $query = "
      SELECT 
      lq.id, lq.on_account_ref_id,lq.qty_in AS quantity_in, lq.qty_out AS quantity_out, lq.po_ref_id, lq.so_ref_id, lq.inserted_date AS tr_date,lq.status,lq.adjustmentType,
      po.po_number,
      so.so_number,
      co.company_name,
      br.branch,
      gd.godown_name,
      
      coa.ac_name,
      coaOnAccount.ac_name AS onAccount_ac_name,


      it.item_abbr,it.item_name,
      vr.variety_abbr,vr.variety_title,
      ori.origin_abbr,ori.origin
      
      FROM $po_so_on_account_table AS lq
      LEFT JOIN $po_table AS po ON lq.po_ref_id = po.id
      LEFT JOIN $so_table AS so ON lq.so_ref_id = so.id
      LEFT JOIN $list_godown_table AS gd ON lq.godown_ref_id = gd.id
      LEFT JOIN $companies_table AS co ON lq.company_ref_id = co.id
      LEFT JOIN $branches_table AS br ON lq.branch_ref_id = br.id

      INNER JOIN $coa_table AS coa ON lq.ac_ref_id = coa.id
      INNER JOIN $coa_table AS coaOnAccount ON lq.on_account_ref_id = coaOnAccount.id

      INNER JOIN $list_item_table AS it ON lq.item_ref_id = it.id
      INNER JOIN $list_variety_table AS vr ON lq.variety_ref_id = vr.id
      INNER JOIN $list_origin_table AS ori ON lq.origin_ref_id = ori.id
    ";
    
    //@ Where condition
    $whereCondition = array();
    if($acRefId){$whereCondition[] = "lq.ac_ref_id = '$acRefId'";}
    if($itemRefId){$whereCondition[] = "lq.item_ref_id = '$itemRefId'";}
    if($varietyRefId){$whereCondition[] = "lq.variety_ref_id = '$varietyRefId'";}
    if($originRefId){$whereCondition[] = "lq.origin_ref_id = '$originRefId'";}
    if($godownRefId){$whereCondition[] = "lq.godown_ref_id = '$godownRefId'";}
    if($onAccount){$whereCondition[] = "lq.on_account_ref_id = '$onAccount'";}
    if($companyRefId){
      $companyRefId = explode('=>',$companyRefId);
      $whereCondition[] = "lq.company_ref_id = '".$companyRefId[0]."'";
      $whereCondition[] = "lq.branch_ref_id = '".@$companyRefId[1]."'";
    }//End if condition
    
    $whereDateCondition = array();
    if ($fromDate AND $toDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) BETWEEN '$fromDate' AND '$toDate'";
    }else if($fromDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) >= '$fromDate'";
    }else if($toDate){
      $whereDateCondition[] = "DATE(lq.inserted_date) <= '$toDate'";
    } //End if condtion

    //@ Set where condition in query
    if(!empty($whereCondition) AND !empty($whereDateCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereCondition).' AND '.implode(' AND ',$whereDateCondition);
    }else if(!empty($whereCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereCondition);
    }else if(!empty($whereDateCondition)){
      $query .= ' WHERE '.implode(' AND ',$whereDateCondition);
    }//End if condition
    
    // echo $query;die();
    //@ Getting Stock Data fom DB
    $data = dbQuery($query)['data'];
    // print_rp($data);die();
    //@ If there is no data then send this message
    if(sizeof($data) === 0){
      return array(
        'status' => false,
        'errorNotifyType' => 'message',
        'errorTitle' => 'Not Available',
        'errorMsg' => 'No data found'
      );
    }//End if condition for data count


    //@ Add date range if available ===========================================#
    if($fromDate){
      $lastDateForBalance = date('Y-m-d', strtotime($fromDate.'-1 days'));
      $dt = dbQuery("SELECT SUM(lq.quantity_in) AS quantity_in,SUM(lq.quantity_out) AS quantity_out FROM $lot_quantity_table AS lq WHERE ".(!empty($whereCondition) ? implode(' AND ',$whereCondition).' AND ' : '')." DATE(lq.inserted_date) <= '$lastDateForBalance' ORDER BY DATE(lq.inserted_date) ASC");
      $dt = $dt['data'][0];
      $dt['tr_date'] = $lastDateForBalance;
      $dt['tr_code'] = 'OP Balance';
      $dt['key'] = 0;
      // print_rp($opData);
      if($dt['quantity_in'] OR $dt['quantity_out']){array_unshift($data,$dt);}
    }//End if condition
    //@ ======================================================================#

    // print_rp($data);
    $totalIn = 0;
    $totalOut = 0;
    $allDates = array();
    foreach($data as $k => $v) {
      // $v['tr_code'] = '-';
      if(@$v['po_ref_id']){$v['tr_code'] = $v['po_number'];}
      if(@$v['so_ref_id']){$v['tr_code'] = $v['so_number'];}
      if(@$v['status'] === 'adjustment'){$v['tr_code'] = 'Adj By '.$v['adjustmentType'];}
      if(@!$v['tr_code']){$v['tr_code'] = '-';}
      if(@!$v['godown_name']){$v['godown_name'] = '-';}
      unset($v['po_number'],$v['so_number']);

      $v['quantity_in'] = numberFloatDecimal($v['quantity_in']);
      $v['quantity_out'] = numberFloatDecimal($v['quantity_out']);

      $totalIn = $totalIn + $v['quantity_in'];
      $totalOut = $totalOut + $v['quantity_out'];

      $v['balance'] =  numberFloatDecimal($totalIn - $totalOut);
      $v['company_name'] = @$v['company_name'] ? $v['company_name'].($v['branch'] ? ' - '.$v['branch'] : '') : '';
      $allDates[] = $v['tr_date'];
      $v['tr_date'] = date('d-m-Y',strtotime($v['tr_date']));

      // $v['on_account_ref_id'] = $v['on_account_ref_id'] ? $v['on_account_ref_id'] : '0';

      //@ Separate with variety and origin option in report
      $v['item=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>onAccount_ac_name'] = $v['origin'].'=>'.$v['onAccount_ac_name'];
      $v['godown=>onAccount_ac_name'] = $v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['ac_title=>onAccount_ac_name'] = $v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['company=>onAccount_ac_name'] = $v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['item=>variety=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['onAccount_ac_name'];
      $v['item=>godown=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>godown=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>godown=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>godown=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>godown=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>origin=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['item=>variety=>godown=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>godown=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>variety=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      
      $v['item=>variety=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['variety_title'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>godown=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['item=>origin=>godown=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>godown=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>origin=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['origin'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['item=>godown=>ac_title=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>godown=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['item=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['item=>ac_title=>company=>onAccount_ac_name'] = $v['item_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['variety=>origin=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>godown=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>ac_title=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>ac_title=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>godown=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>ac_title=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>godown=>ac_title=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>godown=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['variety=>origin=>ac_title=>company=>onAccount_ac_name'] = $v['variety_title'].'=>'.$v['origin'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['origin=>godown=>onAccount_ac_name'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>ac_title=>onAccount_ac_name'] = $v['origin'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>company=>onAccount_ac_name'] = $v['origin'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>godown=>ac_title=>onAccount_ac_name'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>godown=>company=>onAccount_ac_name'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>godown=>ac_title=>company=>onAccount_ac_name'] = $v['origin'].'=>'.$v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['origin=>ac_title=>company=>onAccount_ac_name'] = $v['origin'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];

      $v['godown=>ac_title=>onAccount_ac_name'] = $v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['onAccount_ac_name'];
      $v['godown=>company=>onAccount_ac_name'] = $v['godown_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      $v['godown=>ac_title=>company=>onAccount_ac_name'] = $v['godown_name'].'=>'.$v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];
      
      $v['ac_title=>company=>onAccount_ac_name'] = $v['ac_name'].'=>'.$v['company_name'].'=>'.$v['onAccount_ac_name'];


      
      $data[$k] = $v;
    }//End foreach
    // print_rp($data);

    //@ Getting Header data like contract name, item, variety, origin, godown and lot name etc.
    //@ To show in report header at front-end
    //@ Using 1 instead of 0 because opening balance could be on index 0
    // $index = $fromDate ? 1 : 0;
    $headerData = array(
      'stock_for' => ($acRefId && !empty($data)) ? $data[0]['ac_name'] : 'All',
      'ac_name' => ($acRefId && !empty($data)) ? $data[0]['ac_name'] : 'All',
      'item_name' => ($itemRefId && !empty($data)) ? $data[0]['item_name'] : 'All',
      'variety_title' => ($varietyRefId && !empty($data)) ? $data[0]['variety_title'] : 'All',
      'origin' => ($originRefId && !empty($data)) ? $data[0]['origin'] : 'All',
      'godown_name' => ($godownRefId && !empty($data)) ? $data[0]['godown_name'] : 'All',
      'company_name' => ($companyRefId && !empty($data)) ? $data[0]['company_name'] : 'All',
    );
    //@=======================================================================================//

    return array(
      'status' => true,
      'data' => $data, 
      'totalQuantityIn' => $totalIn,
      'totalQuantityOut' => $totalOut,
      'balance' => ($totalIn - $totalOut),
      'min_date' => !empty($allDates) ? date('d-m-Y',strtotime(min($allDates))) : '',
      'header' => $headerData
    );
  }//End function