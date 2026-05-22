<?php
   $pyRes = dbQuery("
      SELECT
      py_table.id,
      py_table.tr_code,
      py_table.py_date,
      coa_pt_table.ac_name AS paid_to,
      po_table.po_number,
      coa_pf_table.ac_name AS paid_from,
      py_table.amount,
      py_table.remarks,
      py_table.inserted_date,
      py_table.inserted_time,
      
      user_table1.first_name AS inserted_by_first_name,
      user_table1.last_name AS inserted_by_last_name,
    
      IFNULL(user_table2.first_name,'') AS updated_by_first_name,
      IFNULL(user_table2.last_name,'') AS updated_by_last_name
    
      FROM $py_table AS py_table
      LEFT JOIN $po_table AS po_table ON py_table.ref_number_po = po_table.id
      LEFT JOIN $coa_table AS coa_pt_table ON py_table.paid_to_ref_id = coa_pt_table.id
      LEFT JOIN $coa_table AS coa_pf_table ON py_table.paid_from_ref_id = coa_pf_table.id

      LEFT JOIN $users_table AS user_table1 ON py_table.inserted_by = user_table1.id
      LEFT JOIN $users_table AS user_table2 ON py_table.updated_by = user_table2.id

      WHERE py_table.id  = '$value'
   ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
   $pyRes['data'] = $pyRes['data'][0];
   $pyRes['data']['amount'] = addDefaultDecimal($pyRes['data']['amount'],true);
   echo json_encode($pyRes);
?>