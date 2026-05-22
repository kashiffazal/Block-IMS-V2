<?php
#Set $trData variable for GJ Narration
$supVar['sor_remarks'] = $data['remarks'];
$trData = array_merge($data,$supVar);
$nrData = $_SESSION['dst']['form']['so']['gjNarration'];
// print_r($trData);die();
// print_r($nrData);
if(@$trData['brokery']){
   $trData = brokeryVariablesSetForGJNarration($trData);
   // unset($trData['brokery']);
}//End if condition
// print_r($trData);die();
//----------------------------------------------------//
$gjDebit = array(array($supVar['buyer_ref_id'],$supVar['amount'],makeGJNarration($trData,$nrData['buyer'])));
$gjCredit = array(array($supVar['ac_ref_id'],$supVar['amount'],makeGJNarration($trData,$nrData['purchase'])));
$gjArr = array(
   'id' => $supVar['gj_log_ref_id'],
   'gj_date' => date('Y-m-d', strtotime($data['sor_date'])),
   'gj_ref_no' => $supVar['so_number'],
   'so_ref_id' => $data['so_ref_id'],
   'sor_ref_id' => @$sor_ref_id,
   'company_ref_id' => $supVar['seller_as_company_ref_id'],
   'branch_ref_id' => $supVar['branch_ref_id'],
   'debit' => $gjDebit,
   'credit' => $gjCredit,
   'type' => 'SO'
);
// print_r($gjArr);die();
// print_r($trData);die();
if($trData['brokery']){
   #if Partial brokery is ON OR paid qty is grater then or equal to payable qty then calculate Brokery and Sukri
   if(($trData['allowPartialBrokery'] OR ($trData['paid_qty'] >= $trData['quantity']))){
      $brokery = calculateBrokeryAndSukriPOSO($trData['brokery_details_json'],$trData['amount'],$trData['no_of_bags'],$trData['paid_qty'],$trData['allowSukri'],$trData['sukriType'],$trData['sukriRatio'],$trData['sukriFixed'],$trData['quantity']);
      $gjArr = setBrokeryAndSukriGeneralEntryPOSO($brokery,$gjArr,$trData,$nrData,'so');
   }//End if condition

   #If Partial Brokery is OFF then check Total Paid Qty and Payable Qty to calculate Brokery at Last
   $totalPaidQty = $trData['paid_qty'] + totalSOQtyDelivered($data['so_ref_id'],@$data['id']);
   if(!$trData['allowPartialBrokery'] AND $totalPaidQty >= $trData['quantity']){ 
      #This function can return false when it's in Edit mode without brokery Entry (not a last entry)
      $trData = calculateTotalBrokeryAtTheEndPOSO($data['so_ref_id'],$trData,$nrData,true,'so');
      #When it's not a last entry then do not calculate brokery in GJ transaction
      if($trData['totalBrokeryStatus']){
         $gjArr['debit'] = $gjDebit;
         $gjArr['credit'] = $gjCredit;
         $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,'so');
      }//End if condition
      // print_r($gjArr);die();
   }//End if condition

   // #Update NOT LAST ENTRY 
   $gjArr = updateBrokeryNotPartialPOSO(@$data['id'],$data['so_ref_id'],$gjArr,$gjDebit,$gjCredit,$trData,$nrData,$totalPaidQty,'so');

}//End if condition
// if($trData['allowPartialBrokery'] AND $supVar['brokery']){
//    $brokery = calculateBrokeryAndSukriPOSO($trData['brokery_details_json'],$trData['amount'],$trData['no_of_bags'],$trData['paid_qty'],$trData['allowSukri'],$trData['sukriType'],$trData['sukriRatio'],$trData['sukriFixed'],$trData['quantity']);
//    //Add broker(s) In Credit
//    $gjArr['credit'][0][1] = ($gjArr['credit'][0][1] - @$brokery['total']);
//    #Set sukri variables if it's allowed
//    if($trData['allowSukri']){
//       if($brokery['sukriType'] === '1'){$sukriRate = $brokery['sukriRatio'];}#Sukri in Percentage Ratio
//       if($brokery['sukriType'] === '2'){$sukriFixed = $brokery['sukriFixed'];}#Sukri in Percentage Ratio
//    }//End if condition
//    //Add broker(s) In Credit
//    foreach($brokery['broker_ref_id'] as $key => $vl){
//       $brokeryAmount = $brokery['broker_cal'][$key];
//       if(@$sukriRate){$brokeryAmount = $brokeryAmount - (($brokery['broker_cal'][$key] * $sukriRate)/100);}//Brokery with less sukri
//       if(@$sukriFixed){$brokeryAmount = $brokeryAmount - $brokery['sukri_cal'][$key] ;}//Brokery with less sukri
//       array_unshift($gjArr['credit'],array($vl,$brokeryAmount,makeGJNarration($trData,$nrData['broker'],$key)));
//    }//End foreach
//    //Add Sukri if available
//    if($trData['allowSukri']){
//       array_unshift($gjArr['credit'],array($sukri_ref_id,$brokery['sukri'],makeGJNarration($trData,$nrData['sukri'])));
//    }//End if condition

//    #Set Entry with Local Brokery ======================================================//
//    $localBrokeryAmount = 0;
//    foreach($gjArr['credit'] as $vl){
//       //Default Local Brokery ID
//       if($vl[0] === $local_brokery){$localBrokeryAmount = (($localBrokeryAmount + (int) @$brokery['sukri']) + $vl[1]);}//End if condition
//    }//End foreach
//    #Local Brokery Less from Purchase
//    foreach($gjArr['credit'] as $k => $vl){
//       if($vl[0] === $supVar['ac_ref_id']){$gjArr['credit'][$k][1] = ($gjArr['credit'][$k][1] - $localBrokeryAmount);}//End if condition
//    }//End foreach
//    $gjArr['debit'][0][1] = ($gjArr['debit'][0][1] - $localBrokeryAmount);
//    //=====================================================================================//
// }//End if condition

/*
Debit Credit Format : array(account title,amount,desc)
array(
   'id' => 
   'po_ref_id' => 8
   'por_ref_id' => 
   'debit' => array(array(3,284650,'This is demo desc debit'))
   'credit' => array(
         array(10,500,'This is sukri desc'),
         array(11,900,'This is brokery desc'),
         array(10,500,'This is brokery desc'),
         array(11,750,'This is brokery desc'),
         array(10,2000,'This is brokery desc'),
         array(7,280000,'This is demo desc credit')
      )
   );
*/
// print_r($gjArr);die();
$res = makeGJEntries($gjArr);
$gjId = $res['id'];
$gjDescId = $res['ids']['debit_ids'][0];
$gjAllDebit = implode(',',$res['ids']['debit_ids']);
$gjAllCredit = implode(',',$res['ids']['credit_ids']);
// // print_r($entryRes);
// $gjId = $entryRes['id'];
// $gjDescId = $entryRes['ids']['debit_ids'][0];
// $gjAllDebit = implode(',',$entryRes['ids']['debit_ids']);
// $gjAllCredit = implode(',',$entryRes['ids']['credit_ids']);
// if($entryRes['status']){
//     dbQuery("
//         UPDATE $sor_table 
//         SET gj_log_ref_id = '$gjId', 
//         gj_entry_all_debit_ref_ids = '$gjAllDebit',
//         gj_entry_all_credit_ref_ids = '$gjAllCredit',
//         gj_entry_desc_ref_id = '$gjDescId'
//         WHERE id = '$sor_ref_id'"
//     );
// }//End if condition