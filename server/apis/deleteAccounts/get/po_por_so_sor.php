<?php

  $id = $_GET['id'];
  $type = $_GET['type']; 
  #Delete SO or PO accounts
  if($type === 'po'){
    $tables = array(
      array($po_table,'id'),
      array($por_table,'po_ref_id'),
      array($po_so_on_account_table,'po_ref_id'),
      array($po_so_amount_table,'po_ref_id'),
      array($lot_quantity_table,'po_ref_id'),
      array($py_table,'ref_number_po'),
      // array($re_table,'po_ref_id'),
      array($ex_table,'ref_number_po'),
      // array($ch_table,'po_ref_id'),
      array($gj_log_table,'po_ref_id'),
      array($gj_entries_table,'po_ref_id')
    );
  }//End if condition
  if($type === 'por'){
    $tables = array(
      array($por_table,'id'),
      array($po_so_on_account_table,'por_ref_id'),
      array($po_so_amount_table,'por_ref_id'),
      array($lot_quantity_table,'por_ref_id'),
      // array($py_table,'ref_number_po'),
      // array($re_table,'po_ref_id'),
      // array($ex_table,'ref_number_po'),
      // array($ch_table,'po_ref_id'),
      array($gj_log_table,'por_ref_id'),
      array($gj_entries_table,'por_ref_id')
    );
  }//End if condition
  if($type === 'so'){
    $tables = array(
      array($so_table,'id'),
      array($sor_table,'so_ref_id'),
      array($po_so_on_account_table,'so_ref_id'),
      array($po_so_amount_table,'so_ref_id'),
      array($lot_quantity_table,'so_ref_id'),
      // array($py_table,'ref_number_po'),
      // array($re_table,'po_ref_id'),
      // array($ex_table,'ref_number_po'),
      // array($ch_table,'po_ref_id'),
      array($gj_log_table,'so_ref_id'),
      array($gj_entries_table,'so_ref_id')
    );
  }//End if condition
  if($type === 'sor'){
    $tables = array(
      array($sor_table,'id'),
      array($po_so_on_account_table,'sor_ref_id'),
      array($po_so_amount_table,'sor_ref_id'),
      array($lot_quantity_table,'sor_ref_id'),
      // array($py_table,'ref_number_po'),
      // array($re_table,'po_ref_id'),
      // array($ex_table,'ref_number_po'),
      // array($ch_table,'po_ref_id'),
      array($gj_log_table,'sor_ref_id'),
      array($gj_entries_table,'sor_ref_id')
    );
  }//End if condition

  $res = array();
  foreach($tables  as $k => $v){
    $res[] = dbQuery("DELETE FROM $v[0] WHERE $v[1] = '$id'");
  }//End foreach

  print_rp($res);

?>