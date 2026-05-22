<?php
$res = dbQuery("
  SELECT
  coa_table.id,
  coa_table.ac_name,
  coa_table.ac_abbr,
  coa_account_type.type
  FROM $coa_table AS coa_table

  INNER JOIN $coa_account_type_table AS coa_account_type
  ON coa_table.ac_type_ref_id = coa_account_type.id

  WHERE ac_category_ref_id = '4'

  ORDER BY id");
echo json_encode($res);
