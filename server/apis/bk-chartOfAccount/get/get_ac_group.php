<?php  

  $response = array();
  $response['status'] = true;
  $response['data'] = getCOAAcReportGroup();
  
  echo json_encode($response);
?>