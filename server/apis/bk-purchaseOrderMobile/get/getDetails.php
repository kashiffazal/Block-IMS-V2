<?php
$poRes = dbQuery("
  SELECT
  po_table.*,
  coa_table1.ac_name,
  IFNULL(coa_table2.ac_name,'') AS seller,

  user_table1.first_name AS inserted_by_first_name,
  user_table1.last_name AS inserted_by_last_name,

  IFNULL(user_table2.first_name,'') AS updated_by_first_name,
  IFNULL(user_table2.last_name,'') AS updated_by_last_name

  FROM $po_table AS po_table
  LEFT JOIN $coa_table AS coa_table1 ON po_table.ac_ref_id = coa_table1.id
  LEFT JOIN $coa_table AS coa_table2 ON po_table.seller_ref_id = coa_table2.id

  LEFT JOIN $users_table AS user_table1 ON po_table.inserted_by = user_table1.id
  LEFT JOIN $users_table AS user_table2 ON po_table.updated_by = user_table2.id 

  WHERE po_table.id = '$value'
",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));

$poRes['data'] = $poRes['data'][0];
$poRes['data']['multi_item_json'] = getItemNameModelVarietyBrandMultiFieldJSON($poRes['data']['multi_item_json']);
if(!@$notReturn){#It's just for set include in 'apis\purchaseOrderReceive\get\index.php' file
  echo json_encode($poRes);
}//End if condition


