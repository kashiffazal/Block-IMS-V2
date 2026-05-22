<?php
$res = dbQuery("
  SELECT
  gj_log_table.id,gj_log_table.voucher_no,gj_log_table.fixed_brokery_entry,partial_brokery_entry,
  gje_table.*,
  coa_table.ac_name
  FROM $gj_log_table AS gj_log_table
  LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
  LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
  WHERE gj_log_table.por_ref_id = '$value'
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

// function getGJEntries($paramsQuery = false){
//    global $gj_log_table;
//    global $gj_entries_table;
//    global $coa_table;
//    #$paramsQuery like 'por-123%sor-45%etc-etc...';
//    $query = "
//       SELECT
//       gj_log_table.id,gj_log_table.voucher_no,
//       gje_table.*,
//       coa_table.ac_name
//       FROM $gj_log_table AS gj_log_table
//       LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
//       LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
//    ";
//    if($paramsQuery){
//       $paramsQuery = str_replace('por','por_ref_id',$paramsQuery);
//       $paramsQuery = str_replace('sor','sor_ref_id',$paramsQuery);

//       $qrArr = array();
//       foreach(explode('%',$paramsQuery) as $vl){
//          $vl = explode('=',$vl);
//          $vl[1] = "'".$vl[1]."'";
//          $vl = implode(' = ',$vl);
//          $qrArr[] = $vl;
//       }//End foreach
//       $query .= 'WHERE '.implode(' AND ',$qrArr);
//    }

   
//    return dbQuery($query);

// }//End Function


// $k = getGJEntries('por=33');
// print_r($k);

