<?php
  $entriesFrom = $_POST['entries_from'];
  if($entriesFrom === 'po' OR $entriesFrom === 'so'){
    $res = ledgerSOPOAmount($entriesFrom,$_POST['account'],false,$_POST['from_date'],$_POST['to_date']);
    $acName = @$res['data']['po_number'] ? @$res['data']['po_number'] : @$res['data']['so_number'];
    $accountType = $entriesFrom === 'po' ? 'Liability' : 'Assets';
    $currentMod = $res['data']['current_mod'];
    $minDate = $res['data']['min_date'];
    $tableData = array();
    $tableData['data'] = $res['data']['ledger'];
    $tableData['total_debit'] = $res['data']['totalDebit'];
    $tableData['total_credit'] = $res['data']['totalCredit'];
    $tableData['balance'] = $res['data']['balance'];
    #Get EntryFrom or Category Name
    if($entriesFrom === 'po'){$entriesFrom = 'Purchase Order';}
    if($entriesFrom === 'so'){$entriesFrom = 'Sale Order';}
    // print_rp($res);
  }else{
    $tableData = getAccountsLedger($entriesFrom,$_POST['account'],$_POST['from_date'],$_POST['to_date']);
    $acName = $tableData['ac_name'];
    $accountType = $tableData['account_type'];
    $currentMod = $tableData['current_mod'];
    $minDate = $tableData['min_date'];
    #Get EntryFrom or Category Name
    $entriesFrom = dbQuery("SELECT category FROM $coa_account_category_table WHERE id = '$entriesFrom'")['data'][0]['category'];
  }//End if condition

  $tableCol = array(
    array('title' => 'Date', 'dataIndex' => 'tr_date', 'align' => 'left', 'width' => '8%', 'filterFieldWidth' => '8%'),
    array('title' => 'Ref No', 'dataIndex' => 'tr_code', 'align' => 'left', 'width' => '13%', 'filterFieldWidth' => '13%'),
    array('title' => 'Description', 'dataIndex' => 'description', 'align' => 'left', 'width' => '49%', 'filterFieldWidth' => '48.6%'),
    array('title' => 'Debit', 'dataIndex' => 'debit', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10%'),
    array('title' => 'Credit', 'dataIndex' => 'credit', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10%'),
    array('title' => 'Balance', 'dataIndex' => 'balance', 'align' => 'right', 'width' => '10%', 'filterFieldWidth' => '10.4%'),
  );
  #Avoid Debit Credit and Add In Out concept
  if($_SESSION['dst']['reporting']['debitCreditOrInOut'] === '2'){
    $tableCol[3]['title'] = 'Amount In';
    $tableCol[3]['dataIndex'] = 'in';
    $tableCol[4]['title'] = 'Amount Out';
    $tableCol[4]['dataIndex'] = 'out';
  }//End if condition
  #Creating ans save HTML
  $tableColForHTML = $tableCol;
  if($_SESSION['dst']['reporting']['debitCreditOrInOut'] === '2'){
    $tableColForHTML[3]['dataIndex'] = 'in';
    $tableColForHTML[4]['dataIndex'] = 'out';
  }else{
    $tableColForHTML[3]['dataIndex'] = 'debit';
    $tableColForHTML[4]['dataIndex'] = 'credit';
  }//End if condition
  $tableColForHTML[5]['dataIndex'] = 'balance';
  include './reporting/post/includes/partial_includes/table_header.php';//$htmlHeader;
  include './reporting/post/includes/partial_includes/table_footer.php';//$htmlFooter;
  $html = createHTMLTableForListData($tableColForHTML,$tableData['data'],false);
  $html = $htmlHeader.$html.$htmlFooter;
  $fileName = strtolower(str_replace(' ','_','ledger_of_')) . $session_user_id;
  $savedHTMLFile = saveFile($fileName.'.html',$html,$folderPath);//Save html file for export
  
  #Set response variable
  // $dateTime = (@$_POST['from_date'] ? 'From '.$_POST['from_date'] : '').(@$_POST['to_date'] ? ' To '.$_POST['to_date'] : '');
  // $fromDate = 
  // if(@$_POST['from_date'] OR @$_POST['to_date']){$desc = $desc.' | '.$dateTime;}
  $res = array();
  $res['status'] = true;
  $res['fileName'] = $savedHTMLFile['fileName'];
  $res['resType'] = 'ledger';
  $res['data'] = array(
    // 'html' => $html, 
    'tableCol' => $tableCol,
    'data' => $tableData['data'],
    'label' => 'Ledger of', 
    'sub_label' => $entriesFrom,
    'ac_type' =>  $accountType, 
    'current_mod' => $currentMod,
    'ac_name' => $acName,
    'from_date' => $_POST['from_date'] ? $_POST['from_date'] : $minDate,
    'to_date' => $_POST['to_date'] ? $_POST['to_date'] : date('d-m-Y',strtotime($server_date)),
    'amounts' => array($tableData['total_debit'],$tableData['total_credit'],$tableData['balance'])
  );
  // print_rp($res);
  echo json_encode($res);
?>