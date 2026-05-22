<?php
$res = dbQuery("
  SELECT
  gj_log_table.id,gj_log_table.voucher_no,
  gje_table.*,
  coa_table.ac_name
  FROM $gj_log_table AS gj_log_table
  LEFT JOIN $gj_entries_table AS gje_table ON gj_log_table.id = gje_table.gj_log_ref_id
  LEFT JOIN $coa_table AS coa_table ON gje_table.account_ref_id = coa_table.id
  WHERE po_ref_id = '$value'
");
$gjData = gjDecimal(@$res['data'],true);
$res['data'] = array();
$res['data']['data'] = @$gjData['data'];
$res['data']['total'] = @$gjData['total'];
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

