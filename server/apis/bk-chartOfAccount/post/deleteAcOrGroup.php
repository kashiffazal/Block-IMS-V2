<?php

  $coaId = $_GET['coaId'];
  $groupId = $_GET['groupId'];
  $subGroupId = @$_GET['subGroupId'];
  $subGroupParent = $_GET['type'];

  #Get Data from DB
  $res = dbQuery("SELECT ids_as_sub_group,coa_ids FROM $report_ac_group_table WHERE id = '$groupId'");
  $res = $res['data'][0];

  $coaIdRes = explode(',', $res['coa_ids']);
  $subCats = explode('%', $res['ids_as_sub_group']);

  if ($subGroupParent == 'true') {
    #Delete Sub-Group from all COA in given Main Group
    foreach ($subCats as $k => $v) {
      $v = explode('=>', $v);
      $v[1] = str_replace(array('(', ')'), array('', ''), $v[1]);
      $v[1] = explode(',', $v[1]);
      if (($key = array_search($subGroupId, $v[1])) !== false) {unset($v[1][$key]);} //End if condition
      if (sizeof($v[1]) > 0) {$subCats[$k] = $v[0] . '=>(' . implode(',', $v[1]) . ')';} else {unset($subCats[$k]);} //End if condition
    } //End foreach
    // echo 'asdf';
      #After deleting sub group check if COA is not available in other sub-group then delete COA also from coa_ids colmn 
      foreach($coaIdRes as $k){
        $deleteFromCOAIds = true;
        foreach($subCats as $v){
          $v = explode('=>', $v);
          if($k == $v[0]){$deleteFromCOAIds = false;break;}
        }//End foreach
        if($deleteFromCOAIds){
          #Remove coa id from comma seperated value
          if (($key = array_search($k, $coaIdRes)) !== false) {unset($coaIdRes[$key]);} //End if condition
        }//End if condition
      }//End foreach

      //print_r($subCats);





  } else {
   
    #Delete Sub-Group from specific COA
    if ($subGroupId AND $subGroupId != 'false') {
      foreach ($subCats as $k => $v) {
        $v = explode('=>', $v);
        if ($v[0] == $coaId) {
          $v[1] = str_replace(array('(', ')'), array('', ''), $v[1]);
          $v[1] = explode(',', $v[1]);
          if (($key = array_search($subGroupId, $v[1])) !== false) {unset($v[1][$key]);} //End if condition
          if (sizeof($v[1]) > 0) {$subCats[$k] = $v[0] . '=>(' . implode(',', $v[1]) . ')';} else {unset($subCats[$k]);} //End if condition
        } //End if condition
      } //End foreach

      #After deleting sub group check if COA is not available in other sub-group then delete COA also from coa_ids colmn 
      $deleteFromCOAIds = true;
      foreach($subCats as $v){
        $v = explode('=>', $v);
        //$v[1] = str_replace(array('(', ')'), array('', ''), $v[1]);
        //$v[1] = explode(',', $v[1]);
        if($coaId == $v[0]){$deleteFromCOAIds = false;break;}
      }//End foreach
      if($deleteFromCOAIds){
        #Remove coa id from comma seperated value
        if (($key = array_search($coaId, $coaIdRes)) !== false) {unset($coaIdRes[$key]);} //End if condition
      }//End if condition
      //print_r($subCats);
    } else {
      
      #Delete Main Group
      #Remove coa id from comma seperated value
      if (($key = array_search($coaId, $coaIdRes)) !== false) {unset($coaIdRes[$key]);} //End if condition
      #Remove Sub-Categories by group id
      foreach ($subCats as $k => $v) {$v = explode('=>', $v);if ($v[0] == $coaId) {unset($subCats[$k]);}} //End foreach
    } //End if condition
  } //End if condition

  $coaIdRes = implode(',', $coaIdRes);
  $subCats = implode('%',$subCats);

  // print_rp($coaIdRes);
  // print_rp($subCats);

  // #Update Columns
  $res = dbQuery("UPDATE $report_ac_group_table SET ids_as_sub_group='$subCats',coa_ids='$coaIdRes' WHERE id = '$groupId'");
  echo json_encode($res);
