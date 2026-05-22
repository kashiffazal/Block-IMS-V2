<?php
  $query = "
    SELECT 
    lqt.id,lqt.quantity_in,lqt.quantity_out,
    gd.godown_name,
    CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS lot_number,
    it.item_name,
    vr.variety_title AS variety_name,
    ori.origin AS origin_name
    FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
    INNER JOIN $list_variety_table AS vr ON lqt.variety_ref_id = vr.id
    INNER JOIN $list_origin_table AS ori ON lqt.origin_ref_id = ori.id
    WHERE lqt.status = 'adjustment'
  ";
  $pdo_res = executePDO($query);
  // print_rp($pdo_res);

  $arr = array();
  $i = 1;
  while($row = $pdo_res['data']->fetch()){
    $row['key'] = $i;
    $row['quantity_in'] = $row['quantity_in'] ? $row['quantity_in'] : '-';
    $row['quantity_out'] = $row['quantity_out'] ? $row['quantity_out'] : '-';
    $arr[] = $row;
    $i++;
  }//End while loop

  $res = array('status' => true, 'data' => array_reverse($arr));
  echo json_encode($res);

?>