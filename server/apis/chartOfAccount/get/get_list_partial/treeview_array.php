<?php

#Getting Account Type List -------------------#
$acTypeArr = dbQuery("SELECT id,type FROM $coa_account_type_table");
$data = array();
foreach($acTypeArr['data'] as $key => $vl){$data[$vl['id']] = $vl;}
$acTypeArr = $data;
#--------------------------------------------#

#Getting Sub-Group List ---------------------#
$subGroup = dbQuery("SELECT id,sub_group_name FROM $coa_sub_group_table");
$data = array();
foreach($subGroup['data'] as $key => $vl){$data[$vl['id']] = $vl;}
$subGroup = $data;
#--------------------------------------------#

$data = $res['data'];
$treeView = array();

foreach($data as $v){
  $acType = $acTypeArr[$v['ac_type_ref_id']]['type'];
  if($v['group_name'] == '-'){
    $treeView[$acType]['-'][] = array('id' => $v['id'], 'ac_name' => $v['ac_name']);
  }else{

    if(!$v['sub_group_ref_id']){
      $treeView[$acType][$v['group_name']]['-'][] = array('id' => $v['id'], 'ac_name' => $v['ac_name']);
    }else{

      $subGroupId = explode(',',$v['sub_group_ref_id']);
      $keyNames = array();
      $value = array('id' => $v['id'], 'ac_name' => $v['ac_name']);
      foreach($subGroupId as $sgk => $sgid){
        $keyNames[] = @$subGroup[$sgid]['sub_group_name'];
        if($sgk == 0 AND sizeof($subGroupId) == 1){
          $treeView[$acType][$v['group_name']][$keyNames[$sgk]][] = $value;
        }//End if condition
        if($sgk == 1 AND sizeof($subGroupId) == 2){
          $treeView[$acType][$v['group_name']][$keyNames[$sgk-1]][$keyNames[$sgk]][] = $value;
        }//End if condition
        if($sgk == 2 AND sizeof($subGroupId) == 3){
          $treeView[$acType][$v['group_name']][$keyNames[$sgk-2]][$keyNames[$sgk-1]][$keyNames[$sgk]][] = $value;
        }//End if condition
        if($sgk == 3 AND sizeof($subGroupId) == 4){
          $treeView[$acType][$v['group_name']][$keyNames[$sgk-3]][$keyNames[$sgk-2]][$keyNames[$sgk-1]][$keyNames[$sgk]][] = $value;
        }//End if condition
        if($sgk == 4 AND sizeof($subGroupId) == 5){
          $treeView[$acType][$v['group_name']][$keyNames[$sgk-4]][$keyNames[$sgk-3]][$keyNames[$sgk-2]][$keyNames[$sgk-1]][$keyNames[$sgk]][] = $value;
        }//End if condition
      }//End foreach
      
    }//End if condition
  }//End if condition
}//End foreach

$res['treeView'] = $treeView;
//print_rp($treeView);
//print_rp($data);





?>