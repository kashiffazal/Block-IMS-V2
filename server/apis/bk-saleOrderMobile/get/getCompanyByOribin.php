<?php
   $company_data = getCompanyByVarietyItemOriginAndContract($_GET['acid'],$_GET['itemid'],$_GET['vrid'],$_GET['orid']);
   
   if(@!$not_json){
      echo json_encode($company_data);
   }else{
      $company_data = $company_data['data'];
   }//End if condition

?>