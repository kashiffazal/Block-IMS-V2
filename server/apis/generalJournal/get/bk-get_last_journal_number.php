<?php
  //Insert main main entry ref data
  $res = array('status' => true);
  $res['data'] = array('gj_ref_no' => getNewGJNumber(),'voucher_no' => getNewVoucherNumber(),'company_list' => $_SESSION['userCompanyList']);
  // $res['data']['years'] = editRefYears();
  $res['data']['coa_list'] = getCOAList();
  echo json_encode($res);
?>