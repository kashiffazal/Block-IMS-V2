<?php  

  $res = array();
  #Getting account type
  $res['accountType'] = getAccountType();
  $res['category'] = getCOACategory();
  $res['group'] = getCOAGroupLinkType();
  $res['subGroup'] = getCOASubGroup();
  $res['item']['itemList'] = getItemList('id AS value,item_name AS label');
  $res['item']['originList'] = getOriginList('id AS value,origin AS label');
  $res['item']['companyListWithBranches'] = getCompanyListWithBranches();
  $res['item']['godownList'] = getGodownList('id AS value,godown_name AS label');
  $res['item']['onAccountBuyers'] = getCOAByCatId('2','id AS value,ac_name AS label',true)['2'];
  $res['purchaseCat'] = getDropdownByListName('coa_purchase_type')['coa_purchase_type'];
  $res['expenseCategories'] = dbQuery("SELECT id AS value,name AS label FROM $ex_cat_table ORDER BY id DESC")['data'];
  $response = array();
  $response['status'] = true;
  $response['data'] = $res;
  echo json_encode($response);
  //print_rp($response);
?>