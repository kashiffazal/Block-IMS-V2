<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_loader_table, array(array('loader_name', trim($_POST['loader_name']))), 'Loader already exists.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_loader_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Loader has been updated successfully";
  }else{
    $res['successMsg'] = "Loader has been added successfully";
  }//End if condition
  echo json_encode($res);
?>