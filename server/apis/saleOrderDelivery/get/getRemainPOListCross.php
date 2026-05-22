<?php

$cont = $_GET['cont'];
$item = $_GET['item'];
$vari = $_GET['vari'];
$orig = $_GET['ori'];
$comp = $_GET['comp'];
$bran = @$_GET['bran'];

$res = getRemainingPOListCross($cont,$item,$vari,$orig,$comp,$bran);
echo json_encode($res);