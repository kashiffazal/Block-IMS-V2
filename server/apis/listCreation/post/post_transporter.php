<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_transporter_table, array(array('transporter_name', trim($_POST['transporter_name']))), 'Transporter already exists.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_transporter_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Transporter has been updated successfully";
  }else{
    $res['successMsg'] = "Transporter has been added successfully";
  }//End if condition
  echo json_encode($res);
?>