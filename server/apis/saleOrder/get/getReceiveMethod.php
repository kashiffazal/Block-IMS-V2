<?php
$res = array();
$res['status'] = true;
$res['data']['buyer'] = getBuyer();
//$res['data']['seller'] = getSeller();
//$res['data']['company'] = geCompanyList();

$data = dbQuery("
   SELECT 
   sot.id,sot.so_number,sot.so_date,sot.seller_as_company_ref_id,sot.branch_ref_id,sot.buyer_ref_id,sot.quantity,sot.delivery_details_json AS delivery_details,
   coa_table.ac_name AS buyer_name,
   com_table.company_name AS seller_name,
   bra_table.branch AS branch
   FROM $so_table AS sot
   LEFT JOIN $coa_table AS coa_table ON sot.buyer_ref_id = coa_table.id
   LEFT JOIN $companies_table AS com_table ON sot.seller_as_company_ref_id = com_table.id
   LEFT JOIN $branches_table AS bra_table ON sot.branch_ref_id = bra_table.id
   WHERE sot.id = '$value'
");
//print_r($data);
$res['formValues'] = $data['data'][0];
unset($res['formValues']['key']);

echo json_encode($res);
