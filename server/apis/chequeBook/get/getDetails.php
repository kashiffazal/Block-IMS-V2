<?php
   $res = dbQuery("
      SELECT
      ch_table.*,
      coa_re_table.ac_name AS cheque_from_name,
      coa_to_table.ac_name AS cheque_to_name,
      dl_table.name AS received_against,
			dlp_table.name AS pay_against,
			gb_table.bank_title AS bank_name,

      user_table1.first_name AS inserted_by_first_name,
      user_table1.last_name AS inserted_by_last_name,
    
      IFNULL(user_table2.first_name,'') AS updated_by_first_name,
      IFNULL(user_table2.last_name,'') AS updated_by_last_name
    
      FROM $ch_table AS ch_table
      LEFT JOIN $dropdown_table AS dl_table ON ch_table.received_against = dl_table.id
      LEFT JOIN $dropdown_table AS dlp_table ON ch_table.pay_against = dlp_table.id
      LEFT JOIN $list_general_bank_table AS gb_table ON ch_table.cheque_bank_ref_id = gb_table.id
			LEFT JOIN $coa_table AS coa_re_table ON ch_table.cheque_from_ref_id = coa_re_table.id
      LEFT JOIN $coa_table AS coa_to_table ON ch_table.cheque_to_ref_id = coa_to_table.id

      LEFT JOIN $users_table AS user_table1 ON ch_table.inserted_by = user_table1.id
      LEFT JOIN $users_table AS user_table2 ON ch_table.updated_by = user_table2.id

      WHERE ch_table.id  = '$value'
	",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));

   //print_r($res);
  $res['data'] = $res['data'][0];
  $res['data']['amount'] = addDefaultDecimal($res['data']['amount'],true);
  $res['data']['received_against_json'] = getSOIMNumberCHMultiFieldJSON($res['data']['received_against_json'],$res['data']['received_against']);
  $res['data']['pay_against_json'] = getPOIMNumberCHMultiFieldJSON($res['data']['pay_against_json'],$res['data']['pay_against']);
  $res['data']['pay_against_amount'] = addDefaultDecimalCommaSeparatedAmounts($res['data']['pay_against_amount']);  
  

  echo json_encode($res);
?>