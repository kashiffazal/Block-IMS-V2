<?php
$soRes = dbQuery("
  SELECT
  so_table.*,
  coa_table1.ac_name,
  IFNULL(coa_table2.company_name,'') AS company_name,
  IFNULL(bra_table.branch,'') AS branch,
  IFNULL(com_table.ac_name,'') AS buyer,
  item_table.item_name AS item,
  IFNULL(variety_table.variety_abbr,'') AS variety,
  IFNULL(origin_table.origin,'') AS origin,

  user_table1.first_name AS inserted_by_first_name,
  user_table1.last_name AS inserted_by_last_name,

  IFNULL(user_table2.first_name,'') AS updated_by_first_name,
  IFNULL(user_table2.last_name,'') AS updated_by_last_name

  FROM $so_table AS so_table
  LEFT JOIN $coa_table AS coa_table1 ON so_table.ac_ref_id = coa_table1.id
  LEFT JOIN $coa_table AS com_table ON so_table.buyer_ref_id = com_table.id
  LEFT JOIN $companies_table AS coa_table2 ON so_table.seller_as_company_ref_id = coa_table2.id
  LEFT JOIN $branches_table AS bra_table ON so_table.branch_ref_id = bra_table.id
  LEFT JOIN $list_item_table AS item_table ON so_table.item_ref_id = item_table.id
  LEFT JOIN $list_variety_table AS variety_table ON so_table.variety_ref_id = variety_table.id
  LEFT JOIN $list_origin_table AS origin_table ON so_table.origin_ref_id = origin_table.id

  LEFT JOIN $users_table AS user_table1 ON so_table.inserted_by = user_table1.id
  LEFT JOIN $users_table AS user_table2 ON so_table.updated_by = user_table2.id 

  WHERE so_table.id = '$value'
",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
//print_r($soRes);
$data = $soRes['data'][0];
$data['brokery_details_json'] = getBrokerNameAndTypeMultiFieldJSON($data['brokery_details_json']);
$data['on_acc_buyer_reduce_json'] = getOnAccountReduceNameAndTypeFromJSON($data['on_acc_buyer_reduce_json']);
$data['delivery_details_json'] = getDeliveryMethidNameMultiFieldJSON($data['delivery_details_json']);


$data['term_type'] = getDropdownNameById($data['term_ref_id']);
$data['packing'] = gePackingById($data['packing_ref_id']);

#When miltiOnAccountOf is false in default setting
// if($data['on_account_of']){
//   $br = dbQuery("SELECT ac_name FROM $coa_table WHERE id = '".$data['on_account_of']."'");
//   $data['on_account_of'] = $br['data'][0]['ac_name'];
// }//End if condition

$soRes['data'] = $data;

if(!@$notReturn){#It's just for set include in 'apis\saleOrderDelivery\get\index.php' file
  echo json_encode($soRes);
}//End if condition

