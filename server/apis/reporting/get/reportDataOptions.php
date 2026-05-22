<?php

  include './reporting/reportingFunctions.php';
  $data['report_type'] = array(
    array('label' => 'General Journal', 'value' => 'GJ' ,'data' => array(
      array( 'label' => 'All', 'value' => 'All' ),
      array( 'label' => 'GJ Book', 'value' => 'GJ_Book' ),
      array( 'label' => 'PO Receive', 'value' => 'PO_Receive' ),
      array( 'label' => 'SO Delivery', 'value' => 'SO_Delivery' ),
      array( 'label' => 'Rec Voucher', 'value' => 'Rec_Voucher' ),
      array( 'label' => 'Pay Voucher', 'value' => 'Pay_Voucher' ),
      array( 'label' => 'Cheque Book', 'value' => 'Cheque_Book' ),
      array( 'label' => 'Import Expenses', 'value' => 'Import_Expenses' )
    )),
    array('label' => 'Data List', 'value' => 'DL', 'data' => getColumnPreset()),
    array('label' => 'Accounts Ledger', 'value' => 'LGA', 'data' => array(
      array( 'label' => 'Purchase Order', 'value' => 'po', 'title' => 'PO List', 'key' => 0.1),
      array( 'label' => 'Sale Order', 'value' => 'so', 'title' => 'SO List', 'key' => 0.2 ),
    )),
    array('label' => 'Stock Ledger', 'value' => 'LGS', 'data' => array(
      array( 'label' => 'Purchase Accounts / Contracts', 'value' => 'contracts', 'title' => 'Purchase Account List', 'key' => 0.1),
      array( 'label' => 'On Account', 'value' => 'onAccounts', 'title' => 'On Account List', 'key' => 0.2 ),
      array( 'label' => 'Item', 'value' => 'item', 'title' => 'Item List', 'key' => 0.3),
      array( 'label' => 'Variety', 'value' => 'variety', 'title' => 'Variety List', 'key' => 0.4),
      array( 'label' => 'Origin', 'value' => 'origin', 'title' => 'Origin List', 'key' => 0.5),
      array( 'label' => 'Godown', 'value' => 'godown', 'title' => 'Godown List', 'key' => 0.6),
      array( 'label' => 'Lot Number', 'value' => 'lot', 'title' => 'Lot List', 'key' => 0.7),
    )),
    array('label' => 'Trial Balance', 'value' => 'TB')
  );
  #Add more list into Ledger like buyer, broker etc.
  $catData = dbQuery("SELECT category AS label,id AS value,titleForDropdown AS title FROM $coa_account_category_table")['data'];
  $data['report_type'][2]['data'] = array_merge($data['report_type'][2]['data'],$catData);


  $res = array('status' => true, 'data' => $data);
  echo json_encode($res);

?>