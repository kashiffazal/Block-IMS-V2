<?php
  // print_rp($_POST);
  
  $entriesFrom = $_POST['entries_from'];
  
  //@ Getting Contracts / Purchase accounts stocks
  if($entriesFrom === 'contracts'){
    /* //@ If there is contract and it's has All value like all=>44 / all=>45
    /* //@ It's mean all Local Purchase stock or All Import Stock */
    if($_POST['account'] === 'all=>44' OR $_POST['account'] === 'all=>45' OR $_POST['account'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allImportOrLocalPurchase.php';
      $resType = 'stock_ledger_all_purchase';
      $p = $_POST['account'];
      $stockBalanceOf = ($p === 'all=>44' ? 'All Local Purchase Accounts' : (($p === 'all=>45' ? 'All Import Purchase Accounts' : ($p === 'all=>all' ? 'All Purchase Accounts' : ''))));
    }else{
      include './reporting/post/includes/stockLedgerIncludes/ledgerByContract.php';
      //$data, $tableData, $tableCol, $minDate
      $resType = 'stock_ledger';
    }//End if condition  
  }//End if condition

  // print_rp($_POST);

  //@ Getting Items stocks
  if($entriesFrom === 'item'){
    if($_POST['item_ref_id'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allItem.php';
      $resType = 'stock_ledger_all_item';
      $stockBalanceOf = 'All Items';
    }else{
      include './reporting/post/includes/stockLedgerIncludes/ledgerByItem.php';
      $resType = 'stock_ledger';
      $data['header']['stock_for'] = $tableData['data'][0]['item_name'];
    }//End if condition
  }//End if condition

  //@ Getting Variety stocks
  if($entriesFrom === 'variety'){
    if($_POST['variety_ref_id'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allVariety.php';
      $resType = 'stock_ledger_all_variety';
      $stockBalanceOf = 'All Variety';
    }else{
      include './reporting/post/includes/stockLedgerIncludes/ledgerByVariety.php';
      $resType = 'stock_ledger';
      $data['header']['stock_for'] = $tableData['data'][0]['variety_title'];
    }//End if condition
  }//End if condition

  //@ Getting Origin stocks
  if($entriesFrom === 'origin'){
    if($_POST['origin_ref_id'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allOrigin.php';
      $resType = 'stock_ledger_all_origin';
      $stockBalanceOf = 'All Origin';
    }else{
      include './reporting/post/includes/stockLedgerIncludes/ledgerByOrigin.php';
      $resType = 'stock_ledger';
      $data['header']['stock_for'] = $tableData['data'][0]['origin'];
    }//End if condition
  }//End if condition

  //@ Getting Godown stocks
  if($entriesFrom === 'godown'){
    if($_POST['godown_ref_id'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allGodown.php';
      $resType = 'stock_ledger_all_godown';
      $stockBalanceOf = 'All Godown';
    }else{
      include './reporting/post/includes/stockLedgerIncludes/ledgerByGodown.php';
      $resType = 'stock_ledger';
      $data['header']['stock_for'] = $tableData['data'][0]['godown_name'];
    }//End if condition
  }//End if condition

  //@ Getting Lot stocks
  if($entriesFrom === 'lot'){
    if($_POST['lot_ref_id'] === 'all=>all'){
      include './reporting/post/includes/stockLedgerIncludes/allLot.php';
      $resType = 'stock_ledger_all_lot';
      $stockBalanceOf = 'All Lot';
    }else{
      //? Remove godown id from lot
      $_POST['lot_ref_id'] = explode('=>',$_POST['lot_ref_id'])[0];
      include './reporting/post/includes/stockLedgerIncludes/ledgerByLot.php';
      $resType = 'stock_ledger';
      $data['header']['stock_for'] = $tableData['data'][0]['lot_number'];
    }//End if condition
  }//End if condition

    //@ Getting On Accounts
    if($entriesFrom === 'onAccounts'){
      if($_POST['on_account_ref_id'] === 'all=>all'){
        include './reporting/post/includes/stockLedgerIncludes/allOnAccount.php';
        $resType = 'stock_ledger_all_on_account';
        $stockBalanceOf = 'All On Accounts';
      }else{
        include './reporting/post/includes/stockLedgerIncludes/ledgerByOnAccount.php';
        $resType = 'stock_ledger';
        $data['header']['stock_for'] = $tableData['data'][0]['onAccount_ac_name'];
      }//End if condition
    }//End if condition

  #Creating and save HTML
  $tableColForHTML = $tableCol;
  include './reporting/post/includes/partial_includes/table_header.php';//$htmlHeader;
  include './reporting/post/includes/partial_includes/table_footer.php';//$htmlFooter;
  $html = createHTMLTableForListData($tableColForHTML,$tableData['data'],false);
  $html = $htmlHeader.$html.$htmlFooter;
  $fileName = strtolower(str_replace(' ','_','stock_ledger_of_')) . $session_user_id;
  $savedHTMLFile = saveFile($fileName.'.html',$html,$folderPath);//Save html file for export
  
  #Set response variable
  $res = array();
  $res['status'] = true;
  $res['fileName'] = $savedHTMLFile['fileName'];
  $res['resType'] = $resType;
  $res['data'] = array(
    // 'html' => $html, 
    'tableCol' => $tableCol,
    'data' => $tableData['data'], 
    // 'ac_type' =>  $accountType, 
    // 'current_mod' => $currentMod,
    // 'ac_name' => $acName,
    'header' => array(
      'label' => 'Stock Ledger of',
      'sub_label' => ucwords(str_replace('_',' ',$entriesFrom)),
      'stock_for' => @$data['header']['stock_for'],
      'ac_name' => @$data['header']['ac_name'],
      'item' => @$data['header']['item_name'],
      'variety' => @$data['header']['variety_title'],
      'origin' => @$data['header']['origin'],
      'godown_name' => @$data['header']['godown_name'],
      'lot_number' => @$data['header']['lot_number'],
      'company_name' => @$data['header']['company_name'],
      'from_date' => @$_POST['from_date'] ? @$_POST['from_date'] : $minDate,
      'to_date' => $_POST['to_date'] ? $_POST['to_date'] : date('d-m-Y',strtotime($server_date)),
      'stock_balance_of' => @$stockBalanceOf
    ),
    'balance' => array(numberFloatDecimal($tableData['total_in']),numberFloatDecimal($tableData['total_out']),numberFloatDecimal($tableData['balance']))
  );
  // print_rp($data['header']);
  echo json_encode($res);
?>