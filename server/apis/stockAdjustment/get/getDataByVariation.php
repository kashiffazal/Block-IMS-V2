<?php
   $id = $_GET['id'];
   $vr = $_GET['variation'];
   $ty = $_GET['type'];

   include './stockAdjustment/invtAdjustmentFunction.php';
   
   $res = array('status' => true, 'data' => array());
   if($vr === 'itemByLot'){$res['data']['itemList'] = invAdjGetItemByLot($id)['data'];}//End if condition
   if($vr === 'varietyByItem' OR $vr === 'varietyByItemTypeItem'){$res['data']['varietyList'] = invAdjGetVarietyByItem($id)['data'];}//End if condition
   if($vr === 'originByVariety'){$res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];}//End if condition
   if($vr === 'lotByGodown'){$res['data']['lotList'] = invAdjGetLotByGodown($id)['data'];}//End if condition
   if($vr === 'lotByPurchase'){$res['data']['lotList'] = invAdjGetLotByPurchase($id)['data'];}//End if condition
   if($vr === 'lotByPO'){$res['data']['lotList'] = invAdjGetLotByPO($id)['data'];}//End if condition
   if($vr === 'lotByPOType'){$res['data']['lotList'] = invAdjGetLotByPOType($id)['data'];}//End if condition
   if($vr === 'lotByOrigin'){$res['data']['lotList'] = invAdjGetLotByOrigin($id)['data'];}//End if condition
   if($vr === 'purchaseByOrigin'){$res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];}//End if condition
   if($vr === 'poByPurchase'){$res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];}//End if condition
   
   // if($ty === 'lot' OR $ty === 'godown'){

      if($vr === 'itemByLot' AND sizeof($res['data']['itemList']) === 1){
         $id .= '=>'.$res['data']['itemList'][0]['value'];
         $res['data']['varietyList'] = invAdjGetVarietyByItem($id)['data'];
         if(sizeof($res['data']['varietyList']) === 1){
            $id .= '=>'.$res['data']['varietyList'][0]['value'];
            $res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];
            if(sizeof($res['data']['originList']) === 1){
               $id .= '=>'.$res['data']['originList'][0]['value'];
               $res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];      
               if(sizeof($res['data']['purchaseList']) === 1){
                  $id .= '=>'.$res['data']['purchaseList'][0]['value'];
                  $res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];      
               
                  //@ If PO is not there the get company (in case of Transfer / Opening Balance)               
                  if(sizeof($res['data']['poList']) === 0){
                     $res['data']['comList'] = invAdjGetCompanyByPurchase($id)['data'];
                     // print_rp($res['data']['comList']);
                  }//End if condition

               }//End if condition
            }//End if condition
         }//End if condition
      }//End if condition
   
      if(($vr === 'varietyByItem' OR $vr === 'varietyByItemTypeItem') AND sizeof($res['data']['varietyList']) === 1){
         $id .= '=>'.$res['data']['varietyList'][0]['value'];
         $res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];
         if(sizeof($res['data']['originList']) === 1){
            $id .= '=>'.$res['data']['originList'][0]['value'];
            $res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];      
            if(sizeof($res['data']['purchaseList']) === 1){
               $id .= '=>'.$res['data']['purchaseList'][0]['value'];
               $res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];
               if($vr === 'varietyByItemTypeItem' AND sizeof($res['data']['poList']) === 1){
                  $id = explode('=>',$id);
                  unset($id[0]);
                  $id = array_values($id);
                  $id = implode('=>',$id);
                  $id .= '=>'.$res['data']['poList'][0]['value'];
                  $res['data']['lotList'] = invAdjGetLotByPO($id)['data'];
               }//End if condition
            }//End if condition
         }//End if condition
      }//End if condition

      if(($vr === 'originByVariety') AND sizeof($res['data']['originList']) === 1){
         $id .= '=>'.$res['data']['originList'][0]['value'];
         $res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];      
         if(sizeof($res['data']['purchaseList']) === 1){
            $id .= '=>'.$res['data']['purchaseList'][0]['value'];
            $res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];      
         }//End if condition
      }//End if condition

      if(($vr === 'purchaseByOrigin') AND sizeof($res['data']['purchaseList']) === 1){
         $id .= '=>'.$res['data']['purchaseList'][0]['value'];
         $res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];      
      }//End if condition

      if($vr === 'poByPurchase' AND sizeof($res['data']['poList']) === 1){
         $id = explode('=>',$id);
         if(!$id[0]){
            unset($id[0]);
            $id = array_values($id);
            $id = implode('=>',$id);
            $id .= '=>'.$res['data']['poList'][0]['value'];
            $res['data']['lotList'] = invAdjGetLotByPO($id)['data'];
         }//End if condition
      }//End if condition

   // }//End if condition

   // if($ty === 'godown'){
      
      if($vr === 'lotByGodown' AND sizeof($res['data']['lotList']) === 1){
         $id = $res['data']['lotList'][0]['value'];
         $res['data']['itemList'] = invAdjGetItemByLot($id)['data'];
         if(sizeof($res['data']['itemList']) === 1){
            $id .= '=>'.$res['data']['itemList'][0]['value'];
            $res['data']['varietyList'] = invAdjGetVarietyByItem($id)['data'];
            if(sizeof($res['data']['varietyList']) === 1){
               $id .= '=>'.$res['data']['varietyList'][0]['value'];
               $res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];
               if(sizeof($res['data']['originList']) === 1){
                  $id .= '=>'.$res['data']['originList'][0]['value'];
                  $res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];      
                  if(sizeof($res['data']['purchaseList']) === 1){
                     $id .= '=>'.$res['data']['purchaseList'][0]['value'];
                     $res['data']['poList'] = invAdjGetPOByPurchase($id)['data']; 
                  }//End if condition
               }//End if condition
            }//End if condition
         }//End if condition
      }//End if condition

   // }//End if condition

   // if($ty === 'purchase'){
      
      if($vr === 'lotByPurchase' AND sizeof($res['data']['lotList']) === 1){
         $id = $res['data']['lotList'][0]['value'];
         $res['data']['itemList'] = invAdjGetItemByLot($id)['data'];
         if(sizeof($res['data']['itemList']) === 1){
            $id .= '=>'.$res['data']['itemList'][0]['value'];
            $res['data']['varietyList'] = invAdjGetVarietyByItem($id)['data'];
            if(sizeof($res['data']['varietyList']) === 1){
               $id .= '=>'.$res['data']['varietyList'][0]['value'];
               $res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];
               if(sizeof($res['data']['originList']) === 1){
                  $id .= '=>'.$res['data']['originList'][0]['value'].'=>'.$_GET['id'];
                  $res['data']['poList'] = invAdjGetPOByPurchase($id)['data'];      
               }//End if condition
            }//End if condition
         }//End if condition
      }//End if condition

   // }//End if condition

   if(($vr === 'lotByPO' OR $vr === 'lotByPOType') AND sizeof($res['data']['lotList']) === 1){
      $id = $res['data']['lotList'][0]['value'];
      $res['data']['itemList'] = invAdjGetItemByLot($id)['data'];
      if(sizeof($res['data']['itemList']) === 1){
         $id .= '=>'.$res['data']['itemList'][0]['value'];
         $res['data']['varietyList'] = invAdjGetVarietyByItem($id)['data'];
         if(sizeof($res['data']['varietyList']) === 1){
            $id .= '=>'.$res['data']['varietyList'][0]['value'];
            $res['data']['originList'] = invAdjGetOriginByVariety($id)['data'];
            if(sizeof($res['data']['originList']) === 1){
               $id .= '=>'.$res['data']['originList'][0]['value'];
               $res['data']['purchaseList'] = invAdjGetPurchaseByOrigin($id)['data'];      
            }//End if condition
         }//End if condition
      }//End if condition
   }//End if condition














   if($vr === 'poByPurchase' AND sizeof($res['data']['poList']) === 1){
      if(gettype($id) !== 'array'){
         $id = explode('=>',$id);
      }//End if condition      
      if(!$id[0]){
         unset($id[0]);
         $id = array_values($id);
         $id = implode('=>',$id);
         $id .= '=>'.$res['data']['poList'][0]['value'];
         $res['data']['lotList'] = invAdjGetLotByPO($id)['data'];
      }//End if condition
   }//End if condition


   
   //@If There is NO PO List, It's mean Opening Balance
   // if(sizeof($res['data']['poList']) === 0){}







   // print_rp($res);
   echo json_encode($res);
?>