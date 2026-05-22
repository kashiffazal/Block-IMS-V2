<?php
   $res = array();
   $res['status'] = true;
   $res['data'] = array('variety' => getVarietyList($value), 'model' => getModelList($value));
   echo json_encode($res);
?>