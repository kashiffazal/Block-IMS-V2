<?php
   $query = "
      SELECT
      ex_table.tr_code,
      ex_table.ex_date,
      po_table.po_number,
      im_table.im_number,
      CONCAT('LOT-',lot_table.lot_number,'-',gd_table.godown_abbr) AS lot_number,
      ex_table.amount
      FROM $ex_table AS ex_table
      LEFT JOIN $po_table AS po_table ON ex_table.ref_number_po = po_table.id
      LEFT JOIN $im_table AS im_table ON ex_table.ref_number_im = im_table.id
      LEFT JOIN $lot_list_table AS lot_table ON ex_table.ref_number_lot = lot_table.id
      LEFT JOIN $list_godown_table AS gd_table ON lot_table.godown_ref_id = gd_table.id
      ORDER BY ex_table.id desc LIMIT 10
   ";

$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['ref_no'] = '-';
  if($row['po_number']){$row['ref_no'] = $row['po_number'];}
  if($row['im_number']){$row['ref_no'] = $row['im_number'];}
  if($row['lot_number']){$row['ref_no'] = $row['lot_number'];}
  unset($row['po_number'],$row['im_number'],$row['lot_number']);
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  unset($row['po_number']);
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => $arr);
echo json_encode($res);