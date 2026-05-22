<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
checkExistsDataInDB($list_item_table, array(array('item_name', trim($_POST['item_name']))), 'Item already exists.', 'Info', $_POST['id']);
$res = dbQuery('post', $_POST, $list_item_table);
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
if (@$_POST['id']) {
    $res['successMsg'] = "Item has been updated successfully";
} else {
    $res['successMsg'] = "Item has been added successfully";
} //End if condition

echo json_encode($res);
