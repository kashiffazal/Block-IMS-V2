<?php
  
  $data = dbQuery("
    SELECT $list_model_table.*, $list_item_table.id AS item_id, $list_item_table.item_abbr AS item
    FROM $list_model_table   
    INNER JOIN $list_item_table  
    ON $list_model_table.item_ref_id = $list_item_table.id
  ",array('reverse' => true));



  echo json_encode($data);
?>