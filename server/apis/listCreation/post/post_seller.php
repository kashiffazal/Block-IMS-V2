<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  $data = array(
    'ac_type_ref_id' => 4,//Liability
    'group_ref_id' => 3,//Current Liability
    'ac_category_ref_id' => 1,//Seller category
    'insert_by_list' => 'true'
  );
  #Checking duplicate data in DB
  checkExistsDataInDB($coa_table,array(array('ac_name',trim($_POST['ac_name'])),array('ac_name',$_POST['ac_name'])),'Account already exists.','Info',$_POST['id']);
  $_POST = array_merge($_POST,$data);
  #Add as COA
  $res = dbQuery('post',$_POST,$coa_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['successMsg'] = "Seller has been updated successfully";
  }else{
    $res['successMsg'] = "Seller has been added successfully";
  }//End if condition
  echo json_encode($res);
?>