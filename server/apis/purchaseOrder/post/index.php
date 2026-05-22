<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   $data = $_POST;
  //  print_rp($_POST);die();
   $data['po_number'] = checkFormRefNumberChange($data['po_number'], $data['po_number_prifix'],@$data['user_br_ref_id'], $data['po_number_edit_year']);
   #Checking duplicate data in DB
   checkExistsDataInDB($po_table, array(array('po_number', trim($data['po_number']))), $data['po_number'] . ' already exists.','Info',@$_POST['id']);
  //  print_r($data);die();

   @$data['term_date'] = @$data['term_date'] ? date('d-m-Y', strtotime($data['term_date'])) : '';
   $data['po_date'] = date('d-m-Y', strtotime($data['po_date']));

   include './purchaseOrder/post/includes/1_brokery_details.php';
   include './purchaseOrder/post/includes/2_on_account_details.php';
   include './purchaseOrder/post/includes/3_delivery_details.php';
   
   unset($data['po_number_prifix']);
   unset($data['po_number_edit_year']);

   //Add status with insert not wih update
   if(empty($data['id'])){$data['status'] = 'pending';}//End if condition
   $company_ref_id = explode('=>',$data['buyer_as_company_ref_id']);
   $data['buyer_as_company_ref_id'] = $company_ref_id[0];
   $data['branch_ref_id'] = @$company_ref_id[1];
   $res = dbQuery('post', $data, $po_table);

   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   if(@$data['id']){
      $res['successMsg'] = "PO has been updated successfully";
    }else{
      $res['successMsg'] = "PO has been added successfully";
      $res['new_po_number'] = getNewPONumber(@$data['user_br_ref_id']);
    }//End if condition

   echo json_encode($res);