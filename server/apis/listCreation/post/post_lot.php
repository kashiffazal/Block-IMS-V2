<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  //print_r($_POST);die();
  checkExistsDataInDB($lot_list_table,array(array('lot_number',trim($_POST['lot_number'])),array('godown_ref_id',$_POST['godown_ref_id'])),'Lot already exists in same godown.','Info',$_POST['id']);
  $res = dbQuery('post',$_POST,$lot_list_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Lot has been updated successfully";
  }else{
    $res['successMsg'] = "Lot has been added successfully";
  }//End if condition

  echo json_encode($res);

?>