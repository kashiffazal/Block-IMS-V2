<?php
   $reRes = dbQuery("
      SELECT
      re_table.id,
      re_table.tr_code,
      re_table.re_date,
      coa_pt_table.ac_name AS received_in,
      coa_pf_table.ac_name AS received_from,
      re_table.received_against,
      re_table.received_against_json,
      re_table.pay_against,
      re_table.pay_against_json,
      re_table.amount,
      re_table.remarks,
      re_table.inserted_date,
      re_table.inserted_time,

      user_table1.first_name AS inserted_by_first_name,
      user_table1.last_name AS inserted_by_last_name,
    
      IFNULL(user_table2.first_name,'') AS updated_by_first_name,
      IFNULL(user_table2.last_name,'') AS updated_by_last_name
    
      FROM $re_table AS re_table
      LEFT JOIN $coa_table AS coa_pt_table ON re_table.received_in_ref_id = coa_pt_table.id
      LEFT JOIN $coa_table AS coa_pf_table ON re_table.received_from_ref_id = coa_pf_table.id

      LEFT JOIN $users_table AS user_table1 ON re_table.inserted_by = user_table1.id
      LEFT JOIN $users_table AS user_table2 ON re_table.updated_by = user_table2.id

      WHERE re_table.id  = '$value'
   ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
   $reRes['data'] = $reRes['data'][0];
   $reRes['data']['amount'] = addDefaultDecimal($reRes['data']['amount'],true);


   if($reRes['data']['received_against_json']){
      $data = json_decode($reRes['data']['received_against_json'],true);
      if($reRes['data']['received_against'] == '38'){
         $reRes['data']['received_against'] = 'SO';
         $d = dbQuery("SELECT id,so_number FROM $so_table WHERE id IN (".implode(',',$data['so_im_number']).")");
         $d = $d['data'];
         $so = array();
         foreach($d as $v){$so[$v['id']] = $v['so_number'];}//End foreach
         foreach($data['so_im_number'] as $k => $v){
            $data['so_im_number'][$k] = $so[$v];
            $data['amount_re'][$k] = addDefaultDecimal($data['amount_re'][$k],true);
         }//End foreach
      }//End if condition
      $reRes['data']['received_against_json'] = $data;
   }//End if condition
   
   if($reRes['data']['pay_against_json']){
      $data = json_decode($reRes['data']['pay_against_json'],true);
      if($reRes['data']['pay_against'] == '11'){
         $reRes['data']['pay_against'] = 'PO';
         $d = dbQuery("SELECT id,po_number FROM $po_table WHERE id IN (".implode(',',$data['po_im_number']).")");
         $d = $d['data'];
         $po = array();
         foreach($d as $v){$po[$v['id']] = $v['po_number'];}//End foreach
         foreach($data['po_im_number'] as $k => $v){
            $data['po_im_number'][$k] = $po[$v];
            $data['amount_py'][$k] = addDefaultDecimal($data['amount_py'][$k],true);
         }//End foreach
      }//End if condition
      $reRes['data']['pay_against_json'] = $data;
   }//End if condition



   echo json_encode($reRes);
?>