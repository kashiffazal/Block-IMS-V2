<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
   //print_r($data);die();
   $supVar = json_decode($data['support'],true);
   unset($data['support']);
   $data['tr_code'] = checkFormRefNumberChange($data['tr_code'], $data['tr_code_prefix'],@$data['user_br_ref_id'], $data['tr_code_edit_year']);
   #Checking duplicate data in DB
   checkExistsDataInDB($py_table, array(array('tr_code', trim($data['tr_code']))), $data['tr_code'] . ' already exists.','Info',@$_POST['id']);
   
   $data['py_date'] = date('d-m-Y', strtotime($data['py_date']));

   #Check if given PO is available or not
   if(@$data['refBy_ref_id'] === '11'){
      $data['ref_number_po'] = $data['ref_number'];
   }//End if condition
   if(@$data['refBy_ref_id'] === '12'){
      $data['ref_number_im'] = $data['ref_number'];
   }//End if condition
   $refNumber = @$data['ref_number'];

   if(!@$data['remarks']){$data['remarks'] = '';}

   //Set Multi Remarks fields
   if (@$data['multi_remarks']) {
      $multi_remarks = multiFieldsJsonSeparate($data['multi_remarks']);
      $data['multi_remarks_json'] = $multi_remarks['json'];
      $data['multi_remarks_ref_id'] = $multi_remarks['ac_name'];
      $data['multi_remarks_amount'] = $multi_remarks['amount'];
   } //End if condition

   $gj_log_id = @$data['gj_log_id'];
   $pya_id = @$data['pya_id'];
   $pya_row_ids = @$data['pya_row_ids'];
   unset($data['multi_remarks']);
   unset($data['ref_number_year']);
   unset($data['tr_code_prefix']);
   unset($data['tr_code_edit_year']);
   unset($data['ref_number']);
   unset($data['gj_log_id']);
   unset($data['pya_id']);
   unset($data['pya_row_ids']);
   

   if(@$data['ref_number_po']){
      $poComBrIds = getPOSOCompaniesAndBranchesByPOSOIds($data['ref_number_po'],'po');
      $data['company_ref_id'] = $poComBrIds[0];
      $data['branch_ref_id'] = $poComBrIds[1];
      $data['is_default_company'] = '';
   }//End if condition
   if(!@$data['ref_number_po'] AND !@$data['ref_number_im']){
      $data['company_ref_id'] = $_SESSION['defaultCompany']['id'];
      $data['branch_ref_id'] = @$_SESSION['defaultCompany']['default_branch_ref_id'];
      $data['is_default_company'] = 'true';
   }//End if condition

   // print_r($data);die();
   
   $res = dbQuery('post',$data,$py_table);

   $res['amount_decimal'] = addDefaultDecimal($data['amount'],true);//It's for front-end log at runtime

   $pyid = @$res['id'];
   //Make Entry in Amount Table
   if($res['status']){
      include './paymentVoucher/post/includes/make_general_entries.php';
      if($refNumber){$res = amountTablePOPayment($refNumber,$data['py_date'],$data['paid_to_ref_id'],$data['amount'],$res['id'],$pya_id,$pya_row_ids,$gjEntriesData);}//End if condition
   }//End if condition

   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   if(@$data['id']){
      $res['successMsg'] = "PY has been updated successfully";
    }else{
      $res['successMsg'] = "PY has been added successfully";
      $res['tr_code'] = $data['tr_code'];
      $res['new_tr_code'] = getNewPYTrCode(@$data['user_br_ref_id']);
    }//End if condition

   echo json_encode($res);
?>