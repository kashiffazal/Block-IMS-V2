<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   // print_r($data);die();
   $data['tr_code'] = checkFormRefNumberChange($data['tr_code'], $data['tr_code_prefix'],@$data['user_br_ref_id'], $data['tr_code_edit_year']);
   #Checking duplicate data in DB
   checkExistsDataInDB($gj_table, array(array('tr_code', trim($data['tr_code']))), $data['tr_code'] . ' already exists.','Info',@$_POST['id']);
   
   $data['gj_date'] = date('d-m-Y', strtotime($data['gj_date']));
   
   //# Set GJ Rows
   if ($data['gj_entry_data']) {
      $gj_entries = multiFieldsJsonSeparate($data['gj_entry_data']);
      $data['multi_gj_row_json'] = $gj_entries['json'];
      $data['multi_account_title'] = $gj_entries['account_title'];
      $data['multi_debit'] = $gj_entries['debit'];
      $data['multi_credit'] = $gj_entries['credit'];
   } //End if condition

   //# Set Company data
   if(@$data['company_ref_id']){
      $comBrIds = explode('=>',$data['company_ref_id']);
      $data['company_ref_id'] = $comBrIds[0];
      $data['branch_ref_id'] = $comBrIds[1];
      $data['is_default_company'] = '';
   }else{
      $data['company_ref_id'] = $_SESSION['defaultCompany']['id'];
      $data['branch_ref_id'] = @$_SESSION['defaultCompany']['default_branch_ref_id'];
      $data['is_default_company'] = 'true';
   }//End if condition

   $gj_log_id = @$data['gj_log_id'];
   unset($data['gj_log_id'],$data['voucher_no'],$data['tr_code_prefix'],$data['tr_code_edit_year'],$data['gj_entry_data']);

   // print_r($data);die();

   $res = dbQuery('post',$data,$gj_table);

   //@Make Entry in Amount Table
   if($res['status']){
      $gjid = @$res['id'];
      include './generalJournal/post/includes/make_general_entries.php';
   }//End if condition

   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   if(@$data['id']){
      $res['successMsg'] = "GJ has been updated successfully";
    }else{
      $res['successMsg'] = "GJ has been added successfully";
      $res['tr_code'] = $data['tr_code'];
      $res['new_voucher_no'] = getNewVoucherNumber();
      $res['new_tr_code'] = getNewGJNumber(@$data['user_br_ref_id']);
    }//End if condition

   echo json_encode($res);
?>