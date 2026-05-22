<?php
$res = dbQuery("
  SELECT
  po_table.id,
  po_table.po_number,
  po_table.po_date,

  coa_table1.ac_name,
  IFNULL(coa_table2.ac_name,'') AS seller

  FROM $po_table AS po_table
  LEFT JOIN $coa_table AS coa_table1 ON po_table.ac_ref_id = coa_table1.id
  LEFT JOIN $coa_table AS coa_table2 ON po_table.seller_ref_id = coa_table2.id

  ORDER BY po_table.id ASC
");

if($res['status']){
  $res['data'] = array_reverse($res['data']);
}//End if condition
//IFNULL(com_table.company_name,'') AS company_name,
//LEFT JOIN $companies_table AS com_table ON po_table.buyer_ref_id = com_table.id

echo json_encode($res);
