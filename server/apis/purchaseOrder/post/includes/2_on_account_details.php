<?php
#If on account is on in app default setting then one of there two variable could be post
if (@$data['on_account_ref_id'] or @$data['on_account_details']) {
    if (@$data['on_account_details']) {
        $on_account_details = multiFieldsJsonSeparate($data['on_account_details']);
        $data['on_account_details_json'] = @$on_account_details['json'];
        $data['on_account_ref_id'] = @$on_account_details['on_account_of'];
        $data['on_account_type_ref_id'] = @$on_account_details['on_account_type'];
        $data['on_account_value'] = @$on_account_details['on_account_percent_or_amount'];
        $data['is_multi_on_account'] = 'true';
    } else {
        #If multi 'On Account Of' is false in app default setting
        $data['on_account_details_json'] = json_encode(array('on_account_type' => array('1'=>'10'),'on_account_percent_or_amount' => array('1' => $data['quantity']),'on_account_of' => array('1' => $data['on_account_ref_id'])));
        $data['on_account_type_ref_id'] = '10';
        //$data['on_account_ref_id'] = @$data['on_account_ref_id'];It's already set
        $data['on_account_value'] = @$data['quantity'];
        $data['is_multi_on_account'] = 'false';
    } //End if condition
    unset($data['on_account_details']);
} //End if condition