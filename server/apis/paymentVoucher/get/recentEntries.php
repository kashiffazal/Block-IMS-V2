<?php
   $query = "
      SELECT
      py_table.tr_code,
      py_table.py_date,
      po_table.po_number,
      py_table.amount
      FROM $py_table AS py_table
      LEFT JOIN $po_table AS po_table ON py_table.ref_number_po = po_table.id
      ORDER BY py_table.id desc LIMIT 10
   ";

$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['ref_no'] = $row['po_number'] ? $row['po_number'] : '-';
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  unset($row['po_number']);
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => $arr);
echo json_encode($res);