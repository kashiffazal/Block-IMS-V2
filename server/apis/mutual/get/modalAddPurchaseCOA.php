<?php  
  $res = array();
  $res['status'] = true;
  $res['data']['group'] = getCOAGroupLinkType();
  $res['data']['subGroup'] = getCOASubGroup();
  // $res['data']['group'] = getCOAGroup();
  // $res['data']['subGroup'] = getCOAAcReportGroup();
  $res['data']['item']['itemList'] = getItemList();
  $res['data']['item']['varietyList'] = getVarietyList('all');
  $res['data']['item']['originList'] = getOriginList();
  $res['data']['purchaseCat'] = getDropdownByListName('coa_purchase_type')['coa_purchase_type'];

  echo json_encode($res);
?>