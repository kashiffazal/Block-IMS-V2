<?php
  
  $data = dbQuery("SELECT * FROM $list_brand_table",array('reverse' => true));
  echo json_encode($data);
?>