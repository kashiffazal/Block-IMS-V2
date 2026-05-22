<?php
 
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   #Checking duplicate data in DB
   checkExistsDataInDB($coa_table,array(array('ac_name',trim($_POST['ac_name'])),array('ac_name',$_POST['ac_name'])));
   $_POST['ac_type_ref_id'] = '1';
   $_POST['ac_category_ref_id'] = '4';
   $_POST['group_ref_id'] = '13';
   //print_r($_POST);die();
   if(checkMultiFieldValue(@$_POST['item_details'])){
      $_POST['is_item_fields'] = 'true';
   }else{
      $_POST['is_item_fields'] = '';
      $_POST['item_details'] = '';    
   }//End if condition
   $res = dbQuery('post',$_POST,$coa_table);
   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   $res['successMsg'] = "Contract has been updated successfully";
   echo json_encode($res);
?>