<?php
$res = dbQuery("
  SELECT
  so_table.id,
  so_table.so_number,
  so_table.so_date,
  so_table.quantity,
  so_table.status,
  so_table.oldStatus,

  coa_table1.ac_name,
  IFNULL(com_table2.company_name,'') AS seller,
  IFNULL(bra_table.branch,'') AS branch

  FROM $so_table AS so_table
  LEFT JOIN $coa_table AS coa_table1 ON so_table.ac_ref_id = coa_table1.id
  LEFT JOIN $companies_table AS com_table2 ON so_table.seller_as_company_ref_id = com_table2.id
  LEFT JOIN $branches_table AS bra_table ON so_table.branch_ref_id = bra_table.id

  WHERE ".setTransactionYearForLog(false,'so_table.so_date',array('so_table.status','partial,pending'))."

  ORDER BY so_table.id desc
");

//IFNULL(com_table.company_name,'') AS company_name,
//LEFT JOIN $companies_table AS com_table ON so_table.buyer_ref_id = com_table.id

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);
