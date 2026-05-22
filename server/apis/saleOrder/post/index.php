<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   $data['so_number'] = checkFormRefNumberChange($data['so_number'], $data['so_number_prifix'],@$data['user_br_ref_id'], $data['so_number_edit_year']);
   #Checking duplicate data in DB
   checkExistsDataInDB($so_table, array(array('so_number', trim($data['so_number']))), $data['so_number'] . ' already exists.','Info',@$_POST['id']);
   // print_r($data);die();

   @$data['term_date'] = @$data['term_date'] ? date('d-m-Y', strtotime($data['term_date'])) : '';
   $data['so_date'] = date('d-m-Y', strtotime($data['so_date']));

   if (@$data['brokery_details']) {
      $brokery_details = multiFieldsJsonSeparate($data['brokery_details']);
      $data['brokery_details_json'] = @$brokery_details['json'];
      $data['broker_ref_id'] = @$brokery_details['broker_ref_id'];
      $data['broker_type_ref_id'] = @$brokery_details['brokery_type_ref_id'];
      $data['brokery_value'] = @$brokery_details['brokery'];
   } //End if condition
   unset($data['brokery_details']);

   if (@$data['on_acc_buyer_reduce']) {
      $on_acc_buyer_reduce = JSONSeparateWithIndex($data['on_acc_buyer_reduce'],array('ac_name','key','errorNotAvailable'));
      //print_r($on_acc_buyer_reduce);die();
      $data['on_acc_buyer_reduce_json'] = $on_acc_buyer_reduce['json'];
      $data['on_acc_buyer_reduce_id'] = implode(',',$on_acc_buyer_reduce['id']);
      $data['on_acc_buyer_reduce_type'] = implode(',',$on_acc_buyer_reduce['reduceType']);
      $data['on_acc_buyer_reduce_percentage'] = implode(',',$on_acc_buyer_reduce['reduceByPercentage']);
      $data['on_acc_buyer_reduce_qty'] = implode(',',$on_acc_buyer_reduce['reduceQty']);
   } //End if condition
   unset($data['on_acc_buyer_reduce']);

   if (@$data['delivery_details']) {
      $delivery_details = multiFieldsJsonSeparate($data['delivery_details'], 'delivery_date');
      $data['delivery_details_json'] = $delivery_details['json'];
      $data['delivery_date'] = $delivery_details['delivery_date'];
      $data['delivery_from'] = $delivery_details['delivery_from'];
      $data['delivery_quantity'] = $delivery_details['delivery_quantity'];
      //Setting Nested
      $data['delivery_date_nested'] = @$delivery_details['nested']['delivery_date_nes'];
      $data['delivery_from_nested'] = @$delivery_details['nested']['delivery_from_nes'];
      $data['delivery_quantity_nested'] = @$delivery_details['nested']['delivery_quantity_nes'];
   } //End if condition
   unset($data['delivery_details']);
   unset($data['so_number_prifix']);
   unset($data['so_number_edit_year']);

   $data['bags'] = @$data['bags'] ? $data['bags'] : '0';
   //Add status with insert not wih update
   if(empty($data['id'])){$data['status'] = 'pending';}//End if condition
   $company_ref_id = explode('=>',$data['seller_as_company_ref_id']);
   $data['seller_as_company_ref_id'] = $company_ref_id[0];
   $data['branch_ref_id'] = @$company_ref_id[1];
   // print_r($data);die();
   $res = dbQuery('post', $data, $so_table);
   
   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   if(@$data['id']){
      $res['successMsg'] = "SO has been updated successfully";
    }else{
      $res['successMsg'] = "SO has been added successfully";
      $res['new_so_number'] = getNewSONumber(@$data['user_br_ref_id']);
    }//End if condition

   echo json_encode($res);