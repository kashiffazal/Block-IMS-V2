<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  include "../apis/mutual/mutual_function_list.php";
  $res = createOrUpdateInvoiceSO($_POST['id'],true);//# Last param is 'true' means it's provisional
  echo json_encode($res);
?>