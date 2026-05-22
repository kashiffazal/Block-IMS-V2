<?php
    //@ Set Support variable for Make Narration with variables
    $supVar = array();
    $debitTitle = array();
    $creditTitle = array();
    $debitAcTitle = array();
    $creditAcTitle = array();
    $dt = json_decode($data['multi_gj_row_json'],true);
    
    //@ Get COA Ac Name from DB ======================================//
    $whereCon = array();
    foreach($dt['account_title'] as $v){$whereCon[] = "id = '$v'";}//End foreach
    $acName = dbQuery("SELECT id,ac_name AS account_title_name FROM $coa_table WHERE ".implode(' OR ',$whereCon),array('indexAsId' => true))['data']; 
    // $i = 1;foreach ($acName as $v) {$dt['account_title_name'][$i] = $acName[$dt['account_title'][$i]]['account_title_name']; $i++;}//End foreach
    $i = 1;foreach ($dt['account_title'] as $v) {$dt['account_title_name'][$i] = $acName[$dt['account_title'][$i]]['account_title_name'];$i++;}//End foreach
    // print_rp($acName);
    //@===============================================================//    
    // print_rp($dt);
    //@ Debit and Credit Arr
    foreach ($dt['account_title'] as $k => $item) {
        if ($dt['debit'][$k]) { 
          $debitTitle[] = $dt['debit'][$k];
          $debitAcTitle[] = $dt['account_title_name'][$k]; 
        }//End if condition
        if ($dt['credit'][$k]) {
          $creditTitle[] = $dt['credit'][$k];
          $creditAcTitle[] = $dt['account_title_name'][$k];
        }//End if condition
    }//End foreach

    foreach ($dt['account_title'] as $key => $item) {
      $supVar['debit'] = implode(', ',$debitTitle);
      $supVar['credit'] = implode(', ',$creditTitle);
      $supVar['ac_title_debit'] = implode(', ',$debitAcTitle);
      $supVar['ac_title_credit'] = implode(', ',$creditAcTitle);
      // $supVar['description'] = $dt['description'][$key];
      $acTitleWithAmountDebit = array();
      $acTitleWithAmountCredit = array();
      foreach ($dt['account_title'] as $k => $v) {
        if ($dt['debit'][$k]) {$acTitleWithAmountDebit[] = $dt['account_title_name'][$k].' '.$dt['debit'][$k];}
        if ($dt['credit'][$k]) {$acTitleWithAmountCredit[] = $dt['account_title_name'][$k].' '.$dt['credit'][$k];}
      }//End foreach
      $supVar['ac_title_with_amount_debit'] = implode(', ',$acTitleWithAmountDebit);
      $supVar['ac_title_with_amount_credit'] = implode(', ',$acTitleWithAmountCredit);
    }//End foreach

    // print_rp($debitAcTitle);
    // print_rp($creditAcTitle);
    // print_rp($supVar);die();
