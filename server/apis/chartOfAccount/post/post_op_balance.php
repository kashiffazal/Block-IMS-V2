<?php
 
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}

  #If password is posted then check it' correct or not
  if($_POST['password']){
    $res = dbQuery("SELECT password FROM $users_table WHERE id = '$session_user_id'");
    $password = $res['data'][0]['password'];
    if($_POST['password'] !== $password){
      $res['status'] = false;
      $res['errorNotify'] = true;
      $res['errorNotifyType'] = 'notify';
      $res['errorMsg'] = "Invalid Password";
      echo json_encode($res);die();
    }//End if condition
  }//End if condition
  
  $dateArr = json_decode($_POST['balancesDate'],true);
  $debitArr = json_decode($_POST['balancesDebit'],true);
  $creditArr = json_decode($_POST['balancesCredit'],true);

  #Date
  $colDate = array();
  $idsDate = array();
  $allDates = array();
  foreach($dateArr as $k => $v){
    $v = $v ? date('d-m-Y', strtotime($v)) : '';
    $colDate[] = "WHEN id = '$k' THEN '$v'" ;
    $idsDate[] = "'".$k."'";
    $allDates[] = $v ? date('Y-m-d', strtotime($v)) : '';
  }//End foreach

  #Debit Balance
  $colDebit = array();
  $idsDebit = array();
  // $totalDebit = 0;
  foreach($debitArr as $k => $v){
    $v = numberFloatDecimal($v);
    $colDebit[] = "WHEN id = '$k' THEN '$v'" ;
    $idsDebit[] = "'".$k."'";
    // $totalDebit = $totalDebit + (int) $v;
  }//End foreach

  #Credit Balance
  $colCredit = array();
  $idsCredit = array();
  // $totalCredit = 0;
  foreach($creditArr as $k => $v){
    $v = numberFloatDecimal($v);
    $colCredit[] = "WHEN id = '$k' THEN '$v'" ;
    $idsCredit[] = "'".$k."'";
    // $totalCredit = $totalCredit + (int) $v;
  }//End foreach

  // print_r($colDebit);
  // print_r($colCredit);
  // print_r($totalDebit);echo ' - ';print_r($totalCredit);die();

  #Update balances in DB
  $res = dbQuery("
    UPDATE $coa_table SET op_balance_date = (CASE ".implode(' ',$colDate)." END) WHERE id IN (".implode(',',$idsDate).");  
    UPDATE $coa_table SET op_balance_dr = (CASE ".implode(' ',$colDebit)." END) WHERE id IN (".implode(',',$idsDebit).");
    UPDATE $coa_table SET op_balance_cr = (CASE ".implode(' ',$colCredit)." END) WHERE id IN (".implode(',',$idsCredit).")
  ");

  if($res['status']){
    #If Total Debit and Total Credit of All accounts are not Equal then set difference balance in Retain Earning
    $allTotal = dbQuery("SELECT SUM(op_balance_dr) AS totalDebit, SUM(op_balance_cr) AS totalCredit FROM $coa_table WHERE id != '$retain_earning_ref_id'")['data'][0];
    $allTotal['totalDebit'] = numberFloatDecimal($allTotal['totalDebit']);
    $allTotal['totalCredit'] = numberFloatDecimal($allTotal['totalCredit']);
    // print_rp($allTotal);
    if($allTotal['totalDebit'] !== $allTotal['totalCredit']){
      #Set debit and credit difference account
      $recAc = $allTotal['totalDebit'] - $allTotal['totalCredit'];
      $recAcCredit = '';
      $recAcDebit = '';
      if($recAc > 0){
        $recAcCredit = $recAc;
      }else{
        $recAcDebit = abs($recAc);
      }//End if condition
      $retainEarningDate = max($allDates) ? date('d-m-Y',strtotime(max($allDates))) : date('d-m-Y',strtotime($server_date));
      $res = dbQuery("UPDATE $coa_table SET op_balance_date = '$retainEarningDate', op_balance_cr = '$recAcCredit', op_balance_dr = '$recAcDebit' WHERE id = '$retain_earning_ref_id'");
      // echo "UPDATE $coa_table SET op_balance_date = '$retainEarningDate', op_balance_cr = '$recAcCredit', op_balance_dr = '$recAcDebit' WHERE id = '$retain_earning_ref_id'";
      // print_rp($res);
    }//End if condition
  }//End if condition
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successMsg'] = "Opening balance(s) has been updated successfully";
  echo json_encode($res);

?>