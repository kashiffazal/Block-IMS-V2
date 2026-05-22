<?php
#Note:
#DISTINCT is used to get Unique data from Database
function invAdjGetLotList(){
  global $lot_quantity_table,$lot_list_table,$list_godown_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
  ");
  return $res;
}//End function

function invAdjGetGodownList(){
  global $lot_quantity_table,$list_godown_table;
  $res = dbQuery("
    SELECT DISTINCT lqt.godown_ref_id AS value, gd.godown_name AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
  ");
  return $res;
}//End function

function invAdjGetPurchaseList(){
  global $lot_quantity_table,$coa_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.ac_ref_id AS value, coa.ac_name AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
  ");
  return $res;
}//End function

function invAdjGetPOList(){
  global $lot_quantity_table,$po_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.po_ref_id AS value, po.po_number AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $po_table AS po ON lqt.po_ref_id = po.id
  ");
  return $res;
}//End function

function invAdjGetItemList(){
  global $lot_quantity_table,$list_item_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.item_ref_id AS value, it.item_name AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
  ");
  return $res;
}//End function

function invAdjGetItemByLot($lotRefId){
  global $lot_quantity_table,$list_item_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.item_ref_id AS value, it.item_name AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
    WHERE lqt.lot_ref_id = '$lotRefId'
  ");
  return $res;
}//End function

function invAdjGetVarietyByItem($ids){
  global $lot_quantity_table,$list_variety_table;  
  $ids = explode('=>',$ids);
  $query = "
    SELECT DISTINCT lqt.variety_ref_id AS value, vr.variety_title AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $list_variety_table AS vr ON lqt.variety_ref_id = vr.id
    WHERE ";
    if($ids[0]){$query .= " lqt.lot_ref_id = '".$ids[0]."' AND ";}//End if condition
  $query .= "lqt.item_ref_id = '".$ids[1]."'";
  $res = dbQuery($query);
  return $res;
}//End function

function invAdjGetOriginByVariety($ids){
  global $lot_quantity_table,$list_origin_table; 
  $ids = explode('=>',$ids); 
  $query = "
    SELECT DISTINCT lqt.origin_ref_id AS value, ori.origin AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $list_origin_table AS ori ON lqt.origin_ref_id = ori.id
    WHERE ";
    if($ids[0]){$query .= " lqt.lot_ref_id = '".$ids[0]."' AND ";}//End if condition
  $query .= " lqt.item_ref_id = '".$ids[1]."' AND lqt.variety_ref_id = '".$ids[2]."'";
  $res = dbQuery($query);
  return $res;
}//End function

function invAdjGetLotByGodown($godownRefId){
  global $lot_quantity_table,$lot_list_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    WHERE lqt.godown_ref_id = '$godownRefId'
  ");
  return $res;
}//End function

function invAdjGetLotByPurchase($purchaseRefId){
  global $lot_quantity_table,$list_godown_table,$lot_list_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    WHERE lqt.ac_ref_id = '$purchaseRefId'
  ");
  return $res;
}//End function

function invAdjGetLotByPOtype($poRefId){
  global $lot_quantity_table,$list_godown_table,$lot_list_table;  
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    WHERE lqt.po_ref_id = '$poRefId'
  ");
  return $res;
}//End function

function invAdjGetLotByOrigin($ids){
  global $lot_quantity_table,$list_godown_table,$lot_list_table;
  $ids = explode('=>',$ids);  
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    WHERE lqt.item_ref_id = '".$ids[0]."' AND lqt.variety_ref_id = '".$ids[1]."' AND lqt.origin_ref_id = '".$ids[2]."'
  ");
  return $res;
}//End function

function invAdjGetPurchaseByOrigin($ids){
  global $lot_quantity_table,$coa_table;
  $ids = explode('=>',$ids);  
  $query = "
    SELECT DISTINCT lqt.ac_ref_id AS value, coa.ac_name AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
    WHERE ";
  if($ids[0]){$query .= " lqt.lot_ref_id = '".$ids[0]."' AND ";}//End if condition
  $query .= " lqt.item_ref_id = '".$ids[1]."' AND lqt.variety_ref_id = '".$ids[2]."' AND lqt.origin_ref_id = '".$ids[3]."'";
  $res = dbQuery($query);
  return $res;
}//End function

function invAdjGetPOByPurchase($ids){
  global $lot_quantity_table,$po_table;
  $ids = explode('=>',$ids);  
  $query = "
    SELECT DISTINCT lqt.po_ref_id AS value, po.po_number AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $po_table AS po ON lqt.po_ref_id = po.id
    WHERE ";
  if($ids[0]){$query .= " lqt.lot_ref_id = '".$ids[0]."' AND ";}//End if condition
  $query .= " lqt.item_ref_id = '".$ids[1]."' AND lqt.variety_ref_id = '".$ids[2]."' AND lqt.origin_ref_id = '".$ids[3]."' AND lqt.ac_ref_id = '".$ids[4]."'";
  $res = dbQuery($query);
  return $res;
}//End function

function invAdjGetCompanyByPurchase($ids){
  global $lot_quantity_table,$companies_table,$branches_table;
  $ids = explode('=>',$ids);  
  $query = "
    SELECT DISTINCT CONCAT(lqt.company_ref_id,'|',lqt.branch_ref_id) AS value, CONCAT(co.company_name, IF(br.branch IS NULL OR br.branch = '','',CONCAT(' - ',br.branch))) AS label
    FROM $lot_quantity_table AS lqt
      INNER JOIN $companies_table AS co ON lqt.company_ref_id = co.id
      LEFT JOIN $branches_table AS br ON lqt.branch_ref_id = br.id
    WHERE ";
  if($ids[0]){$query .= " lqt.lot_ref_id = '".$ids[0]."' AND ";}//End if condition
  $query .= " lqt.item_ref_id = '".$ids[1]."' AND lqt.variety_ref_id = '".$ids[2]."' AND lqt.origin_ref_id = '".$ids[3]."' AND lqt.ac_ref_id = '".$ids[4]."'";
  $res = dbQuery($query);
  return $res;
}//End function


function invAdjGetLotByPO($ids){
  global $lot_quantity_table,$list_godown_table,$lot_list_table;  
  $ids = explode('=>',$ids);  
  // print_rp($ids);
  $res = dbQuery("
    SELECT DISTINCT lqt.lot_ref_id AS value, CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    WHERE lqt.item_ref_id = '".$ids[0]."' AND lqt.variety_ref_id = '".$ids[1]."' AND lqt.origin_ref_id = '".$ids[2]."' AND lqt.ac_ref_id = '".$ids[3]."' AND lqt.po_ref_id = '".$ids[4]."'
  ");
  return $res;
}//End function

?>