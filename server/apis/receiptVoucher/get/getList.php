<?php
$query = "
   SELECT
   re_table.id,
   re_table.tr_code,
   re_table.re_date,
   coa_pt_table.ac_name AS received_in,
   coa_pf_table.ac_name AS received_from,
   re_table.amount,
   so_table.so_number
   
   FROM $re_table AS re_table
   LEFT JOIN $coa_table AS coa_pt_table ON re_table.received_in_ref_id = coa_pt_table.id
   LEFT JOIN $coa_table AS coa_pf_table ON re_table.received_from_ref_id = coa_pf_table.id
   LEFT JOIN $so_table AS so_table ON re_table.received_against_so_im_number = so_table.id AND re_table.received_against = '38' 
   WHERE 
   ".setTransactionYearForLog(false,'re_table.re_date')." AND 
   rep_code = ''
";
$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  $row['so_number'] = $row['so_number'] ? $row['so_number'] : '-';
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => array_reverse($arr));

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

// print_rp($res);
echo json_encode($res);