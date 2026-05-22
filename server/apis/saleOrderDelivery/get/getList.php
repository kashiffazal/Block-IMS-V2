<?php
$query = "
  SELECT
  sor_table.id,
  sor_table.so_ref_id,
  sor_table.sor_date,
  sor_table.truck_number,
  sor_table.lot_quantity,
  sor_table.cross_por_quantity,
  IFNULL(po_table.po_number,'') AS po_number,
  
  so_table.so_number,
  IFNULL(godown_table.godown_name,'') AS godown_name,
  loader_table.loader_name

  FROM $sor_table AS sor_table
  LEFT JOIN $so_table AS so_table ON sor_table.so_ref_id = so_table.id
  LEFT JOIN $po_table AS po_table ON sor_table.cross_po_ref_id = po_table.id
  LEFT JOIN $list_godown_table AS godown_table ON sor_table.godown_ref_id = godown_table.id
  LEFT JOIN $list_loader_table AS loader_table ON sor_table.loader_ref_id = loader_table.id

  WHERE ".setTransactionYearForLog(false,'sor_table.sor_date')."

  ORDER BY sor_table.id desc
";

$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  if(!$row['po_number']){$row['po_number'] = '-';}
  if(!$row['godown_name']){$row['godown_name'] = '-';}
  if($row['lot_quantity']){$row['lot_quantity'] = (string) array_sum(explode(',',$row['lot_quantity']));}else{$row['lot_quantity'] = $row['cross_por_quantity'];}
  unset($row['cross_por_quantity']);
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => $arr);

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);