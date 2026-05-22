<?php
  
  $data = dbQuery("SELECT * FROM $list_origin_table",array('reverse' => true));
  echo json_encode($data);
?>