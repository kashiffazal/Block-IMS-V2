<?php
   $query = "
      SELECT
      py_table.id,
      py_table.tr_code,
      py_table.py_date,
      coa_pt_table.ac_name AS paid_to,
      po_table.po_number,
      coa_pf_table.ac_name AS paid_from,
      py_table.amount
      
      FROM $py_table AS py_table
      LEFT JOIN $po_table AS po_table ON py_table.ref_number_po = po_table.id
      LEFT JOIN $coa_table AS coa_pt_table ON py_table.paid_to_ref_id = coa_pt_table.id
      LEFT JOIN $coa_table AS coa_pf_table ON py_table.paid_from_ref_id = coa_pf_table.id

      WHERE ".setTransactionYearForLog(false,'py_table.py_date')."
   ";

$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  $row['ref_no'] = $row['po_number'] ? $row['po_number'] : '-';
  unset($row['po_number']);
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => array_reverse($arr));

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);