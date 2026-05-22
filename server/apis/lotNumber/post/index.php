<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   #Checking duplicate data in DB
   checkExistsDataInDB($lot_list_table,array(array('lot_number',trim($_POST['lot_number'])),array('godown_ref_id',$_POST['godown_ref_id'])),'Lot already exists in this godown.','Info',$_POST['id']);
   $res = dbQuery('post',$_POST,$lot_list_table);
   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   
   if(@$_POST['id']){
      $res['successMsg'] = "Lot number has been added successfully";   
   }else{
      $res['successMsg'] = "Lot number has been updated successfully";
   }//end if condition
      
   echo json_encode($res);
?>