<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  $dt = $_POST;
  // print_r($dt);die();
  $dt['status'] = 'adjustment';
  
  if(@$dt['po_ref_id']){
    //@ Get Company and Branch from PO
    $comData = dbQuery("SELECT buyer_as_company_ref_id AS company_ref_id,branch_ref_id FROM $po_table WHERE id = '".$dt['po_ref_id']."'")['data'][0];
    $dt['company_ref_id'] = $comData['company_ref_id'];
    $dt['branch_ref_id'] = $comData['branch_ref_id'];
  }else{
    //@Get Company and Branch
    $companyBrId = explode('|',$dt['company_ref_id']);
    $dt['company_ref_id'] = $companyBrId[0];
    $dt['branch_ref_id'] = $companyBrId[1];
  }//End if condition


  //@Ger Godown Ref Id if not available
  if(!@$_POST['godown_ref_id']){
    $query = "
    SELECT godown_ref_id FROM $lot_quantity_table 
      WHERE 
        lot_ref_id = '".$dt['lot_ref_id']."' AND 
        item_ref_id = '".$dt['item_ref_id']."' AND 
        variety_ref_id = '".$dt['variety_ref_id']."' AND
        origin_ref_id = '".$dt['origin_ref_id']."' AND 
        ac_ref_id = '".$dt['ac_ref_id']."'
    ";
    if(@$dt['po_ref_id']){$query .= " AND po_ref_id = '".$dt['po_ref_id']."'";}
    $dt['godown_ref_id'] = dbQuery($query)['data'][0]['godown_ref_id'];
  }//End if condition
  #Get Godown Name for Front-End
  $godown_name = dbQuery("SELECT godown_name FROM $list_godown_table WHERE id = '".$dt['godown_ref_id']."'")['data'][0]['godown_name'];
  

  if(!$dt['quantity_in']){unset($dt['quantity_in']);}
  if(!$dt['quantity_out']){unset($dt['quantity_out']);}

  // print_rp($dt);die();


  $res = dbQuery('post', $dt, $lot_quantity_table);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successTitle'] = "Success";
  $res['successMsg'] = "Adjustment has been added successfully.";
  $res['godown_name'] = $godown_name;
  echo json_encode($res);
?>