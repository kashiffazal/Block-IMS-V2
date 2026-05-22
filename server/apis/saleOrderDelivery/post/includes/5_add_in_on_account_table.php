<?php
#If on account is on in app default setting then one of there two variable could be post
if (@$supVar['on_account_qty']) {
   $on_account_qty = json_decode($supVar['on_account_qty'],true);
   $onAccountTableRefId = explode(',',@$supVar['on_account_table_ref_id']);
   foreach($on_account_qty as $key => $vl){
      $temp = array(
         'id' => @$onAccountTableRefId[$key],
         'so_ref_id' => $data['so_ref_id'],
         'sor_ref_id' => @$sor_ref_id,
         'company_ref_id' => $supVar['seller_as_company_ref_id'],
         'branch_ref_id' => $supVar['branch_ref_id'],
         'on_account_ref_id' => $vl['on_account_ref_id'],
         'item_ref_id' => $item_ref_id[0],
         'variety_ref_id' => $variety_ref_id[0],
         'origin_ref_id' => $origin_ref_id[0],
         'godown_ref_id' => @$data['godown_ref_id'],
         'ac_ref_id' => $supVar['ac_ref_id'],
         'qty_out' => $vl['qty_out'],
         'status' => 'delivered'
      );//End foreach
      $res = dbQuery('post', $temp, $po_so_on_account_table);
   }//End foreach

} //End if condition

