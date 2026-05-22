<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  $dt = $_POST;
  // print_rp($dt);die();

  if(@$_POST['po_ref_id']){
    //@ Get Company and Branch from PO
    $comData = dbQuery("SELECT buyer_as_company_ref_id AS company_ref_id,branch_ref_id FROM $po_table WHERE id = '".$_POST['po_ref_id']."'")['data'][0];
    $companyRefId = $comData['company_ref_id'];
    $branchRefId = $comData['branch_ref_id'];
  }else{
    //@Get Company and Branch
    $companyBrId = explode('|',$_POST['from_company_ref_id']);
    $companyRefId = $companyBrId[0];
    $branchRefId = $companyBrId[1];
  }//End if condition
  
  //@ Set Less Data array set
  $stockLessData = array(
    'lot_ref_id' => $_POST['from_lot_ref_id'],
    'godown_ref_id' => $_POST['from_godown_ref_id'],
    'ac_ref_id' => $_POST['ac_ref_id'],
    'item_ref_id' => $_POST['item_ref_id'],
    'variety_ref_id' => $_POST['variety_ref_id'],
    'origin_ref_id' => $_POST['origin_ref_id'],
    'company_ref_id' => $companyRefId,
    'branch_ref_id' => $branchRefId,
    'quantity_out' => $_POST['transfer_stock'],
    'status' => 'transfer'
  );
  if(@$_POST['po_ref_id']){$stockLessData['po_ref_id'] = $_POST['po_ref_id'];}

  //@ Set Add Data array set
  $stockAddData = array(
    'lot_ref_id' => $_POST['to_lot_ref_id'],
    'godown_ref_id' => $_POST['to_godown_ref_id'],
    'ac_ref_id' => $_POST['ac_ref_id'],
    'item_ref_id' => $_POST['item_ref_id'],
    'variety_ref_id' => $_POST['variety_ref_id'],
    'origin_ref_id' => $_POST['origin_ref_id'],
    'company_ref_id' => $companyRefId,
    'branch_ref_id' => $branchRefId,
    'quantity_in' => $_POST['transfer_stock'],
    'status' => 'transfer'
  );

  //@ Less Query
  $res = dbQuery('post',$stockLessData,$lot_quantity_table);
  $lessId = $res['id'];

  if($res['status']){
    $res = dbQuery('post',$stockAddData,$lot_quantity_table);
    $addId = $res['id'];

    if($res['status']){
      //? To update current inserted data in log on Front-End
      include './stockTransfer/invTransferFunction.php';
      $res['newData'] = stockTransferList("AND (lqt.id = '$lessId' OR lqt.id = '$addId')")['data'][0];
    }//End if condition

  }//End if condition

  echo json_encode($res);

?>