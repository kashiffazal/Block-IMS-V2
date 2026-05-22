<?php
   //@LGS
   // $_POST = array(
   //    'report_type' => 'LGS',
   //    'from_date' => '',
   //    'to_date' => '',
   //    'entries_from' => 'contracts',
   //    'account' => 'all=>45',
   //    'item_ref_id' => '',
   //    'variety_ref_id' => '',
   //    'origin_ref_id' => '',
   //    'godown_ref_id' => '',
   //    'lot_ref_id' => '',
   //  );

   //@LGA
   // $_POST = array(
   //    'report_type' => 'LGA',
   //    'from_date' => '',
   //    'to_date' => '',
   //    'entries_from' => '3',
   //    'account' => '77'
   //  );

   // print_rp($_POST);

   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   if(@$_POST['from_date']){$_POST['from_date'] = date('d-m-Y', strtotime($_POST['from_date']));}
   if($_POST['to_date']){$_POST['to_date'] = date('d-m-Y', strtotime($_POST['to_date']));}
   
   #Some Mutual Variables
   $folderPath = '../report_files/' . $session_user_id;
   #Reporting functions
   include './reporting/reportingFunctions.php';

   // print_r($_POST);die();

   if($_POST['report_type'] === 'GJ'){ //? General Journal
      include './reporting/post/includes/getGJEntries.php';
   }//End if condition

   if($_POST['report_type'] === 'DL'){ //? Data List
      include './reporting/post/includes/getDataList.php';
   }//End if condition

   if($_POST['report_type'] === 'LGA'){ //? Account Ledger
      include './reporting/post/includes/getAccountLedger.php';
   }//End if condition

   if($_POST['report_type'] === 'LGS'){ //? Stock Ledger
      include './reporting/post/includes/getStockLedger.php';
   }//End if condition

   if($_POST['report_type'] === 'TB'){ //? Trial Balance
      include './reporting/post/includes/trialBalance.php';
   }//End if condition



?>