<?php
  
  $data = dbQuery("SELECT * FROM $list_transporter_table",array('reverse' => true));
  echo json_encode($data);
?>