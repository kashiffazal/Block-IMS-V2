<?php
  // echo $_GET['brId'];
  // echo $_GET['prefix'];
  
  if($_GET['prefix'] === 'PO'){
    $trCode = getNewPONumber($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'SO'){
    $trCode = getNewSONumber($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'PY'){
    $trCode = getNewPYTrCode($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'RE'){
    $trCode = getNewRETrCode($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'CH'){
    $trCode = getNewCHTrCode($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'EX'){
    $trCode = getNewEXTrCode($_GET['brId']);
  }//End if condition
  if($_GET['prefix'] === 'GJ'){
    $trCode = getNewGJNumber($_GET['brId']);
  }//End if condition
 
  $res = array('status' => true, 'data' => $trCode);
  // print_rp($res);
  echo json_encode($res);
?>