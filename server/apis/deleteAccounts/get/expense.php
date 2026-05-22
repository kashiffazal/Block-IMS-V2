<?php

  $ids = $_GET['ids'];
  if(!$ids){die();}
  
  $tables = array(
    array($ex_table,'id'),
    array($gj_log_table,'ex_ref_id'),
    array($gj_entries_table,'ex_ref_id')
  );  

  $res = array();
  foreach(explode(',',$ids) as $id){
    foreach($tables  as $k => $v){
      $res[$id][] = dbQuery("DELETE FROM $v[0] WHERE $v[1] = '$id'");
    }//End foreach  
  }//End foreach
  print_rp($res);

?>