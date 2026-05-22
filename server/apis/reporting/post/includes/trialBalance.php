<?php

  $allowZeroBalance = @$_POST['zero_value_accounts'];
  $fromDate = @$_POST['from_date'];
  $toDate = $_POST['to_date'];
  $dateRange = gjEntriesDateRangeVariable($fromDate,$toDate,'WHERE ');
  $negativeWithMinus = $_SESSION['dst']['reporting']['negativeValues']['negativeWithMinus'];
  $negativeToBracket = $_SESSION['dst']['reporting']['negativeValues']['negativeToBracket'];
  $negativeToPositive = $_SESSION['dst']['reporting']['negativeValues']['negativeToPositive'];
  $showAccountType = $_SESSION['dst']['reporting']['trailBalance']['showAccountType'];
  $showDebitCreditLabelCol = $_SESSION['dst']['reporting']['trailBalance']['showDebitCreditLabelCol'];

  $debitCreditCol = $_SESSION['dst']['reporting']['trailBalance']['amountCol']['debitCreditCol'];
  $debitCreditAndBalanceCol = $_SESSION['dst']['reporting']['trailBalance']['amountCol']['debitCreditAndBalanceCol'];
  $balanceCol = $_SESSION['dst']['reporting']['trailBalance']['amountCol']['balanceCol'];

  #Get Debit Credit Total for all individual accounts from GJ Entries
  $entData = dbQuery("SELECT gj_date,account_ref_id,SUM(debit) AS debit,SUM(credit) AS credit FROM $gj_entries_table $dateRange GROUP BY account_ref_id",array('indexAsId' => 'account_ref_id'))['data'];
  // print_r($entData);die();
  #Get All COA accounts with there Opening Balances
  $coaData = dbQuery("SELECT coa.id,coa.ac_name,coa.op_balance_date,coa.op_balance_dr,coa.op_balance_cr, coaNature.nature,coaNature.type FROM $coa_table AS coa LEFT JOIN $coa_account_type_table AS coaNature ON coa.ac_type_ref_id = coaNature.id",array('indexAsId' => true))['data'];
  // print_rp($coaData);

  $i = 1;
  $arr = array();
  $totalDebit = array();
  $totalCredit = array();
  $allDates = array();
  foreach($coaData as $v){
    #Date range in Opening Balance (Date Compare)
    if($fromDate AND dateCpr($v['op_balance_date'],'<=',$fromDate)){
      $v['op_balance_dr'] = 0;
      $v['op_balance_cr'] = 0;
    }//End if condition
    if($toDate AND dateCpr($v['op_balance_date'],'>=',$toDate)){
      $v['op_balance_dr'] = 0;
      $v['op_balance_cr'] = 0;
    }//End if condition

    $v['debit'] = @$entData[$v['id']]['debit'] + (float) $v['op_balance_dr'];
    $v['credit'] = @$entData[$v['id']]['credit'] + (float) $v['op_balance_cr'];
    $drcrBalAnbLabel = getLedgerRowBalance($v['debit'],$v['credit'],0,$v['nature']);
    $v['balance'] = $drcrBalAnbLabel['balance'];
    $v['drcrLabel'] = $drcrBalAnbLabel['drcrLabel'];

    // if($debitCreditCol){
      $drcr = getLedgerRowDebitCreditBalance($v['balance'],$v['nature']);
      $v['debit'] = $drcr['debit'];
      $v['credit'] = $drcr['credit'];
    // }//End if condition

    #Set date array for getting MAX and MIN date
    if(@$entData[$v['id']]['gj_date']){$allDates[] = $entData[$v['id']]['gj_date'];}
    if($v['op_balance_date']){$allDates[] = date('Y-m-d',strtotime($v['op_balance_date']));}
    #Allow zero balance or not in list
    if($v['balance'] != 0 OR $allowZeroBalance){
      $v['key'] = $i;
      $totalDebit[] = $v['debit'];
      $totalCredit[] = $v['credit'];
      $v = getAmountInOutVariable($v,$v['nature']);
      $v['debit_notFormat'] = $v['debit'];
      $v['credit_notFormat'] = $v['credit'];
      $v['balance_notFormat'] = $v['balance'];
      #Format numbers
      $v['debit'] = addDefaultDecimal($v['debit'],true);
      $v['credit'] = addDefaultDecimal($v['credit'],true);

      if($v['balance'] < 0){
        if($negativeWithMinus){$v['balance'] = addDefaultDecimal($v['balance']);}
        if($negativeToBracket){$v['balance'] = "(".addDefaultDecimal(abs($v['balance']),true).")";}
        if($negativeToPositive){$v['balance'] = addDefaultDecimal(abs($v['balance']),true);}
      }else{
        $v['balance'] = addDefaultDecimal($v['balance'],true);
      }//End if condition
      
      $arr[] = $v;
      $i++;
    }//End if condition
  }//End foreach
  #Total Balances
  // print_rp(array_sum($totalDebit));
  $totalDebit = numberFloatDecimal(array_sum($totalDebit));
  $totalCredit = numberFloatDecimal(array_sum($totalCredit));
  $minDate = date('d-m-Y',strtotime(min($allDates)));
  // echo $totalDebit.' | '.$totalCredit.' | '.($totalDebit - $totalCredit);
  // print_rp($allDates);
  // print_rp($arr);
  // die();

  #Set cols for HTML
  $tableCol = array(array('title' => 'Account Title', 'dataIndex' => 'ac_name', 'align' => 'left', 'width' => '55%', 'filterFieldWidth' => '54.6%', 'filterPlaceholder' => 'Filter Account Title','sorter' => 'string'));
  if($showAccountType){$tableCol[1] = array('title' => 'AC Type', 'dataIndex' => 'type', 'align' => 'center', 'width' => '10%', 'filterFieldWidth' => '10%', 'filterPlaceholder' => 'Filter Type', 'sorter' => 'string');}//End if condition
  if(!$balanceCol){$tableCol[2] = array('title' => 'Debit', 'dataIndex' => 'debit_notFormat', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10%', 'filterPlaceholder' => 'Filter Debit', 'sorter' => 'number');}
  if(!$balanceCol){$tableCol[3] = array('title' => 'Credit', 'dataIndex' => 'credit_notFormat', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10%', 'filterPlaceholder' => 'Filter Credit', 'sorter' => 'number');}
  if(!$debitCreditCol){$tableCol[4] = array('title' => 'Balance', 'dataIndex' => 'balance_notFormat', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10%', 'filterPlaceholder' => 'Filter Balance', 'sorter' => 'number');}
  if($showDebitCreditLabelCol){$tableCol[5] = array('title' => '', 'dataIndex' => 'drcrLabel', 'align' => 'center', 'width' => '5%', 'filterFieldWidth' => '5.4%', 'filterPlaceholder' => 'Filter', 'sorter' => 'string');}//End if condition 

  #Avoid Debit Credit and Add In Out concept
  if(!$balanceCol AND $_SESSION['dst']['reporting']['debitCreditOrInOut'] === '2'){
    $tableCol[2]['title'] = 'Amount In';
    $tableCol[2]['dataIndex'] = 'in_notFormat';
    $tableCol[2]['filterPlaceholder'] = 'Filter Amount In';
    $tableCol[3]['title'] = 'Amount Out';
    $tableCol[3]['dataIndex'] = 'out_notFormat';
    $tableCol[3]['filterPlaceholder'] = 'Filter Amount Out';
  }//End if condition
  
  #Creating HTML
  $tableColForHTML = $tableCol;
  if(!$balanceCol){
    if($_SESSION['dst']['reporting']['debitCreditOrInOut'] === '2'){
      $tableColForHTML[2]['dataIndex'] = 'in';
      $tableColForHTML[3]['dataIndex'] = 'out';
    }else{
      $tableColForHTML[2]['dataIndex'] = 'debit';
      $tableColForHTML[3]['dataIndex'] = 'credit';
    }//End if condition
  }//End if condition
  if(!$debitCreditCol){$tableColForHTML[4]['dataIndex'] = 'balance';}

  #Reset keys for front-end
  $tableCol = array_values($tableCol);
  // print_r($tableCol);

  include './reporting/post/includes/partial_includes/table_header.php';//$htmlHeader;
  include './reporting/post/includes/partial_includes/table_footer.php';//$htmlFooter;
  $html = createHTMLTableForListData($tableColForHTML,$arr,false);
  $html = $htmlHeader.$html.$htmlFooter;
  $fileName = strtolower(str_replace(' ','_','trial_balance_')) . $session_user_id;
  $savedHTMLFile = saveFile($fileName.'.html',$html,$folderPath);//Save html file for export

  #Set response variable
  $reportTitle1 = "Trial Balance";
  // $reportTitle2 = 'From '.(@$_POST['from_date'] ? $_POST['from_date'] : $minDate). ' To '.(@$_POST['to_date'] ? $_POST['to_date'] : date('d-m-Y',strtotime($server_date)));
  
  #Set response variable
  $res = array();
  $res['status'] = true;
  $res['fileName'] = $savedHTMLFile['fileName'];
  $res['resType'] = 'trial_balance';
  $res['data'] = array(
    // 'html' => $html, 
    'tableCol' => $tableCol,
    'data' => $arr,
    'label' => $reportTitle1, 
    // 'desc' => $reportTitle2, 
    'from_date' => @$_POST['from_date'] ? $_POST['from_date'] : $minDate,
    'to_date' => $_POST['to_date'] ? $_POST['to_date'] : date('d-m-Y',strtotime($server_date)),
    'amounts' => array(
      addDefaultDecimal($totalDebit,true),
      addDefaultDecimal($totalCredit,true),
      addDefaultDecimal(($totalDebit-$totalCredit),true),
      ($totalDebit-$totalCredit)
      )
    );
  // print_rp($res);
  echo json_encode($res);



?>