<?php
#if allow to show default Account as Sukri etc
$where = '';
if (@$_GET['allowDefaultAc'] === 'false') {$where = "WHERE COALESCE(coa_table.default_ac, '') != 'true'";}

$query = "
  SELECT
  coa_table.id,
  coa_table.ac_name,
  coa_table.ac_abbr,
  coa_table.ac_type_ref_id,
  coa_table.op_balance_date,
  coa_table.op_balance_dr,
  coa_table.op_balance_cr,
  coa_table.default_ac,
  IFNULL(coa_table.group_ref_id,'') AS group_ref_id,
  IFNULL(coa_table.sub_group_ref_id,'') AS sub_group_ref_id,
  IFNULL(coa_table.ac_category_ref_id,'') AS ac_category_ref_id,
  IFNULL(coa_table.ac_category_ref_id_joint,'') AS ac_category_ref_id_joint,
  coa_table.description,
  coa_table.is_item_fields,
  coa_table.item_details_json,
  coa_table.lot_qty_table_ref_ids,
  coa_table.on_account_table_ref_id,
  coa_table.exp_cat_dropdown_ref_id,
  coa_table.insert_by_list,
  coa_table.inserted_date,
  coa_table.inserted_time,
  coa_table.inserted_by,
  IFNULL(coa_table.updated_date,'') AS updated_date,
  IFNULL(coa_table.updated_time,'') AS updated_time,
  IFNULL(coa_table.updated_by,'') AS updated_by,
  dp.name AS purchase_type_name,
  coa_table.purchase_type_ref_id,
  coa_account_type.type,
  IFNULL(coa_group.group_name,'z0') AS group_name,
  IFNULL(coa_category.category,'z0') AS category_name,

  ec.name AS exp_cat_name,

  user_ins.first_name AS inserted_by_first_name,
  user_ins.last_name AS inserted_by_last_name,

  IFNULL(user_upt.first_name,'') AS updated_by_first_name,
  IFNULL(user_upt.last_name,'') AS updated_by_last_name

  FROM $coa_table AS coa_table

  INNER JOIN $coa_account_type_table AS coa_account_type ON coa_table.ac_type_ref_id = coa_account_type.id
  LEFT JOIN $coa_group_table AS coa_group ON coa_table.group_ref_id = coa_group.id

  LEFT JOIN $dropdown_table AS dp ON coa_table.purchase_type_ref_id = dp.id
  LEFT JOIN $ex_cat_table AS ec ON coa_table.exp_cat_dropdown_ref_id = ec.id

  LEFT JOIN $coa_account_category_table AS coa_category ON coa_table.ac_category_ref_id = coa_category.id
  LEFT JOIN $users_table AS user_ins ON coa_table.inserted_by = user_ins.id
  LEFT JOIN $users_table AS user_upt ON coa_table.updated_by = user_upt.id

  $where

  ORDER BY id";

  // IFNULL(coa_sub_group.sub_group_name,'z0') AS sub_group_name,
  // LEFT JOIN $coa_sub_group_table AS coa_sub_group
  // ON coa_table.sub_group_ref_id = coa_sub_group.id

  //",array('dateFormat' => array('inserted_date,updated_date','M jS Y'));
$pdo_res = executePDO($query);


#Getting Sub-Group List ---------------------#
$subGroup = dbQuery("SELECT id,sub_group_name FROM $coa_sub_group_table");
$data = array();
foreach($subGroup['data'] as $key => $vl){$data[$vl['id']] = $vl;}
$subGroup = $data;
#--------------------------------------------#
// print_rp($subGroup);



$arr = array();
$i = 1;
while($row = $pdo_res['data']->fetch()) {
  $row['key'] = $i;

  if($row['sub_group_ref_id']){
    $row['sub_group_name'] = array();
    $subGroupId = explode(',',$row['sub_group_ref_id']);
    foreach($subGroupId as $sgk => $sgid){
      $row['sub_group_name'][] = trim($subGroup[$sgid]['sub_group_name']);
    }//End foreach
  }else{
    $row['sub_group_name'] = 'z0';
  }//End if condition

  $row['item_details'] = json_decode($row['item_details_json'], true);

  $row['ac_category_ref_id_joint_names'] = getJointCategoryNameByIds($row['ac_category_ref_id_joint']);
  $row['ac_category_ref_id_joint'] = $row['ac_category_ref_id_joint'] ? explode(',',$row['ac_category_ref_id_joint']) : array();

  $row['inserted_date'] = date('M jS Y', strtotime($row['inserted_date']));
  $row['updated_date'] = $row['updated_date'] ? date('M jS Y', strtotime($row['updated_date'])) : '';
  $arr[] = $row;
  $i++;
} //End while loop

$res = array('status' => true, 'data' => array_reverse($arr), 'accountType' => getAccountType());
// print_rp($res);
echo json_encode($res);
