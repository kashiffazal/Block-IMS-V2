<?php  
  $res = array();
  $res['status'] = true;
  $res['data'] = getCOAAcReportGroup('id AS report_group_id,group_name AS report_group_name,group_desc AS report_group_desc');
  echo json_encode($res);
?>