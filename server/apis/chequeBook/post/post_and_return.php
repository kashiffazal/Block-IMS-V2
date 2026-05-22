<?php
  if ( !isset( $_POST ) ) {die();}
  $data = $_POST;
  // print_r($data);die();
  $sd = json_decode($data['sourceData'],true);//Source data for other details
  $sd = array_reverse($sd['data']);
  unset($data['sourceData']);
  // print_r($sd);
  // print_r($data);
  //Set Posted, Return and Source Date array
  $postedCheques = array();
  $returnCheques = array();
  $cheqMissingTo = array();
  $source = array();
  foreach($data as $key => $v){
    $k = explode('%',$key);
    $eachSourceData = $sd[$k[2]-1];
    // print_r($eachSourceData);
    $source[$eachSourceData['id']] = $eachSourceData;
    if(isset($eachSourceData['cheque_to_ref_id']) AND $eachSourceData['cheque_to_ref_id'] != null AND $eachSourceData['cheque_to_ref_id'] != ""){
      if($k[0] == 'posted_date'){$postedCheques[] = array('id' => $k[1], 'date' => date('d-m-Y',strtotime($v)), 'received_against' => $sd[$k[2]-1]['received_against'], 'pay_against' => $sd[$k[2]-1]['pay_against']);}
      if($k[0] == 'return_date'){$returnCheques[] = array('id' => $k[1], 'date' => date('d-m-Y',strtotime($v)));}   
    }else{
      $cheqMissingTo[] = $eachSourceData['tr_code'].'()'.addDefaultDecimal($eachSourceData['amount'],true).'()'.$key;
    }//End if condition    
  }//End foreach

  $res = array();
  // print_r($source);
  // print_r($postedCheques);
  // print_r($returnCheques);
  // print_r($cheqMissingTo);die();
  //Split array for databa
  $chunkCount = 2;
  $postedCheques = array_chunk($postedCheques,$chunkCount);
  $returnCheques = array_chunk($returnCheques,$chunkCount);
  //print_r($postedCheques);die();
  $res = array();
  //Post 'Returned' cheque(s)
  foreach($returnCheques as $vl){
    $case = '';
    $updateableId = array();
    foreach($vl as $v){
      $updateableId[] = "'".$v['id']."'";
      $case .= "WHEN id = '".$v['id']."' THEN '".$v['date']."' ";
    }//End foreach
    $res = dbQuery("UPDATE $ch_table SET return_date = CASE $case END, status = 'returned' WHERE id IN (".implode(',',$updateableId).")");
  }//End foreach

  //Post 'Posted' cheque(s)
  foreach($postedCheques as $vl){
    $case = '';
    $updateableId = array();
    foreach($vl as $v){
      $updateableId[] = "'".$v['id']."'";
      $case .= "WHEN id = '".$v['id']."' THEN '".$v['date']."' ";
    }//End foreach  
    $res = dbQuery("UPDATE $ch_table SET posted_date = CASE $case END, status = 'posted' WHERE id IN (".implode(',',$updateableId).")");

    //Make General Entries and amount In/Out Entry in amount table
    if($res['status']){
      foreach($vl as $v){
        $data = $source[$v['id']];
        $data['posted_date'] = $v['date'];
        $res['id'] = $v['id'];
        $ch_ref_id = $v['id'];
        //print_r($data);
        include './chequeBook/post/includes/make_general_entries.php';

        #Amount Entry (Get Required data then make entry)
        if($v['received_against'] OR $v['pay_against']){
          $nd = dbQuery("SELECT received_against_amount,received_against_so_im_number,cheque_from_ref_id,pay_against_amount,pay_against_po_im_number,cheque_to_ref_id FROM $ch_table WHERE id = '".$v['id']."'");
          //print_r($nd);
          $data = array_merge($data,$nd['data'][0]);
        }//End if condition
        include './chequeBook/post/includes/make_so_po_amount_table_entry.php';
      }//End foreach
    }//End if condition
  }//End foreach


  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successMsg'] = 'Cheque has been updated successfully';
  $res['cheqMissingTo'] = implode('=>',$cheqMissingTo);

  //If there is just 'cheqMissingTo' and no posted and return values to update 
  if(!isset($res['status'])){
    $res['status'] = true;
    $res['successNotify'] = false;
  }//End if condition

  echo json_encode($res);

?>