<?php
  
  $data = dbQuery("
    SELECT lt.id,lt.lot_number,lt.lot_abbr,lt.lot_desc,
    gt.id AS godown_ref_id, gt.godown_name
    FROM $lot_list_table AS lt   
    INNER JOIN $list_godown_table gt  
    ON lt.godown_ref_id = gt.id
  ",array('reverse' => true));

  echo json_encode($data);
?>