<?php

  $data = dbQuery("SELECT paid_to_multi_json FROM $ex_table WHERE id = '$value'")['data'][0]['paid_to_multi_json'];
  $data = json_decode($data,true);
  #Remove empty amount and paid to ids
  foreach($data['amount'] as $k => $v){
    if(!$v){
      unset($data['paid_to'][$k]);
      unset($data['amount'][$k]);
    }//End if condition
  }//End foreach
  #Re-index array starting from 1
  $data['paid_to'] = array_combine(range(1, count($data['paid_to'])), array_values($data['paid_to']));
  $data['amount'] = array_combine(range(1, count($data['amount'])), array_values($data['amount']));

  $updateData = array();
  $updateData['paid_to_multi_json'] = json_encode($data,true);
  $updateData['paid_to_multi_ref_id'] = implode(',',$data['paid_to']);
  $updateData['paid_to_multi_amount'] = implode(',',$data['amount']);
  $updateData['id'] = $value;
  $updateData['group_status'] = 'complete';

  $res = dbQuery('post',$updateData,$ex_table);
  echo json_encode($res);
?>