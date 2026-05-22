<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_origin_table, array(array('origin', trim($_POST['origin']))), 'Origin already exists.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_origin_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Origin has been updated successfully";
  }else{
    $res['successMsg'] = "Origin has been added successfully";
  }//End if condition
  echo json_encode($res);
?>