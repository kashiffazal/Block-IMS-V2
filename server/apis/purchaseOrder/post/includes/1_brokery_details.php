<?php
if (@$data['brokery_details']) {
    $brokery_details = multiFieldsJsonSeparate($data['brokery_details']);
    $data['brokery_details_json'] = @$brokery_details['json'];
    $data['broker_ref_id'] = @$brokery_details['broker_ref_id'];
    $data['broker_type_ref_id'] = @$brokery_details['brokery_type_ref_id'];
    $data['brokery_value'] = @$brokery_details['brokery'];
} //End if condition
unset($data['brokery_details']);
