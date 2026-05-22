<?php
  
  $data = dbQuery("SELECT * FROM $list_packing_table",array('reverse' => true));
  echo json_encode($data);
?>