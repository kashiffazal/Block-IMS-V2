<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  checkExistsDataInDB($list_brand_table, array(array('brand', trim($_POST['brand']))), 'Brand already exists.', 'Info', $_POST['id']);
  $res = dbQuery('post',$_POST,$list_brand_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Brand has been updated successfully";
  }else{
    $res['successMsg'] = "Brand has been added successfully";
  }//End if condition
  echo json_encode($res);
?>