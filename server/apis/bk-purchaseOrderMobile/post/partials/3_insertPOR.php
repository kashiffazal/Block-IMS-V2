<?php
  $supVar = $data;
  $data = array();
  $data['id'] = $porId;
  $data['po_ref_id'] = $insertedIdPO;
  $data['por_date'] = $supVar['po_date'];
  $data['receiving_mode'] = 'by_godown';
  $data['godown_ref_id'] = '1';
  $data['lot_ref_id'] = '1';
  $data['lot_quantity'] = $supVar['quantity'];
  $res = dbQuery('post', $data, $por_table);
  $insertedIdPOR = $res['id'];
?>