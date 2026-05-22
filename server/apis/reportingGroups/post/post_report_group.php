<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  if(empty($_POST['id'])){
    checkExistsDataInDB($report_ac_group_table,array(array('group_name',trim($_POST['group_name']))),'Report Group already exists');
  }//End if condition
  $res = dbQuery('post',$_POST,$report_ac_group_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Report Group has been updated successfully";
  }else{
    $res['successMsg'] = "Report Group has been added successfully";
  }//End if condition

  echo json_encode($res);

?>