<?php

  $type = $value;
  include './stockAdjustment/invtAdjustmentFunction.php';

  $res = array('status' => true, 'data' => array());
  if($type === 'lot'){
    $res['data']['lotList'] = invAdjGetLotList()['data'];
  }//End if condition
  if($type === 'godown'){
    $res['data']['godownList'] = invAdjGetGodownList()['data'];
  }//End if condition
  if($type === 'purchase'){
    $res['data']['purchaseList'] = invAdjGetPurchaseList()['data'];
  }//End if condition
  if($type === 'po'){
    $res['data']['poList'] = invAdjGetPOList()['data'];
  }//End if condition
  if($type === 'item'){
    $res['data']['itemList'] = invAdjGetItemList()['data'];
  }//End if condition

  echo json_encode($res);

?>