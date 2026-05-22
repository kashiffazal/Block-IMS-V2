<?php
  
  $res = array('status' => true);
  #Getting Data from Dropdown Table for various list
  $dropdownData = getDropdownByListName('py_ref_list');
  $res['data']['pay_against_ref_list'] = $dropdownData['py_ref_list'];
  $poimData = getRemainPOList(@$_GET['sellerId'],@$_GET['payIds'],$_SESSION['dst']['form']['py']['allowPaymentByRefOnTerm']);//Paid to id (As Seller)
  if($_SESSION['dst']['form']['py']['allowPOAmount']){
    $poimData = getRemainBalanceSOPOList($poimData,'po');
  }//End if condition
  //echo "<pre>";print_r($poimData);echo "</pre>";
  $res['data']['po_number_list'] = $poimData['po'];
  $res['data']['im_p_number_list'] = $poimData['im'];

  echo json_encode($res);

?>