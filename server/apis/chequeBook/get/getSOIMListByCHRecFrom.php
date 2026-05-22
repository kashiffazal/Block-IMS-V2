<?php

  $res = array('status' => true);
  #Getting Data from Dropdown Table for various list
  $dropdownData = getDropdownByListName('ch_pay_against_ref');
  $res['data']['rec_against_ref_list'] = $dropdownData['ch_pay_against_ref'];
  $soimData = getRemainSOList(@$_GET['buyerId'],@$_GET['recIds'],$_SESSION['dst']['form']['re']['allowReceiptByRefOnTerm']);//Paid to id (As Seller)
  if($_SESSION['dst']['form']['re']['allowSOAmount']){
    $soimData = getRemainBalanceSOPOList($soimData,'so');
  }//End if condition
  //echo "<pre>";print_r($soimData);echo "</pre>";
  $res['data']['so_number_list'] = $soimData['so'];
  $res['data']['im_s_number_list'] = $soimData['im'];

  echo json_encode($res);

?>