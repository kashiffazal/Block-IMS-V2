<?php
    $query = "
      SELECT
      ch_table.id,
      ch_table.tr_date,
      ch_table.tr_code,
      ch_table.cheque_from_ref_id,
      coa_re_table.ac_name AS ch_from,
      ch_table.amount,
      ch_table.cheque_to_ref_id,
      ch_table.received_against,
      ch_table.received_against_amount AS ram,
      ch_table.received_against_so_im_number,
      ch_table.pay_against,
      ch_table.pay_against_amount AS pam,
      ch_table.pay_against_po_im_number,
      ch_table.posted_date,
      ch_table.return_date,
      coa_py_table.ac_name AS ch_to,
      ch_table.status,
      ch_table.remarks
      
      FROM $ch_table AS ch_table
      LEFT JOIN $coa_table AS coa_re_table ON ch_table.cheque_from_ref_id = coa_re_table.id
      LEFT JOIN $coa_table AS coa_py_table ON ch_table.cheque_to_ref_id = coa_py_table.id

      WHERE ".setTransactionYearForLog(false,'ch_table.tr_date',array('ch_table.status','pending'))."


      ORDER BY ch_table.status ASC , ch_table.id ASC  
";

//Status Array
$stArray = array(
  'pending' => array('name' => 'Pending', 'icon' => 'las la-money-check', 'color' => '', 'data' => array()),
  'posted' => array('name' => 'Posted', 'icon' => 'las la-money-bill', 'color' => '', 'data' => array()),
  'returned' => array('name' => 'Returned', 'icon' => 'las la-backspace', 'color' => '', 'data' => array())
);

$pdo_res = executePDO($query);
while($row = $pdo_res['data']->fetch()){
  $row['key'] = (sizeof($stArray[$row['status']]['data'])+1);
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  $row['ch_to'] = $row['ch_to'] ? $row['ch_to'] : '-';
  $row['posted_date'] = $row['posted_date'] ? $row['posted_date'] : '';
  $row['return_date'] = $row['return_date'] ? $row['return_date'] : '';
  $row['ram_simple'] = $row['ram'];
  $row['ram'] = addDefaultDecimalCommaSeparatedAmounts($row['ram'],' + ');

  //$row['amount'] = $row['received_against_amount'] ? ($row['amount'].' = ('.str_replace(',',' + ',$row['received_against_amount']).')') : $row['amount'];
  //unset($row['received_against_amount']);
  $stArray[$row['status']]['data'][] = $row;
}//End while loop

#Reverse sort List on every status
foreach($stArray as $k => $v){$stArray[$k]['data'] = array_reverse($stArray[$k]['data']);}//End foreach

$res = array('status' => true, 'data' => $stArray);

//@ Get Default and User Settings
$res['appDefaultAndUserSetting'] = $_SESSION['settings'];

echo json_encode($res);

?>