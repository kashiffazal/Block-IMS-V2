<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  include "../apis/mutual/mutual_function_list.php";
  $res = createOrUpdateInvoicePO($_POST['id']);
  echo json_encode($res);
?>