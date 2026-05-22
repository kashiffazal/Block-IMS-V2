<?php
  
include './stockTransfer/invTransferFunction.php';

$ids = $_GET['ids'];
$keyword = $_GET['keyword'];


if($keyword === 'godown'){

  $res = array('status' => true);
  $res['data']['godownList'] = invTraGetGodown()['data'];
  $res['data']['godownListAll'] = getGodownList('id AS value,godown_name AS label');
  // $res['data']['companyListAll'] = getCompanyListWithBranches();

}//End if condition for purchase list

if($keyword === 'lot'){
  
  $res = array('status' => true);
  $res['data']['fromLotList'] = invTraGetLotByGodown($ids)['data'];

  //@ Get Purchase Ac - If lot list has one record then get purchase ac
  if(sizeof($res['data']['fromLotList']) === 1){
    $ids = $ids.'=>'.$res['data']['fromLotList'][0]['value'];
    $res['data']['purchaseList'] = invTraGetPurchaseByGodownAndLot($ids)['data'];
  }//End if condition

  //@ Get Item - If purchase list has one record then get item
  if(@sizeof($res['data']['purchaseList']) === 1){
    $ids = $ids.'=>'.$res['data']['purchaseList'][0]['value'];
    $res['data']['itemList'] = invTraGetItemByGodownPurchaseAndLot($ids)['data'];
  }//End if condition

  //@ Get Variety - If item list has one record then get variety
  if(@sizeof($res['data']['itemList']) === 1){
    $ids = $ids.'=>'.$res['data']['itemList'][0]['value'];
    $res['data']['varietyList'] = invTraGetVarietyByGodownPurchaseLotAndItem($ids)['data'];
  }//End if condition

  //@ Get Origin - If variety list has one record then get origin
  if(@sizeof($res['data']['varietyList']) === 1){
    $ids = $ids.'=>'.$res['data']['varietyList'][0]['value'];
    $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  }//End if condition

  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition


}//End if condition for purchase list


//@ Just get the all lot list by godown
if($keyword === 'lotAll'){  
  include './stockAdjustment/invtAdjustmentFunction.php';
  $res = array('status' => true);
  $res['data']['toLotList'] = invAdjGetLotByGodown($ids)['data'];
}//End if condition for purchase list


if($keyword === 'company'){
  
  $res = array('status' => true);
  $res['data']['companyList'] = invTraGetCompanyByLotAndGodown($ids)['data'];
  
  //@ Get Purchase Ac - If company list has one record then get purchase ac
  if(sizeof($res['data']['companyList']) === 1){
    $ids = $ids.'=>'.$res['data']['companyList'][0]['value'];
    $res['data']['purchaseList'] = invTraGetPurchaseByGodownAndLot($ids)['data'];
  }//End if condition

  //@ Get Item - If purchase list has one record then get item
  if(@sizeof($res['data']['purchaseList']) === 1){
    $ids = $ids.'=>'.$res['data']['purchaseList'][0]['value'];
    $res['data']['itemList'] = invTraGetItemByGodownPurchaseAndLot($ids)['data'];
  }//End if condition

  //@ Get Variety - If item list has one record then get variety
  if(@sizeof($res['data']['itemList']) === 1){
    $ids = $ids.'=>'.$res['data']['itemList'][0]['value'];
    $res['data']['varietyList'] = invTraGetVarietyByGodownPurchaseLotAndItem($ids)['data'];
  }//End if condition

  //@ Get Origin - If variety list has one record then get origin
  if(@sizeof($res['data']['varietyList']) === 1){
    $ids = $ids.'=>'.$res['data']['varietyList'][0]['value'];
    $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  }//End if condition

  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition

}//End if condition for purchase list



if($keyword === 'purchase'){
  
  $res = array('status' => true);
  $res['data']['purchaseList'] = invTraGetPurchaseByGodownAndLot($ids)['data'];

  //@ Get Item - If purchase list has one record then get item
  if(sizeof($res['data']['purchaseList']) === 1){
    $ids = $ids.'=>'.$res['data']['purchaseList'][0]['value'];
    $res['data']['itemList'] = invTraGetItemByGodownPurchaseAndLot($ids)['data'];
  }//End if condition

  //@ Get Variety - If item list has one record then get variety
  if(@sizeof($res['data']['itemList']) === 1){
    $ids = $ids.'=>'.$res['data']['itemList'][0]['value'];
    $res['data']['varietyList'] = invTraGetVarietyByGodownPurchaseLotAndItem($ids)['data'];
  }//End if condition

  //@ Get Origin - If variety list has one record then get origin
  if(@sizeof($res['data']['varietyList']) === 1){
    $ids = $ids.'=>'.$res['data']['varietyList'][0]['value'];
    $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  }//End if condition

  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition

}//End if condition for purchase list


if($keyword === 'item'){
  
  $res = array('status' => true);
  $res['data']['itemList'] = invTraGetItemByGodownPurchaseAndLot($ids)['data'];

  //@ Get Variety - If item list has one record then get variety
  if(@sizeof($res['data']['itemList']) === 1){
    $ids = $ids.'=>'.$res['data']['itemList'][0]['value'];
    $res['data']['varietyList'] = invTraGetVarietyByGodownPurchaseLotAndItem($ids)['data'];
  }//End if condition

  //@ Get Origin - If variety list has one record then get origin
  if(@sizeof($res['data']['varietyList']) === 1){
    $ids = $ids.'=>'.$res['data']['varietyList'][0]['value'];
    $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  }//End if condition

  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition


}//End if condition

if($keyword === 'variety'){
  
  $res = array('status' => true);
  $res['data']['varietyList'] = invTraGetVarietyByGodownPurchaseLotAndItem($ids)['data'];
  
  //@ Get Origin - If variety list has one record then get origin
  if(@sizeof($res['data']['varietyList']) === 1){
    $ids = $ids.'=>'.$res['data']['varietyList'][0]['value'];
    $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  }//End if condition

  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition
  

}//End if condition


if($keyword === 'origin'){
  
  $res = array('status' => true);
  $res['data']['originList'] = invTraGetOriginByGodownPurchaseLotItemAndVariety($ids)['data'];
  
  //@ Get Current Stock - If origin list has one record then get current stock
  if(@sizeof($res['data']['originList']) === 1){
    $ids = $ids.'=>'.$res['data']['originList'][0]['value'];
    $res['data']['currentStock'] = invTraGetCurrentStockByGodownPurchaseLotItemVarietyAndOrigin($ids)['data'];
  }//End if condition

}//End if condition



// echo $value;
// print_rp($res);

echo json_encode($res);

?>