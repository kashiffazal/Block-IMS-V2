<?php
  $id = $_GET['id'];
  $groupEXPAcRefIds = $_GET['groupEXPAcRefIds'];
  $res = getExpensesAcByGroup($id,$groupEXPAcRefIds);
  
  echo json_encode($res);
?>