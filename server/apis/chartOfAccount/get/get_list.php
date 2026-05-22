<?php
#if allow to show default Account as Sukri etc
$where = '';
if (@$_GET['allowDefaultAc'] === 'false') {$where = "WHERE COALESCE(coa_table.default_ac, '') != 'true'";}

$query = "
  SELECT
  coa_table.id,
  coa_table.ac_name,
  coa_table.ac_abbr,
  coa_table.op_balance_date,
  coa_table.op_balance_dr,
  coa_table.op_balance_cr,
  coa_table.default_ac,
  IFNULL(coa_table.group_ref_id,'') AS group_ref_id,
  IFNULL(coa_table.sub_group_ref_id,'') AS sub_group_ref_id,
  IFNULL(coa_table.ac_category_ref_id,'') AS ac_category_ref_id,
  coa_account_type.type,
  IFNULL(coa_group.group_name,'z0') AS group_name,
  IFNULL(coa_category.category,'z0') AS category_name
  FROM $coa_table AS coa_table

  INNER JOIN $coa_account_type_table AS coa_account_type ON coa_table.ac_type_ref_id = coa_account_type.id
  LEFT JOIN $coa_group_table AS coa_group ON coa_table.group_ref_id = coa_group.id
  LEFT JOIN $coa_account_category_table AS coa_category ON coa_table.ac_category_ref_id = coa_category.id
  $where
  ORDER BY id";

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

  $arr[] = $row;
  $i++;
} //End while loop

$res = array('status' => true, 'data' => array_reverse($arr), 'accountType' => getAccountType());
echo json_encode($res);
