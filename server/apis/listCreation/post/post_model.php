<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_model_table, array(array('model_title', trim($_POST['model_title'])),array('item_ref_id', $_POST['item_ref_id'])), 'Model already exists in this item.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_model_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Model has been updated successfully";
  }else{
    $res['successMsg'] = "Model has been added successfully";
  }//End if condition
  echo json_encode($res);
?>