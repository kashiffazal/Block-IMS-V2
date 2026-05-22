<?php
   $exRes = dbQuery("
      SELECT
      ex_table.id,
      ex_table.tr_code,
      ex_table.ex_date,
      ex_table.paid_to_multi_ref_id,
      ex_table.paid_to_multi_amount,
      coa_pt_table.ac_name AS paid_to,
      po_table.po_number,
      im_table.im_number,
      CONCAT('LOT-',lot_table.lot_number,'-',gd_table.godown_abbr) AS lot_number,
      coa_pf_table.ac_name AS paid_from,
      ex_table.amount,
      ex_table.remarks,
      ex_table.inserted_date,
      ex_table.inserted_time,
      user_table1.first_name AS inserted_by_first_name,
      user_table1.last_name AS inserted_by_last_name,
      ex_table.updated_date,
      ex_table.updated_time,
      IFNULL(user_table2.first_name,'') AS updated_by_first_name,
      IFNULL(user_table2.last_name,'') AS updated_by_last_name
    
      FROM $ex_table AS ex_table
      LEFT JOIN $po_table AS po_table ON ex_table.ref_number_po = po_table.id
      LEFT JOIN $im_table AS im_table ON ex_table.ref_number_im = im_table.id
      LEFT JOIN $lot_list_table AS lot_table ON ex_table.ref_number_lot = lot_table.id
      LEFT JOIN $list_godown_table AS gd_table ON lot_table.godown_ref_id = gd_table.id
      LEFT JOIN $coa_table AS coa_pt_table ON ex_table.paid_to_ref_id = coa_pt_table.id
      LEFT JOIN $coa_table AS coa_pf_table ON ex_table.paid_from_ref_id = coa_pf_table.id

      LEFT JOIN $users_table AS user_table1 ON ex_table.inserted_by = user_table1.id
      LEFT JOIN $users_table AS user_table2 ON ex_table.updated_by = user_table2.id

      WHERE ex_table.id  = '$value'
   ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
   // print_rp($exRes);
   $exRes['data'] = $exRes['data'][0];
   $exRes['data']['amount'] = addDefaultDecimal($exRes['data']['amount'],true);

   $exRes['data']['ref_no'] = '-';
   if($exRes['data']['po_number']){$exRes['data']['ref_no'] = $exRes['data']['po_number'];}
   if($exRes['data']['im_number']){$exRes['data']['ref_no'] = $exRes['data']['im_number'];}
   if($exRes['data']['lot_number']){$exRes['data']['ref_no'] = $exRes['data']['lot_number'];}
   unset($exRes['data']['po_number'],$exRes['data']['im_number'],$exRes['data']['lot_number']);  
   if($exRes['data']['paid_to_multi_ref_id']){$exRes['data']['paid_to_multi'] = getCOANameByIds($exRes['data']['paid_to_multi_ref_id']);}
   echo json_encode($exRes);
?>