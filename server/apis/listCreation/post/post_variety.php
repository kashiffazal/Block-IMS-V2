<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_variety_table, array(array('variety_title', trim($_POST['variety_title'])),array('item_ref_id', $_POST['item_ref_id'])), 'Variety already exists in this item.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_variety_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Variety has been updated successfully";
  }else{
    $res['successMsg'] = "Variety has been added successfully";
  }//End if condition
  echo json_encode($res);
?>