<?php

  //@ Setting 2 ids, 1 is given and 2nd is next of given
  $id1 = $value;
  $id2 = ($value+1);

  $res = dbQuery("
    SELECT 
    lqt.id,lqt.quantity_in,lqt.quantity_out,
    gd.godown_name,
    CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS lot_number,
    it.item_name,
    vr.variety_title AS variety_name,
    ori.origin AS origin_name,
    coa.ac_name,
    po.po_number,
    CONCAT(com.company_name, IF(br.branch IS NULL OR br.branch = '', '', CONCAT(' - ', br.branch))) AS company_name,
    CONCAT(us.first_name,' ',us.last_name) AS inserted_by,
    lqt.inserted_date,
    lqt.inserted_time
    FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
    INNER JOIN $list_variety_table AS vr ON lqt.variety_ref_id = vr.id
    INNER JOIN $list_origin_table AS ori ON lqt.origin_ref_id = ori.id
    INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
    LEFT JOIN $po_table AS po ON lqt.po_ref_id = po.id
    LEFT JOIN $companies_table AS com ON lqt.company_ref_id = com.id
    LEFT JOIN $branches_table AS br ON lqt.branch_ref_id = br.id
    INNER JOIN $users_table AS us ON lqt.inserted_by = us.id
    WHERE lqt.status = 'transfer' AND (lqt.id = '$id1' OR lqt.id = '$id2')
  ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
  
  if($res['status']){
    $dt = $res['data'];
    $arr = array(
      'from_godown_name' => $dt[0]['godown_name'],
      'from_lot_number' => $dt[0]['lot_number'],
      'ac_name' => $dt[0]['ac_name'],
      'item_name' =>  $dt[0]['item_name'],
      'variety' => $dt[0]['variety_name'],
      'origin' =>  $dt[0]['origin_name'],
      'po_number' =>  $dt[0]['po_number'],
      'company_name' =>  $dt[0]['company_name'],
      'to_godown_name' => $dt[1]['godown_name'],
      'to_lot_number' => $dt[1]['lot_number'],
      'transfer_stock' => $dt[1]['quantity_in'],
      'inserted_date' => $dt[1]['inserted_date'],
      'inserted_time' => $dt[1]['inserted_time'],
      'inserted_by' => $dt[1]['inserted_by'],
    );
    $res['data'] = $arr;
  }//End if condition 
 
  // print_rp($dt);
  echo json_encode($res);

?>