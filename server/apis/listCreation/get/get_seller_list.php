<?php
  #Fetch from COA
  $query = "SELECT id,ac_name,ac_abbr,phone_number,email,address,sub_group_ref_id,description,ac_category_ref_id_joint FROM $coa_table WHERE ac_category_ref_id = '1'";
  $pdo_res = executePDO($query);
  $i = 1;
  $arr = array();
  while($row = $pdo_res['data']->fetch()){
    $row['key'] = $i;
    $row['ac_category_ref_id_joint_names'] = getJointCategoryNameByIds($row['ac_category_ref_id_joint']);
    $row['ac_category_ref_id_joint'] = $row['ac_category_ref_id_joint'] ? explode(',',$row['ac_category_ref_id_joint']) : array();
    $row['sub_group_ref_id'] = explode(',',$row['sub_group_ref_id']);
    $i++;
    $arr[] = $row;
  }//End while loop  
  echo json_encode(array('status' => true, 'data' => array_reverse($arr)));
?>