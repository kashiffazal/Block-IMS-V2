<?php
  $res = array(
    'status' => true,
    'data' => getLotListByGodown($value,'id AS value, lot_number AS label')
  );
  echo json_encode($res);
?>