<?php

if (@$data['lot_details'] AND @$data['lot_details'] !== '{}') {
    $lot_details = multiFieldsJsonSeparate(@$data['lot_details']);
    $data['lot_details_json'] = @$lot_details['json'];
    $data['lot_ref_id'] = @$lot_details['lot_ref_id'];
    $data['lot_quantity'] = @$lot_details['quantity'];
    unset($data['lot_details']);
    if(!$data['lot_quantity']){
        echo json_encode(array('status' => false, 'errorMsg' => 'Quantity is required'));
        die();
    }//En dif condition
} //End if condition
