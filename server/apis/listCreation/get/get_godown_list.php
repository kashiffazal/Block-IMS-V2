<?php
  
  $data = dbQuery("SELECT * FROM $list_godown_table",array('reverse' => true));
  echo json_encode($data);
?>