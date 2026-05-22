<?php
  $res = array(
    'status' => true,
    'data' => getVarietyList($value,'id AS value, variety_title AS label')
  );
  echo json_encode($res);
?>