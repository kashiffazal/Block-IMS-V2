<?php
  
  if(@$_GET['list_dropdown']){
    $data = item_list_field();
  }else{
    $data = dbQuery("SELECT * FROM $list_item_table",array('reverse' => true));
  }//End function
  echo json_encode($data);
?>