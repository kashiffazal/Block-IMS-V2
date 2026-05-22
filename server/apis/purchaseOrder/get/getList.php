<?php

$res = dbQuery("
  SELECT
  po_table.id,
  po_table.po_number,
  po_table.po_date,
  po_table.seller_ref_id,
  po_table.quantity,
  po_table.status,
  po_table.oldStatus,

  coa_table1.ac_name,
  IFNULL(coa_table2.ac_name,'') AS seller

  FROM $po_table AS po_table
  LEFT JOIN $coa_table AS coa_table1 ON po_table.ac_ref_id = coa_table1.id
  LEFT JOIN $coa_table AS coa_table2 ON po_table.seller_ref_id = coa_table2.id

  WHERE ".setTransactionYearForLog(false,'po_table.po_date',array('po_table.status','partial,pending'))."

  ORDER BY po_table.id desc
");


//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);
