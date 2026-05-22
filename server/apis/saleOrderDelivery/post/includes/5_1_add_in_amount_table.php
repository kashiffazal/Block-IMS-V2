<?php
#If on account is on in app default setting then one of there two variable could be post
$temp = array(
   'id' => @$supVar['soAmountId'],
   'gj_log_ref_id' =>  $gjId,
   'gj_entry_all_debit_ref_ids' => $gjAllDebit,
   'gj_entry_all_credit_ref_ids' => $gjAllCredit,
   'gj_entry_desc_ref_id' =>  $gjDescId,
   'tr_date' => $data['sor_date'],
   'so_ref_id' => $data['so_ref_id'],
   'sor_ref_id' => @$sor_ref_id,
   'company_ref_id' => $supVar['seller_as_company_ref_id'],
   'branch_ref_id' => $supVar['branch_ref_id'],
   'buyer_ref_id' => $supVar['buyer_ref_id'],
   'item_ref_id' => $item_ref_id[0],
   'variety_ref_id' => $variety_ref_id[0],
   'origin_ref_id' => $origin_ref_id[0],
   'ac_ref_id' => $supVar['ac_ref_id'],
   'amount_out' => $supVar['amount']
);//End foreach
$res = dbQuery('post', $temp, $po_so_amount_table);