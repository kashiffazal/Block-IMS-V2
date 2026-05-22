<?php
$query = "
   SELECT
   re_table.tr_code,
   re_table.rep_code,
   re_table.re_date,
   re_table.amount,
   coa_pf_table.ac_name AS received_from
   FROM $re_table AS re_table
   LEFT JOIN $coa_table AS coa_pf_table ON re_table.received_from_ref_id = coa_pf_table.id
   ORDER BY re_table.id desc LIMIT 10
";
$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  $arr[] = $row;
  $i++;
}//End while loop
$res = array('status' => true, 'data' => $arr);
echo json_encode($res);