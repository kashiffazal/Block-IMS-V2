<?php
  $res = dbQuery("
    SELECT 
    lqt.id,lqt.quantity_in,lqt.quantity_out,
    gd.godown_name,
    CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS lot_number,
    it.item_name,
    vr.variety_title AS variety_name,
    ori.origin AS origin_name,
    coa.ac_name,
    po.po_number,
    CONCAT(us.first_name,' ',us.last_name) AS inserted_by,
    lqt.inserted_date,
    lqt.inserted_time
    FROM $lot_quantity_table AS lqt
    INNER JOIN $lot_list_table AS lt ON lqt.lot_ref_id = lt.id
    INNER JOIN $list_godown_table AS gd ON lqt.godown_ref_id = gd.id
    INNER JOIN $list_item_table AS it ON lqt.item_ref_id = it.id
    INNER JOIN $list_variety_table AS vr ON lqt.variety_ref_id = vr.id
    INNER JOIN $list_origin_table AS ori ON lqt.origin_ref_id = ori.id
    INNER JOIN $coa_table AS coa ON lqt.ac_ref_id = coa.id
    INNER JOIN $po_table AS po ON lqt.po_ref_id = po.id
    INNER JOIN $users_table AS us ON lqt.inserted_by = us.id
    WHERE lqt.status = 'adjustment' AND lqt.id = '$value'
  ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
  $res['data'] = $res['data'][0];
  echo json_encode($res);

?>