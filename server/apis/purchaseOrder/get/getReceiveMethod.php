<?php
$res = array();
$res['status'] = true;
$res['data']['buyer'] = getBuyer();
//$res['data']['seller'] = getSeller();
//$res['data']['company'] = geCompanyList();

$data = dbQuery("
   SELECT 
   pot.id,pot.po_number,pot.po_date,pot.seller_ref_id,pot.buyer_as_company_ref_id,pot.branch_ref_id,pot.quantity,pot.delivery_details_json AS delivery_details,
   coa_table.ac_name AS seller_name,
   com_table.company_name AS buyer_name,
   bra_table.branch AS branch
   FROM $po_table AS pot
   LEFT JOIN $coa_table AS coa_table ON pot.seller_ref_id = coa_table.id
   LEFT JOIN $companies_table AS com_table ON pot.buyer_as_company_ref_id = com_table.id
   LEFT JOIN $branches_table AS bra_table ON pot.branch_ref_id = bra_table.id
   WHERE pot.id = '$value'
");

   // print_r($data);
$res['formValues'] = $data['data'][0];
unset($res['formValues']['key']);

echo json_encode($res);
