<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  //print_r($_POST);die();
  #Checking duplicate data in DB
  checkExistsDataInDB($ex_cat_table,array(array('name',trim($_POST['name']))),'Expense Category already exists.','Info',$_POST['id']);
  $name = $_POST['name']; 

  if($_POST['id']){
    $id = $_POST['id'];
    $query = "UPDATE $ex_cat_table SET name = '$name' WHERE id = '$id'";
  }else{
    $query = "INSERT INTO $ex_cat_table (name) VALUES('$name')";
  }//End if condition

  #Add Expense Dropdown List
  $res = dbQuery($query);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  if(@$_POST['id']){
    $res['id'] = @$_POST['id'];
    $res['successMsg'] = "Expense Category has been updated successfully";
  }else{
    $res['successMsg'] = "Expense Category has been added successfully";
  }//End if condition

  echo json_encode($res);

?>