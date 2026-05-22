<?php
$res = array();
$res['status'] = true;
$res['data']['item'] = getItemList();
$res['data']['origin'] = getOriginList();
$res['data']['buyer_as_company'] = $_SESSION['userCompanyList'];
$res['data']['packing'] = gePackingList();
$res['data']['sub_group_list'] = getCOASubGroup();
#Getting Data from COA for different list
$COAData = getCOAByCatId('1,2,3,4','id,ac_name,is_item_fields',true);
//print_r($data);die();
$res['data']['contract'] = $COAData['4'];
$res['data']['seller'] = $COAData['1'];
$res['data']['buyer'] = $COAData['2'];
$res['data']['broker'] = $COAData['3'];
#Getting Data from Dropdown Table for various list
$dropdownData = getDropdownByListName('term,brokery_rate,on_account');
//print_r($dropdownData);die();
$res['data']['term'] = $dropdownData['term'];
$res['data']['brokery_type'] = $dropdownData['brokery_rate'];
$res['data']['on_account'] = $dropdownData['on_account'];

$res['data']['po_number'] = getNewPONumber();

#if has id then get data
if (@$value) {
    $col = "id,po_number,user_br_ref_id,po_date,ac_ref_id,item_ref_id,variety_ref_id,origin_ref_id,seller_ref_id,buyer_as_company_ref_id,branch_ref_id,quantity,
            brokery_details_json AS brokery_details,on_account_details_json AS on_account_details,on_account_ref_id,is_multi_on_account,
            purchase_price,market_price,term_ref_id,term_days,term_date,packing_ref_id,remarks,
            delivery_details_json AS delivery_details,allowPartialBrokery,
            allowSukri,sukriType,sukriRatio,sukriFixed";
    $data = dbQuery("SELECT $col FROM $po_table WHERE id = '$value'")['data'][0];
    $data['buyer_as_company_ref_id'] = $data['buyer_as_company_ref_id'].'=>'.$data['branch_ref_id'];
    $res['formValues'] = $data;
    unset($res['formValues']['key']);

    #If first partial has been received or not return true false
    $data = dbQuery("SELECT lot_quantity FROM $por_table WHERE po_ref_id = '$value'");
    $receivedQty = array();
    foreach($data['data'] as $value){$receivedQty[] = array_sum(explode(',',$value['lot_quantity']));}//End foreach
    #To disable Next or Update btn after check quantity (If quantity is less then received quantity in POR)
    $res['data']['por_rec_qty'] = array_sum($receivedQty);
    #To disable fields if POR exits
    $res['data']['partialReceived'] = $res['data']['por_rec_qty'] > 0 ? true : false;
} //End if condition

echo json_encode($res);