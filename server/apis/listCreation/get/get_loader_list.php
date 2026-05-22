<?php
  
  $data = dbQuery("SELECT * FROM $list_loader_table",array('reverse' => true));
  echo json_encode($data);
?>