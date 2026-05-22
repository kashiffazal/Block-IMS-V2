<?php

   $formTransType = $_GET['formTransType'];
   $groupStatus = @$_GET['groupStatus'];

   $res = getExpenseListByFormTransType($formTransType,$groupStatus);

   //@ Get Default and User Settings
   $res['appDefaultAndUserSetting'] = $_SESSION['settings'];

   echo json_encode($res);
?>