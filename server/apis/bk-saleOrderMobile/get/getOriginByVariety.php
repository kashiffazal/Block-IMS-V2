<?php

   $origin_data = getOriginByVarietyItemAndContract($_GET['acid'],$_GET['itemid'],$_GET['vrid']);

   if(@!$not_json){
      echo json_encode($origin_data);
   }else{
      $origin_data = $origin_data['data'];
   }//End if condition
?>