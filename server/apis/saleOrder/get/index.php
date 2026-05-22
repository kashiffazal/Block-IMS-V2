<?php
$res = array();
$res['status'] = true;
//$res['data']['item'] = getItemList();
//$res['data']['origin'] = getOriginList();
$res['data']['company_count'] = geCompanyCount();
$res['data']['packing'] = gePackingList();
$res['data']['sub_group_list'] = getCOASubGroup();

#Getting Data from COA for different list
$COAData = getCOAByCatId('2,3','id,ac_name,is_item_fields');
$res['data']['buyer'] = $COAData['2'];
$res['data']['broker'] = $COAData['3'];

$res['data']['contract'] = getContractSO();

#Getting Data from Dropdown Table for various list
$dropdownData = getDropdownByListName('term,brokery_rate,on_account');
$res['data']['term'] = $dropdownData['term'];
$res['data']['brokery_type'] = $dropdownData['brokery_rate'];
$res['data']['on_account'] = $dropdownData['on_account'];

$res['data']['so_number'] = getNewSONumber();

#if has id then get data
if (@$value) {
    $col = "id,so_number,user_br_ref_id,so_date,ac_ref_id,item_ref_id,variety_ref_id,origin_ref_id,buyer_ref_id,seller_as_company_ref_id,branch_ref_id,quantity,
            brokery_details_json AS brokery_details,on_acc_buyer_reduce_json,
            selling_price,bags,term_ref_id,term_days,term_date,packing_ref_id,remarks,
            delivery_details_json AS delivery_details,allowPartialBrokery,
            allowSukri,sukriType,sukriRatio,sukriFixed";
    $data = dbQuery("SELECT $col FROM $so_table WHERE id = '$value'")['data'][0];
    $data['seller_as_company_ref_id'] = $data['seller_as_company_ref_id'].'=>'.$data['branch_ref_id'];
    //print_r($data);
    $res['formValues'] = $data;
    unset($res['formValues']['key']);

    #If first partial has been received or not return true false
    $data = dbQuery("SELECT lot_quantity FROM $sor_table WHERE so_ref_id = '$value'");
    $deliveredQty = array();
    foreach($data['data'] as $value){$deliveredQty[] = array_sum(explode(',',$value['lot_quantity']));}//End foreach
    #To disable Next or Update btn after check quantity (If quantity is less then received quantity in POR)
    $res['data']['sor_delv_qty'] = array_sum($deliveredQty);
    #To disable fields if POR exits
    $res['data']['partialReceived'] = $res['data']['sor_delv_qty'] > 0 ? true : false;



    $not_json = true;
    $value = $res['formValues']['ac_ref_id'];
    $_GET['acid'] = $value;
    $_GET['itemid'] = $res['formValues']['item_ref_id'];
    $_GET['vrid'] = $res['formValues']['variety_ref_id'];
    $_GET['orid'] = $res['formValues']['origin_ref_id'];
    $_GET['coid'] = $res['formValues']['seller_as_company_ref_id'];
    $_GET['brid'] = $res['formValues']['branch_ref_id'];

    
    include './saleOrder/get/getItemByContract.php';
    $res['data']['item_list_by_contract'] = $item_data;

    include './saleOrder/get/getVarietyByItem.php';
    $res['data']['variety_list_by_item'] = $var_data;

    include './saleOrder/get/getOriginByVariety.php';
    $res['data']['origin_list_by_item'] = $origin_data;

    include './saleOrder/get/getCompanyByOribin.php';
    $res['data']['company_list_by_item'] = $company_data;

    $so_ref_id = $res['formValues']['id'];
    $so_buyer_reduce_json = $res['formValues']['on_acc_buyer_reduce_json'];
    include './saleOrder/get/getOnAccountByCompany.php';
    $res['data']['onAcc_list_by_item'] = $onAcc_data;

    //print_r($onAcc_data);





} //End if condition

echo json_encode($res);
