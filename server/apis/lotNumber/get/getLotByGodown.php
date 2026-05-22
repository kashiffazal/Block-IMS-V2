<?php
$res = array();
$res['status'] = true;
$res['data'] = getLotListByGodown($value);
echo json_encode($res);
