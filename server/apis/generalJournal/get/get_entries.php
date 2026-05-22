<?php
  $id = $_GET['id'];
  $res = dbQuery("
    SELECT gjet.*, coat.ac_name,
    gjt.updated_date,
    gjt.updated_time,
    IFNULL(user_upt.first_name,'') AS updated_by_first_name,
    IFNULL(user_upt.last_name,'') AS updated_by_last_name

    FROM $gj_entries_table AS gjet 
    LEFT JOIN $coa_table AS coat ON gjet.account_ref_id = coat.id

    LEFT JOIN $gj_log_table AS gjt ON gjet.gj_log_ref_id = gjt.id
    LEFT JOIN $users_table AS user_upt ON gjt.updated_by = user_upt.id 

    WHERE gj_log_ref_id = '$id'
  ",array('dateFormat' => array('updated_date','M jS Y')));
  $gjData = gjDecimal(@$res['data'],true);
  $res['data'] = array();
  $res['data']['data'] = @$gjData['data'];
  $res['data']['total'] = @$gjData['total'];
  echo json_encode($res);
?>