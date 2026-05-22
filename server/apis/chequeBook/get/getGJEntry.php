<?php
$res = dbQuery("
  SELECT
  gj_log_table.id,gj_log_table.voucher_no,
  gje_table.*,
  coa_table.ac_name
  FROM $gj_log_table AS gj_log_table
  LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
  LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
  WHERE gj_log_table.ch_ref_id = '$value'
");
$gjData = gjDecimal(@$res['data'],true);
$res['data'] = array();
$res['data']['data'] = @$gjData['data'];
$res['data']['total'] = @$gjData['total'];
echo json_encode($res);