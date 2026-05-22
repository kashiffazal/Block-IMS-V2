<?php
  if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
  $data = $_POST;
  $data['selectedData'] = json_decode($data['selectedData'],true);
  $data['selectedGroup'] = json_decode($data['selectedGroup'],true);

  #Get Previous value from DB for CONCAT----------------------------#
  $f = dbQuery("SELECT id,ids_as_sub_group,coa_ids FROM $report_ac_group_table WHERE id IN(".implode(',',$data['selectedGroup']['group_name']).")");
  $oldValues = array();
  foreach($f['data'] as $v){
    $oldValues[$v['id']]['ids_as_sub_group'] = $v['ids_as_sub_group'];
    $oldValues[$v['id']]['coa_ids'] = $v['coa_ids'];
  }//End foreach
  //print_r($oldValues);die();
  #------------------------------------------------------------------#

  //Create array to manage query values ----------------------------//
  $arr = array();
  foreach($data['selectedGroup']['group_name'] as $k => $v){
    $value = @implode(',',$data['selectedGroup']['nested'][$k]['group_name_nes'.$k]);
    if($value){
      #Make value format for DB like 2=>(1,2) ----------------------------#
      $ids = $data['selectedData'];
      $values = array();
      foreach($ids as $id){$values[] = $id.'=>('.setCommaSeparatedValueQnique($value).')';}//End foreach
      $value = implode('%', $values);
      $value = $oldValues[$v]['ids_as_sub_group'] ? $oldValues[$v]['ids_as_sub_group'].'%'.$value : $value;
      #Mearge and make unique sub group ids-------------------------------#
      //$value = "2=>(1,2)%3=>(1,2)%2=>(1,2)%3=>(1,2,12)";
      $s = explode('%',$value);
      $arr = array();foreach($s as $p){$a = explode('=>',$p);$arr[$a[0]][] = str_replace(array('(',')'),array('',''),$a[1]);}//End foreach
      $ka = array();foreach($arr as $k => $p){$ka[$k] = array_unique(explode(',',implode(',',$p)));$ka[$k] = implode(',',$ka[$k]);}//End foreach
      $arr = array();foreach($ka as $k => $p){$arr[] = $k.'=>('.$p.')';}//End foreach
      $value = implode('%',$arr);
      #-------------------------------------------------------------------#
      $arr['ids_as_sub_group'][] = "WHEN id = '$v' THEN '".$value."'" ;
    }//End if condition
    $arr['coa_ids'][] = "WHEN id = '$v' THEN '".setCommaSeparatedValueQnique($oldValues[$v]['coa_ids'],implode(',',$data['selectedData']))."'";
    $arr['group_ids'][] = $v;
  }//End foreach
  //print_r($arr);die();
  //--------------------------------------------------------------------//

  $query = "UPDATE $report_ac_group_table SET ";
  if(@$arr['ids_as_sub_group']){
    $query .= "ids_as_sub_group = (CASE ".implode(' ',$arr['ids_as_sub_group'])." END),";
  }//End if condition
  $query .= "coa_ids = (CASE ".implode(' ',$arr['coa_ids'])." END)  WHERE id IN (".implode(',',$arr['group_ids']).")";

  //echo $query;die();
  $res = dbQuery($query);
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successMsg'] = "Account(s) has been added into group(s) successfully";
  
  echo json_encode($res);

?>