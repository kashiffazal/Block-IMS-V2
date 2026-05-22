<?php
$query = "
   SELECT
   ch_table.tr_code,
   ch_table.tr_date,
   ch_table.amount,
   coa_pf_table.ac_name AS received_from
   FROM $ch_table AS ch_table
   LEFT JOIN $coa_table AS coa_pf_table ON ch_table.cheque_from_ref_id = coa_pf_table.id
   ORDER BY ch_table.id desc LIMIT 10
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
