<?php
   $res = array();
   $res['status'] = true;
   $res['data'] = getVarietyList($value);
   echo json_encode($res);
?>