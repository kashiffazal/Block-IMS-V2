<?php
$res = array();
$res['status'] = true;
$res['data']['item'] = getItemList();
$res['data']['brand'] = getBrandList();
#Getting Data from COA for different list
$COAData = getCOAByCatId('1,4', 'id,ac_name');
//print_r($data);die();
$res['data']['contract'] = $COAData['4'];
$res['data']['seller'] = array_merge(array(array('id' => $cash_ref_id, 'ac_name' => 'Cash')), $COAData['1']);

$res['data']['po_number'] = getNewPONumber();

#if has id then get data
if (@$value) {
    $col = "id,po_number,po_date,ac_ref_id,seller_ref_id,remarks,item_ref_id,multi_item_json AS multi_item";
    $data = dbQuery("SELECT $col FROM $po_table WHERE id = '$value'");
    $data = $data['data'][0];

    #Creating list accordint to selected item(s)
    $item = explode(',', $data['item_ref_id']);
    foreach ($item as $k => $v) {
        $data['variety_list'][$k + 1] = getVarietyList($v);
        $data['model_list'][$k + 1] = getModelList($v);
    } //End foreach

    #Get id from POR table to update -------------------#
    $porId = dbQuery("SELECT id FROM $por_table WHERE po_ref_id = '" . $data['id'] . "'");
    $data['porId'] = @$porId['data'][0]['id'];
    #----------------------------------------------------------#

    #Get ids from lot quantity table to update -------------------#
    $lotQuantityIds = dbQuery("SELECT id FROM $lot_quantity_table WHERE po_ref_id = '" . $data['id'] . "'");
    $lotQtyId = array();
    foreach ($lotQuantityIds['data'] as $vl) {$lotQtyId[] = $vl['id'];} //End foreach
    $data['lotQtyIds'] = implode(',', $lotQtyId);

    #Get id from PO amount table to update -------------------#
    $poAmIds = dbQuery("SELECT id FROM $po_so_amount_table WHERE po_ref_id = '" . $data['id'] . "'");
    $poAmountId = array();
    foreach ($poAmIds['data'] as $vl) {$poAmountId[] = $vl['id'];} //End foreach
    $data['poAmountId'] = implode(',', $poAmountId);
    
    #Get id from GJ table to update -------------------#
    $gjId = dbQuery("SELECT id FROM $gj_log_table WHERE po_ref_id = '" . $data['id'] . "'");
    $data['gjId'] = @$gjId['data'][0]['id'];
    #----------------------------------------------------------#

    $res['formValues'] = $data;
    unset($res['formValues']['key']);
    unset($res['item_ref_id']['key']);
} //End if condition

echo json_encode($res);
