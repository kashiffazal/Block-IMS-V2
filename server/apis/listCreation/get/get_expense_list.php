<?php
  
  $data = dbQuery("
    SELECT coa.id,coa.ac_name,coa.ac_abbr,coa.description,
    dt.id AS exp_cat_dropdown_ref_id,dt.name 
    FROM $coa_table AS coa   
    INNER JOIN $ex_cat_table dt  
    ON coa.exp_cat_dropdown_ref_id = dt.id
    WHERE coa.ac_category_ref_id = '7'
  ",array('reverse' => true));

  echo json_encode($data);
?>