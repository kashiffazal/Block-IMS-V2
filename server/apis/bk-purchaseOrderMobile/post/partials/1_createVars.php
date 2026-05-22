<?php
$data['po_date'] = date('d-m-Y', strtotime($data['po_date']));

unset($data['po_number_prifix']);
unset($data['po_number_edit_year']);
$data['status'] = 'received';
// $data['buyer_as_company_ref_id'] = '1';
$data['is_multi_on_account'] = 'false';

$item_details = multiFieldsJsonSeparate($data['multi_item']);
$data['multi_item_json'] = @$item_details['json'];
$data['item_ref_id'] = @$item_details['item_ref_id'];
$data['model_ref_id'] = @$item_details['model_ref_id'];
$data['variety_ref_id'] = @$item_details['variety_ref_id'];
$data['brand_ref_id'] = @$item_details['brand_ref_id'];
$data['purchase_price'] = @$item_details['purchase_price'];
$data['quantity'] = @$item_details['quantity'];
$data['item_desc'] = @$item_details['item_desc'];
unset($data['multi_item']);

$porId = @$data['porId'];
$lotQtyIds = @$data['lotQtyIds'];
$poAmountId = @$data['poAmountId'];
$gjId = @$data['gjId'];
unset($data['porId']);
unset($data['lotQtyIds']);
unset($data['poAmountId']);
unset($data['gjId']);
unset($data['variety_list']);
unset($data['model_list']);



$item = explode(',', $data['item_ref_id']);
$model = explode(',', $data['model_ref_id']);
$variety = explode(',', $data['variety_ref_id']);
$brand = explode(',', $data['brand_ref_id']);
$price = explode(',', $data['purchase_price']);
$quantity = explode(',', $data['quantity']);