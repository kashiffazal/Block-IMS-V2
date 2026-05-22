<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   $data['so_number'] = checkFormRefNumberChange($data['so_number'], $data['so_number_prifix'],@$data['user_br_ref_id'], $data['so_number_edit_year']);
   #Checking duplicate data in DB
   checkExistsDataInDB($so_table, array(array('so_number', trim($data['so_number']))), $data['so_number'] . ' already exists.','Info',@$_POST['id']);
   //print_r($data);die();

   @$data['term_date'] = @$data['term_date'] ? date('d-m-Y', strtotime($data['term_date'])) : '';
   $data['so_date'] = date('d-m-Y', strtotime($data['so_date']));

   unset($data['so_number_prifix']);
   unset($data['so_number_edit_year']);

   //Add status with insert not wih update
   if(empty($data['id'])){$data['status'] = 'delivered';}//End if condition
   //print_r($data);die();
   $res = dbQuery('post', $data, $so_table);
   
   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   if(@$data['id']){
      $res['successMsg'] = "SO has been updated successfully";
    }else{
      $res['successMsg'] = "SO has been added successfully";
      $res['new_so_number'] = getNewSONumber();
    }//End if condition

   echo json_encode($res);