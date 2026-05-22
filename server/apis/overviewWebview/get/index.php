<?php
  $res = dbQuery("
    SELECT 
    (SELECT COUNT(id) FROM $so_table WHERE status = 'pending') AS soPendingCount,
    (SELECT COUNT(id) FROM $so_table WHERE status = 'partial') AS soPartialCount,
    (SELECT COUNT(id) FROM $po_table WHERE status = 'partial') AS poPartialCount,
    COUNT(id) AS poPendingCount FROM $po_table WHERE status = 'pending'
  ");
  if($res['status']){
    $res['data'] = $res['data'][0];
    unset($res['data']['key']);
    $res['data']['totalPending'] = $res['data']['poPendingCount'] + $res['data']['soPendingCount'];
    foreach($res['data'] as $k => $v){
      $res['data'][$k] = str_pad($res['data'][$k], 2, '0', STR_PAD_LEFT);
    }//End foreach
  }//End if condition
  echo json_encode($res);
?>