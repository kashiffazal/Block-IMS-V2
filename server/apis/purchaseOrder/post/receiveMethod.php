<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
$data = $_POST;
unset($data['seller_name']);
unset($data['buyer_name']);
$res = array();
if ($data['delivery_details']) {
   $delivery_details = multiFieldsJsonSeparate($data['delivery_details'], 'delivery_date');
   $data['delivery_details_json'] = $delivery_details['json'];
   $data['delivery_date'] = $delivery_details['delivery_date'];
   $data['delivery_from'] = $delivery_details['delivery_from'];
   $data['delivery_quantity'] = $delivery_details['delivery_quantity'];
   //Setting Nested
   $data['delivery_date_nested'] = @$delivery_details['nested']['delivery_date_nes'];
   $data['delivery_from_nested'] = @$delivery_details['nested']['delivery_from_nes'];
   $data['delivery_quantity_nested'] = @$delivery_details['nested']['delivery_quantity_nes'];
   unset($data['delivery_details']);
   $res = dbQuery('post', $data, $po_table);
} //End if condition

echo json_encode($res);


?>