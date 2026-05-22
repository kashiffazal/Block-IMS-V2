<?php  

  $response = array();
  $response['status'] = true;
  $response['data'] = getCOAAcReportGroup('id,group_name',true);
  
  echo json_encode($response);
?>