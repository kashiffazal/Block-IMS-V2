<?php


function invTraGetGodown(){
  global $lot_quantity_table,$list_godown_table;
  $res = dbQuery("
    SELECT lq.godown_ref_id AS value, gd.godown_name AS label,
      (SUM(COALESCE(NULLIF(TRIM(lq.quantity_in), ''), '0') + 0) - 
      SUM(COALESCE(NULLIF(TRIM(lq.quantity_out), ''), '0') + 0)) AS stock_balance
    FROM $lot_quantity_table AS lq
      INNER JOIN $list_godown_table AS gd ON lq.godown_ref_id = gd.id
      GROUP BY lq.godown_ref_id, gd.godown_name
      HAVING (stock_balance > 0 OR stock_balance < 0)
  ");
  // --The query selects godown_ref_id and godown_name, and calculates the stock_balance by subtracting the sum of quantity_out from the sum of quantity_in.
  // --It uses COALESCE to handle NULL values and NULLIF to handle empty strings.
  // --The results are grouped by godown_ref_id and godown_name.
  // --The HAVING clause filters the results to include only those godowns with a non-zero stock balance (either positive or negative).
  // print_rp($res['data']);
  return $res;
}//End function

function invTraGetLotByGodown($id){
  global $lot_quantity_table,$lot_list_table;
  $res = dbQuery("
    SELECT lq.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number) AS label,
      (SUM(COALESCE(NULLIF(TRIM(lq.quantity_in), ''), '0') + 0) - 
      SUM(COALESCE(NULLIF(TRIM(lq.quantity_out), ''), '0') + 0)) AS stock_balance
    FROM $lot_quantity_table AS lq
      INNER JOIN $lot_list_table AS lt ON lq.lot_ref_id = lt.id
      WHERE lq.godown_ref_id = '$id'
      GROUP BY lq.lot_ref_id, lt.lot_number
      HAVING stock_balance > 0
  ");
  // --The query selects lot_ref_id and lot_number, and calculates the stock_balance by subtracting the sum of quantity_out from the sum of quantity_in.
  // --It uses COALESCE to handle NULL values and NULLIF to handle empty strings.
  // --The results are grouped by lot_ref_id and lot_number.
  // --The HAVING clause filters the results to include only those lots with grater then zero stock balance.
  // print_rp($res['data']);
  return $res;
}//End function


function invTraGetPurchaseByGodownAndLot($ids){
  global $lot_quantity_table,$coa_table;
  $ids = explode('=>',$ids);
  // print_r($ids);
  $res = dbQuery("
    SELECT lqt.ac_ref_id AS value, coa.ac_name AS label,
      (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
      SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
    FROM $lot_quantity_table AS lqt
      INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
      WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."'
      GROUP BY lqt.ac_ref_id, coa.ac_name
      HAVING (stock_balance > 0 OR stock_balance < 0)
    ");
  return $res;
}//End function

function invTraGetItemByGodownPurchaseAndLot($ids){
  global $lot_quantity_table,$list_item_table;
  $ids = explode('=>',$ids);
  $res = dbQuery("
  SELECT lqt.item_ref_id AS value, it.item_name AS label,
    (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
    SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
  FROM $lot_quantity_table AS lqt
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
    WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."'
    GROUP BY lqt.item_ref_id, it.item_name
    HAVING (stock_balance > 0 OR stock_balance < 0)
  ");
  // print_rp($res);
  return $res;
}//End function

function invTraGetVarietyByGodownPurchaseLotAndItem($ids){
  global $lot_quantity_table,$list_variety_table;
  $ids = explode('=>',$ids);
  $res = dbQuery("
  SELECT lqt.variety_ref_id AS value, vr.variety_title AS label,
    (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
    SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
  FROM $lot_quantity_table AS lqt
    INNER JOIN $list_variety_table AS vr ON lqt.variety_ref_id = vr.id
    WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."' AND lqt.item_ref_id = '".$ids[3]."'
    GROUP BY lqt.variety_ref_id, vr.variety_title
    HAVING (stock_balance > 0 OR stock_balance < 0)
  ");
  return $res;
}//End function

function invTraGetOriginByGodownPurchaseLotItemAndVariety($ids){
  global $lot_quantity_table,$list_origin_table;
  $ids = explode('=>',$ids);
  $res = dbQuery("
  SELECT lqt.origin_ref_id AS value, ori.origin AS label,
    (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
    SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
  FROM $lot_quantity_table AS lqt
    INNER JOIN $list_origin_table AS ori ON lqt.origin_ref_id = ori.id
    WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."' AND lqt.item_ref_id = '".$ids[3]."' AND lqt.variety_ref_id = '".$ids[4]."'
    GROUP BY lqt.origin_ref_id, ori.origin
    HAVING (stock_balance > 0 OR stock_balance < 0)
  ");
  return $res;
}//End function

function invTraGetPOByGodownPurchaseLotItemVarietyAndOrigin($ids){
  global $lot_quantity_table,$po_table;
  $ids = explode('=>',$ids);
  $res = dbQuery("
  SELECT lqt.po_ref_id AS value, po.po_number AS label,
    (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
    SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
  FROM $lot_quantity_table AS lqt
    INNER JOIN $po_table AS po ON lqt.po_ref_id = po.id
    WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."' AND lqt.item_ref_id = '".$ids[3]."' AND lqt.variety_ref_id = '".$ids[4]."' AND lqt.origin_ref_id = '".$ids[5]."'
    GROUP BY lqt.po_ref_id, po.po_number
    HAVING (stock_balance > 0 OR stock_balance < 0)
  ");
  return $res;
}//End function

function invTraGetCompanyByGodownPurchaseLotItemVarietyAndOrigin($ids){
  global $lot_quantity_table,$companies_table,$branches_table;
  $ids = explode('=>',$ids);
  // print_rp($ids);
  $res = dbQuery("
    SELECT CONCAT(lqt.company_ref_id,'|',lqt.branch_ref_id) AS value, CONCAT(co.company_name, IF(br.branch IS NULL OR br.branch = '','',CONCAT(' - ',br.branch))) AS label,
      (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
      SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
    FROM $lot_quantity_table AS lqt
      INNER JOIN $companies_table AS co ON lqt.company_ref_id = co.id
      LEFT JOIN $branches_table AS br ON lqt.branch_ref_id = br.id
      WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."' AND lqt.item_ref_id = '".$ids[3]."' AND lqt.variety_ref_id = '".$ids[4]."' AND lqt.origin_ref_id = '".$ids[5]."'
      GROUP BY lqt.company_ref_id, br.branch
      HAVING stock_balance > 0
  ");


//   echo "SELECT CONCAT(lqt.company_ref_id,'|',lqt.branch_ref_id) AS value, CONCAT(co.company_name, IF(br.branch IS NULL OR br.branch = '','',CONCAT(' - ',br.branch))) AS label,
//   (SUM(COALESCE(NULLIF(TRIM(lqt.quantity_in), ''), '0') + 0) - 
//   SUM(COALESCE(NULLIF(TRIM(lqt.quantity_out), ''), '0') + 0)) AS stock_balance
// FROM $lot_quantity_table AS lqt
//   INNER JOIN $companies_table AS co ON lqt.company_ref_id = co.id
//   LEFT JOIN $branches_table AS br ON lqt.branch_ref_id = br.id
//   WHERE lqt.godown_ref_id = '".$ids[0]."' AND lqt.lot_ref_id = '".$ids[1]."' AND lqt.ac_ref_id = '".$ids[2]."' AND lqt.item_ref_id = '".$ids[3]."' AND lqt.variety_ref_id = '".$ids[4]."' AND lqt.origin_ref_id = '".$ids[5]."'
//   GROUP BY lqt.company_ref_id, br.branch
//   HAVING stock_balance > 0";



  // print_rp($res);
  return $res;
}//End function



function invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids,$isCompany = false){
  global $lot_quantity_table;
  $ids = explode('=>',$ids);
  
  $query = "
    SELECT 
      SUM(quantity_in) AS quantity_in, SUM(quantity_out) AS quantity_out 
      from $lot_quantity_table 
    WHERE godown_ref_id = '".$ids[0]."' AND lot_ref_id = '".$ids[1]."' AND ac_ref_id = '".$ids[2]."' AND item_ref_id = '".$ids[3]."' AND variety_ref_id = '".$ids[4]."' AND origin_ref_id = '".$ids[5]."' AND";

  // if($isCompany){
    //? Company and Branch if on index 6
    $companyBrId = explode('|',$ids[6]);
    unset($ids[6]);
    $query .= " company_ref_id = '".$companyBrId[0]."' AND branch_ref_id = '".$companyBrId[1]."' ";
  // }else{
    // $query .= " po_ref_id = '".$ids[6]."' ";
  // }//End if condition

  $query .= " GROUP BY lot_ref_id";

  $res = dbQuery($query); 
  // print_rp($res);
  if($res['status']){
    $currentStock = $res['data'][0]['quantity_in'] - $res['data'][0]['quantity_out'];
    $res['data'] = simpleNumberFormat($currentStock);
  }//End if condition
  
  return $res;
}//End function

function invTraGetAllLotByGodown($godownRefId){
  global $lot_list_table;  
  $res = dbQuery("
    SELECT id AS value, CONCAT('LOT-',lot_number) AS label FROM $lot_list_table
    WHERE godown_ref_id = '$godownRefId'
  ");
  return $res;
}//End function

function stockTransferList($conditions = false){
  global $lot_quantity_table,$lot_list_table,$list_godown_table,$coa_table;
  $query = "
    SELECT 
    lqt.id,lqt.inserted_date AS date,lqt.quantity_in,lqt.quantity_out,
    gd.godown_name,coa.ac_name,
    CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS lot_number
    FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
    WHERE lqt.status = 'transfer'
  ";
  if($conditions){$query .= $conditions;}//End if condition
  $pdo_res = executePDO($query);
  // print_rp($pdo_res);

  //@ Fetch all data in arr
  $arr = array();
  while($row = $pdo_res['data']->fetch()){$arr[] = $row;}//End while loop

  //@ Create 2D array - Separate 2 records for Less and Add - Count 1 Entry 
  if(sizeof($arr) > 0){$arr = array_chunk($arr, 2);}//End if condition
  //@ Create 1D array - Convert into Single Entry
  $arrSingle = [];
  $i = 1;
  foreach($arr as $vl) {
    $arrSingle[] = array(
      'key' => $i,
      'id' => $vl[0]['id'],
      'date' => date('d-m-Y',strtotime($vl[0]['date'])),
      'ac_name' => $vl[0]['ac_name'],
      'from_godown' => $vl[0]['godown_name'],
      'from_lot' => $vl[0]['lot_number'],
      'to_godown' => $vl[1]['godown_name'],
      'to_lot' => $vl[1]['lot_number'],
      'stock_transfer' => $vl[1]['quantity_in']
    );
    $i++;
  }//End foreach

  return array('status' => true, 'data' => array_reverse($arrSingle));

}//End function


?>