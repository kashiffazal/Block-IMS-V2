<?php
$res = array();
$res['status'] = true;
$res['data'] = getGodownList();
echo json_encode($res);
