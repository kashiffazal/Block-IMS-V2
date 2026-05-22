<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_godown_table,array(array('godown_name',trim($_POST['godown_name']))),'Godown already exists.','Info',$_POST['id']);
  $res = dbQuery('post',$_POST,$list_godown_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Godown has been updated successfully";
  }else{
    $res['successMsg'] = "Godown has been added successfully";
  }//End if condition
  echo json_encode($res);
?>