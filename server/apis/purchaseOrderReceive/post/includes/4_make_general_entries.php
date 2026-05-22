<?php
#Set $trData variable for GJ Narration
$supVar['por_remarks'] = $data['remarks'];
$trData = array_merge($data,$supVar);
$nrData = $_SESSION['dst']['form']['po']['gjNarration'];
// print_r($trData);die();
// print_r($nrData);
if(@$trData['brokery']){
   $trData = brokeryVariablesSetForGJNarration($trData);
   // unset($trData['brokery']);
}//End if condition
// print_r($trData);die();
//----------------------------------------------------//
$gjDebit = array(array($trData['ac_ref_id'],$trData['amount'],makeGJNarration($trData,$nrData['purchase'])));
$gjCredit = array(array($trData['seller_ref_id'],$trData['amount'],makeGJNarration($trData,$nrData['seller'])));
$gjArr = array(
   'id' => $trData['gj_log_ref_id'],
   'gj_date' => date('Y-m-d', strtotime($data['por_date'])),
   'gj_ref_no' => $trData['po_number'],
   'po_ref_id' => $data['po_ref_id'],
   'por_ref_id' => @$por_ref_id,
   'company_ref_id' => $trData['buyer_as_company_ref_id'],
   'branch_ref_id' => @$trData['branch_ref_id'],
   'debit' => $gjDebit,
   'credit' => $gjCredit,
   'type' => 'PO'
);
// print_r($gjArr);die();
// print_r($trData);die();
if($trData['brokery']){
   #if Partial brokery is ON OR Received qty is grater then or equal to Receivable qty then calculate Brokery and Sukri
   if(($trData['allowPartialBrokery'] OR ($trData['received_qty'] >= $trData['quantity']))){
      $brokery = calculateBrokeryAndSukriPOSO($trData['brokery_details_json'],$trData['amount'],$trData['no_of_bags'],$trData['received_qty'],$trData['allowSukri'],$trData['sukriType'],$trData['sukriRatio'],$trData['sukriFixed'],$trData['quantity']);
      $gjArr = setBrokeryAndSukriGeneralEntryPOSO($brokery,$gjArr,$trData,$nrData,'po');
      // print_r($brokery);die();
      // print_r($trData);die();
      // print_rp($gjArr);
   }//End if condition

   #If Partial Brokery is OFF then check Total Received Qty and Receivable Qty to calculate Brokery at Last
   $totalReceivedQty = $trData['received_qty'] + totalPOQtyReceived($data['po_ref_id'],@$data['id']);
   if(!$trData['allowPartialBrokery'] AND $totalReceivedQty >= $trData['quantity']){
      #This function can return false when it's in Edit mode without brokery Entry (not a last entry)
      $trData = calculateTotalBrokeryAtTheEndPOSO($data['po_ref_id'],$trData,$nrData,true,'po');
      #When it's not a last entry then do not calculate brokery in GJ transaction
      if($trData['totalBrokeryStatus']){
         $gjArr['debit'] = $gjDebit;
         $gjArr['credit'] = $gjCredit;
         $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,'po');
      }//End if condition
      // print_r($gjArr);die();
   }//End if condition

   // #Update NOT LAST ENTRY 
   $gjArr = updateBrokeryNotPartialPOSO(@$data['id'],$data['po_ref_id'],$gjArr,$gjDebit,$gjCredit,$trData,$nrData,$totalReceivedQty,'po');
   // if($data['id'] AND !$trData['allowPartialBrokery']){
   //    $lastPartial = @dbQuery("SELECT id,gj_log_ref_id,lot_quantity,cross_sor_quantity FROM $por_table WHERE po_ref_id = '".$data['po_ref_id']."' AND last_partial = 'true'")['data'][0];
   //    if(@$lastPartial['id'] AND ($data['id'] !== @$lastPartial['id'])){
   //       $dt = dbQuery("SELECT lot_quantity,cross_sor_quantity FROM $por_table WHERE id = '".$data['id']."'")['data'][0];
   //       $dt['quantity'] = ($dt['lot_quantity'] ? array_sum(explode(',',$dt['lot_quantity'])) : $dt['cross_sor_quantity']);
   //       if($supVar['received_qty'] != $dt['quantity']){
   //          $lastPartial['amount'] = ($lastPartial['lot_quantity'] ? array_sum(explode(',',$lastPartial['lot_quantity'])) : $lastPartial['cross_sor_quantity']) * $supVar['purchase_price'];
   //          $gjArr['debit'] = $gjDebit;
   //          $gjArr['credit'] = $gjCredit;
   //          $gjArrUpdate = $gjArr;
   //          $gjArrUpdate['id'] = $lastPartial['gj_log_ref_id'];
   //          $gjArrUpdate['por_ref_id'] = $lastPartial['id'];
   //          $gjArrUpdate['debit'][0][1] = $lastPartial['amount'];
   //          $gjArrUpdate['credit'][0][1] = $lastPartial['amount'];
   //          if(($trData['received_qty'] > $dt['quantity']) OR ($totalReceivedQty >= $trData['quantity'])){
   //             $trData = calculateTotalBrokeryAtTheEndPOSO($data['po_ref_id'],$trData,$nrData,false);
   //             $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,'po');
   //          }//End if condition
   //       }//End if condition
   //    }//End if condition
   //    if(
   //       (@$lastPartial['id'] AND ($data['id'] === @$lastPartial['id']) AND ($totalReceivedQty >= $trData['quantity'])) OR 
   //       (@!$lastPartial['id'] AND ($totalReceivedQty >= $trData['quantity']))
   //    ){
   //       $trData = calculateTotalBrokeryAtTheEndPOSO($data['po_ref_id'],$trData,$nrData,false);
   //       $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,'po');
   //    }//End if condition
   // }//End if condition



   //Working on not last Edit entry and change the quantity - It's mean brokery calculation will be effect at last entry
   //Just make a function to to calculate brokery from all entries and call it on complete po status
   //Complete status means all Last brokery entry is done and now it's edited
   // if(isset($data['id']) AND ){
      // $gjArr['id']
      // $ss = calculateTotalBrokeryAtTheEndPOSO($data['po_ref_id'],$trData,$nrData);
      // print_rp($gjArr);
   // }//End if condition
}//End if condition Brokery
// die();
/*Debit Credit Format : array(account title,amount,desc)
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
// print_r(@$gjArrUpdate);
// print_r($gjArr);die();
// if(@$gjArrUpdate){makeGJEntries($gjArrUpdate);}
$res = makeGJEntries($gjArr);
$gjId = $res['id'];
$gjDescId = $res['ids']['debit_ids'][0];
$gjAllDebit = implode(',',$res['ids']['debit_ids']);
$gjAllCredit = implode(',',$res['ids']['credit_ids']);