<?php
  if($value === 'po' OR $value === 'so'){
    if($value === 'po'){$data = dbQuery("SELECT id AS value,po_number AS label FROM $po_table WHERE status != 'deleted' AND status != 'pending'")['data'];}//End if condition
    if($value === 'so'){$data = dbQuery("SELECT id AS value,so_number AS label FROM $so_table WHERE status != 'deleted' AND status != 'pending'")['data'];}//End if condition
  }else if($value === '8'){
    $data = dbQuery("SELECT id AS value,ac_name AS label FROM $coa_table WHERE ac_category_ref_id = '8' OR COALESCE(ac_category_ref_id,'') = ''")['data'];
  }else{
    $data = getCOAByCatId($value,'id AS value,ac_name AS label')[$value];
  }//End if condition
 
  $res = array('status' => true, 'data' => $data);
  echo json_encode($res);
?>