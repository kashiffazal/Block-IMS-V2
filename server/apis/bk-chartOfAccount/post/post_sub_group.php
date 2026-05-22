<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  if(empty($_POST['id'])){
    checkExistsDataInDB($coa_sub_group_table,array(array('sub_group_name',trim($_POST['sub_group_name']))),'Sub Group already exists');
  }//End if condition
  $res = dbQuery('post',$_POST,$coa_sub_group_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Sub Group has been updated successfully";
  }else{
    $res['successMsg'] = "Sub Group has been added successfully";
  }//End if condition

  echo json_encode($res);

?>