<?php

$cont = $_GET['cont'];
$item = $_GET['item'];
$vari = $_GET['vari'];
$orig = $_GET['ori'];
$comp = $_GET['comp'];

$res = getRemainingSOListCross($cont,$item,$vari,$orig,$comp);
echo json_encode($res);




