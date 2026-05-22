<?php
  #Fetch from COA 
  $query = "
    SELECT coa.id,coa.ac_name,coa.ac_abbr,coa.phone_number,coa.email,coa.address,coa.sub_group_ref_id,coa.description,
    ct.id AS company_ref_id,IFNULL(ct.company_name,'-') AS company_name 
    FROM $coa_table AS coa   
    LEFT JOIN $companies_table ct  
    ON coa.company_ref_id = ct.id
    WHERE coa.ac_category_ref_id = '6'
  ";
  $pdo_res = executePDO($query);
  $i = 1;
  $arr = array();
  while($row = $pdo_res['data']->fetch()){
    $row['key'] = $i;
    $row['sub_group_ref_id'] = explode(',',$row['sub_group_ref_id']);
    $i++;
    $arr[] = $row;
  }//End while loop  
  echo json_encode(array('status' => true, 'data' => array_reverse($arr)));
?>