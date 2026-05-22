<?php
$res = dbQuery("
  SELECT
  gj_log_table.id,gj_log_table.voucher_no,gj_log_table.fixed_brokery_entry,partial_brokery_entry,
  gje_table.*,
  coa_table.ac_name
  FROM $gj_log_table AS gj_log_table
  LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
  LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
  WHERE gj_log_table.sor_ref_id = '$value'
");

$gjEntries = array('regularEntry' => array(), 'fixedBrokeryEntry' => array(), 'partialBrokeryEntry' => array());
foreach($res['data'] as $v){
  if($v['fixed_brokery_entry'] === 'true'){
    $gjEntries['fixedBrokeryEntry'][] = $v;
  }else if($v['partial_brokery_entry'] === 'true'){
    $gjEntries['partialBrokeryEntry'][] = $v;
  }else{
    $gjEntries['regularEntry'][] = $v;
  }//End if condition
}//End foreach

$gjEntries['regularEntry'] = gjDecimal($gjEntries['regularEntry'],true);
$gjEntries['fixedBrokeryEntry'] = gjDecimal($gjEntries['fixedBrokeryEntry'],true);
$gjEntries['partialBrokeryEntry'] = gjDecimal($gjEntries['partialBrokeryEntry'],true);

$res['data'] = $gjEntries;
// print_rp($res);
echo json_encode($res);