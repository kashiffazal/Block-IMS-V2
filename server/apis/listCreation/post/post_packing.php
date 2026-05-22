<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_packing_table, array(array('packing_title', trim($_POST['packing_title']))), 'Packing already exists.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_packing_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Packing has been updated successfully";
  }else{
    $res['successMsg'] = "Packing has been added successfully";
  }//End if condition
  echo json_encode($res);
?>