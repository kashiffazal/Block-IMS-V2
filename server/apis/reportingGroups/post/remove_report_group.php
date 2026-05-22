<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   #Checking available data in DB
   // checkExistsDataInDB($coa_table,array(array('sub_group_ref_id',trim($_POST['id']))),'This sub group is used in {count} COA account(s)','Sub Group could not be deleted');
   $res = dbQuery("DELETE FROM $report_ac_group_table WHERE id = '".$_POST['id']."'");
   $res['successNotify'] = true;
   $res['successNotifyType'] = 'notify';
   $res['successMsg'] = "Report Group has been deleted successfully";
   echo json_encode($res);
?>