<?php
  #Reporting functions
  include './reporting/reportingFunctions.php';
  $res = ledgerSOPOAmount($_GET['type'],$_GET['refId'],true);
  echo json_encode($res);
?>