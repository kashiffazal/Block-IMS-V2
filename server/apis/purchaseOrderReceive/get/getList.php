<?php
$query = "
  SELECT
  por_table.id,
  por_table.po_ref_id,
  por_table.por_date,
  por_table.truck_number,
  por_table.lot_quantity,
  por_table.cross_sor_quantity,
  so_table.so_number,

  po_table.po_number,
  IFNULL(godown_table.godown_name,'') AS godown_name,
  loader_table.loader_name

  FROM $por_table AS por_table
  LEFT JOIN $po_table AS po_table ON por_table.po_ref_id = po_table.id
  LEFT JOIN $so_table AS so_table ON por_table.cross_so_ref_id = so_table.id
  LEFT JOIN $list_godown_table AS godown_table ON por_table.godown_ref_id = godown_table.id
  LEFT JOIN $list_loader_table AS loader_table ON por_table.loader_ref_id = loader_table.id

  WHERE ".setTransactionYearForLog(false,'por_table.por_date')."

  ORDER BY por_table.id desc
";
$pdo_res = executePDO($query);

$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  if(!$row['so_number']){$row['so_number'] = '-';}
  if(!$row['godown_name']){$row['godown_name'] = '-';}
  if($row['lot_quantity']){$row['lot_quantity'] = (string) array_sum(explode(',',$row['lot_quantity']));}else{$row['lot_quantity'] = $row['cross_sor_quantity'];}
  unset($row['cross_sor_quantity']);
  $arr[] = $row;
  $i++;
}//End while loop

$res = array('status' => true, 'data' => $arr);

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);
