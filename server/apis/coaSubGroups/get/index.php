<?php  
  $res = array();
  $res['status'] = true;
  $res['data'] = getCOASubGroup('id AS sub_group_id,sub_group_name,group_desc AS sub_group_desc');
  echo json_encode($res);
?>