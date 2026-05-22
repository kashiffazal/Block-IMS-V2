<?php
$res = array();
$res['status'] = true;
$res['data'] = getLotListByGodownWithQty($_GET['acid'],$_GET['godid'],$_GET['itemid'],$_GET['varid'],$_GET['orid'],$_GET['sellerid'],$_GET['sorid']);
echo json_encode($res);