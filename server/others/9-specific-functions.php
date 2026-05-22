<?php

  //Item for other form e.g. SO, PO etc
  function item_list_field(){
    global $list_item_table;
    return dbQuery("SELECT id AS value,item_abbr AS label FROM $list_item_table",array('reverse' => true));
  }


  function getTotalTransactions(){
    global $session_user_id;
    global $users_table;
    global $users_role_table;
    global $companies_table;
    global $list_item_table;
    global $list_variety_table;
    global $list_origin_table;
    global $list_packing_table;
    global $list_seller_table;
    global $list_buyer_table;
    global $list_broker_table;
    global $list_transporter_table;
    global $list_loader_table;
    global $list_godown_table;
    global $coa_table;
    global $coa_group_table;
    global $report_ac_group_table;
    global $gj_log_table;
    global $po_table;
    global $por_table;
    global $so_table;
    global $sor_table;
    global $py_table;
    global $re_table;
    

    $tableArr = array($users_table,$users_role_table,$list_item_table,$list_variety_table,$list_origin_table,$list_packing_table,$list_transporter_table,$list_loader_table,$list_godown_table,$companies_table,$coa_table,$coa_group_table,$report_ac_group_table,$gj_log_table,$po_table,$por_table,$so_table,$sor_table,$py_table);


    $totalTransaction = 0;
    foreach($tableArr as $tr){
      $dt = dbQuery("SELECT count(inserted_by) AS dtc FROM $tr WHERE inserted_by = '$session_user_id'");
      $totalTransaction = $totalTransaction+$dt['data'][0]['dtc'];
    }//End foreach

    return $totalTransaction;
  }//End function

  function serialIncrement($serial,$prefix = false){
    //@ Get User first branch prefix if available 
    // $fbp = '';
    // if($prefix){$fbp = firstBranchPrefix($prefix);}
    // echo $serial;
    // print_rp($fbp);
    $serial = explode('-',$serial);
    $serialLength = sizeof($serial) === 4 ? true : false;
    $serialIndex = ($serialLength ? 2 : 1);
    $newVal = $serial[$serialIndex] + 1;
    #Set increment according to date if available
    $yearIndex = ($serialLength ? 3 : 2);
    if(isset($serial[$yearIndex])){
      if($serial[$yearIndex] !== date('Y')){
        $newVal = formRefNumberFormat(1);
        $serial[$yearIndex] = date('Y');
      }//End if condition
    }//End if condition
    $serial[$serialIndex] = formRefNumberFormat($newVal);
    return implode('-',$serial);
  }//End if condition

  function firstBranchPrefix($modulePrefix,$branchId = false){
    if(
      $_SESSION['dst']['general']['branchPrefixInTrCode'.$modulePrefix] AND 
      $_SESSION['hasUserBranch'] AND
      ($branchId OR !$_SESSION['hasUserCompanyWithoutBranch'])
    ){
      //@ if there is branch ID then get the specific branch
      if($branchId){
        foreach($_SESSION['userBranchList'] as $v){
          if($v['value'] === $branchId){
            $firstBrPrefix = array(
              $v['branchPrefix'].'-',
              $v['value']
            );
            break;
          }//End if condition
        }//End foreach
      }else{//@ Otherwise get the first branch
        $firstBrPrefix = array(
          $_SESSION['userBranchList'][0]['branchPrefix'].'-',
          $_SESSION['userBranchList'][0]['value']
        );
      }//End if condition
      return (@$firstBrPrefix ? $firstBrPrefix : '');
    }else{
      return '';
    }//End if condition
  }//End function

  function getUserBranchRefIdFromTrCode($trCode,$modulePrefix){
    $brId = '';
    if($_SESSION['dst']['general']['branchPrefixInTrCode'.$modulePrefix] AND $_SESSION['hasUserBranch']){
      $trCode = explode('-',$trCode);
      if(sizeof($trCode) === 4){
        foreach ($_SESSION['userBranchList'] as $v) {
          if($trCode[1] === $v['branchPrefix']){$brId = $v['value'];break;}//End if condition
        }//End foreach
      }//End if condition
    }//End if condition
    return $brId;
  }//End function

  function getNewVoucherNumber(){
    global $gj_log_table;
    $res = dbQuery("SELECT voucher_no FROM $gj_log_table ORDER BY id DESC LIMIT 1");
    $vrNumber = @$res['data'][0]['voucher_no'] ? $res['data'][0]['voucher_no'] : 'JV-'.formRefNumberFormat(0);
    return serialIncrement($vrNumber);
  }//End if condition

  function getNewGJNumber($branchId = false){
    global $gj_table;
    $prefix = 'GJ';
    $fbp = firstBranchPrefix($prefix,$branchId);
    $year = '%-'.date('Y');//Get journal number always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT tr_code FROM $gj_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");    
    $gjNumber = @$res['data'][0]['tr_code'] ? $res['data'][0]['tr_code'] : 'GJ-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');  
    return array('tr_code' => serialIncrement($gjNumber,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);  
  }//End function

  function getNewPONumber($branchId = false){
    global $po_table;
    $prefix = 'PO';
    $fbp = firstBranchPrefix($prefix,$branchId);
    $year = '%-'.date('Y');//Get PO number always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT po_number FROM $po_table WHERE po_number != '' AND po_number LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");    
    $poNumber = @$res['data'][0]['po_number'] ? $res['data'][0]['po_number'] : 'PO-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    return array('po_number' => serialIncrement($poNumber,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  function getNewSONumber($branchId = false){
    global $so_table;
    $prefix = 'SO';
    $fbp = firstBranchPrefix($prefix,$branchId);
    $year = '%-'.date('Y');//Get SO number always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT so_number FROM $so_table WHERE so_number != '' AND so_number LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");
    $soNumber = @$res['data'][0]['so_number'] ? $res['data'][0]['so_number'] : 'SO-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    return array('so_number' => serialIncrement($soNumber,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  function getNewPYTrCode($branchId = false){
    global $py_table;
    $prefix = 'PY';
    $fbp = firstBranchPrefix($prefix,$branchId);
    // print_rp($fbp);echo'dd';
    $year = '%-'.date('Y');//Get Tr Code always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT tr_code FROM $py_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");
    $trCode = @$res['data'][0]['tr_code'] ? $res['data'][0]['tr_code'] : 'PY-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    return array('tr_code' => serialIncrement($trCode,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  function getNewRETrCode($branchId = false){
    global $re_table;
    $prefix = 'RE';
    $fbp = firstBranchPrefix($prefix,$branchId);
    $year = '%-'.date('Y');//Get Tr Code always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT tr_code FROM $re_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");
    $trCode = @$res['data'][0]['tr_code'] ? $res['data'][0]['tr_code'] : 'RE-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    return array('tr_code' => serialIncrement($trCode,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  function getNewEXTrCode($branchId = false){
    global $ex_table;
    $prefix = 'EX';
    $fbp = firstBranchPrefix($prefix,$branchId);
    // print_rp($fbp);
    $year = '%-'.date('Y');//Get Tr Code always from current year (in case if last number was edited with previous year)
    // echo "SELECT tr_code FROM $ex_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id,'') = ''"))." ORDER BY id DESC LIMIT 1";
    $res = dbQuery("SELECT tr_code FROM $ex_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");
    // print_rp($res);
    $trCode = @$res['data'][0]['tr_code'] ? $res['data'][0]['tr_code'] : 'EX-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    // print_rp($trCode);
    return array('tr_code' => serialIncrement($trCode,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  function getNewCHTrCode($branchId = false){
    global $ch_table;
    $prefix = 'CH';
    $fbp = firstBranchPrefix($prefix,$branchId);
    $year = '%-'.date('Y');//Get Tr Code always from current year (in case if last number was edited with previous year)
    $res = dbQuery("SELECT tr_code FROM $ch_table WHERE tr_code != '' AND tr_code LIKE '$year' ".($branchId ? "AND user_br_ref_id = '$branchId'" : (@$fbp[1] ? "AND user_br_ref_id = '$fbp[1]'" : "AND COALESCE(user_br_ref_id, '') = ''"))." ORDER BY id DESC LIMIT 1");
    $trCode = @$res['data'][0]['tr_code'] ? $res['data'][0]['tr_code'] : 'CH-'.@$fbp[0].formRefNumberFormat(0).'-'.date('Y');
    return array('tr_code' => serialIncrement($trCode,$prefix), 'years' => editRefYears(),'prefix' => $prefix, 'branchList' => $_SESSION['userBranchList']);
  }//End function

  #Add years for edit ref number
  function editRefYears(){
    $years = range(date('Y'), date('Y')-2);// => [2010, 2009, 2008, ... ]
    foreach($years as $key => $value){$years[$key] = array("value" => $value);}//End if condition
    return $years;
  }//End function

  function checkFormRefNumberChange($formRefNumber, $prefix, $userBranchRefId = false, $yearOfEditField){
    if(!$yearOfEditField){$yearOfEditField = date('Y');}//End if condition
    $formRefNumber = explode("-", $formRefNumber);

    //? Getting Branch Prefix
    $branchPrefix = '';
    if($userBranchRefId){
      foreach ($_SESSION['userCompanyList'] as $v) {
        if($v['branchId'] === $userBranchRefId){$branchPrefix = $v['branchPrefix'].'-';}//En dif condition
      }//End foreach
    }//End if condition

    if (trim($formRefNumber[0]) !== trim($prefix)) {
      $formRefNumber[0] = formRefNumberFormat($formRefNumber[0]);
      return $prefix . '-' . $branchPrefix.$formRefNumber[0] . '-' . $yearOfEditField;
    } else {
      $fbp = firstBranchPrefix($formRefNumber[0]);
      $bran = (@$fbp OR $userBranchRefId ? true : false);
      $formRefNumber[$bran ? 2 : 1] = formRefNumberFormat($formRefNumber[$bran ? 2 : 1]);  
      if (trim($formRefNumber[$bran ? 3 : 2]) !== trim($yearOfEditField)) {
        return $formRefNumber[0] . '-' . @$fbp[0].$formRefNumber[$fbp ? 2 : 1] . '-' . $yearOfEditField;
      } else {
        return implode("-", $formRefNumber);
      }//End if condition
    } //End function
  } //End function

  function formRefNumberFormat($number,$minCount = 4){
    $number = preg_replace('/\D/', '', $number);
    return str_pad($number, $minCount, 0, STR_PAD_LEFT);
  }//End function

  function getCOAList($type = 'all'){
    global $coa_table;
    if($type=='all'){$query = "SELECT id,ac_name FROM $coa_table ORDER BY id DESC";}
    $res = dbQuery($query);
    if($res['status']){return $res['data'];}else{return array();}    
  }//End Function

  function geCompanyList(){
    global $companies_table;
    $res = dbQuery("SELECT id,company_name FROM $companies_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function geCompanyCount(){
    global $companies_table;
    $res = dbQuery("SELECT COUNT(id) AS c FROM $companies_table");
    if($res['status']){return $res['data'][0]['c'];}else{return '';}
  }//End function

  function gePackingList(){
    global $list_packing_table;
    $res = dbQuery("SELECT id,packing_title FROM $list_packing_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function gePackingById($id){
    global $list_packing_table;
    $res = dbQuery("SELECT packing_title FROM $list_packing_table WHERE id = '$id'");
    if($res['status']){return $res['data'][0]['packing_title'];}else{return '';}
  }//End function

  function getItemList($col = 'id,item_name'){
    global $list_item_table;
    $res = dbQuery("SELECT $col FROM $list_item_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getItemListWithVariety(){
    global $list_item_table,$list_variety_table;
    $item = dbQuery("SELECT id,item_name FROM $list_item_table")['data'];
    $variety = dbQuery("SELECT id,variety_title,item_ref_id FROM $list_variety_table")['data'];
    $data = array();
    foreach ($item as $it) {
      $it['variety'] = array();
      foreach ($variety as $vr) {
        if($it['id'] === $vr['item_ref_id']){
          $it['variety'][] = $vr;
        }//End if condition
      }//End foreach
      $data[] = $it;
    }//End foreach
    // print_rp($data);
    return $data;
  }//End function

  function getVarietyList($item_id,$col = 'id,variety_title'){
    global $list_variety_table;
    if($item_id === 'all'){
      $query = "SELECT $col FROM $list_variety_table";
    }else{
      $query = "SELECT $col FROM $list_variety_table WHERE item_ref_id = '$item_id'";
    }//End if condition
    $res = dbQuery($query." ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getOriginList($col = 'id,origin'){
    global $list_origin_table;
    $res = dbQuery("SELECT $col FROM $list_origin_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getGeneralBankList(){
    global $list_general_bank_table;
    $res = dbQuery("SELECT id,bank_title FROM $list_general_bank_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getBrandList(){
    global $list_brand_table;
    $res = dbQuery("SELECT id,brand FROM $list_brand_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getModelList($item_id){
    global $list_model_table;
    if($item_id === 'all'){
      $query = "SELECT id,model_title FROM $list_model_table";
    }else{
      $query = "SELECT id,model_title FROM $list_model_table WHERE item_ref_id = '$item_id'";
    }//End if condition
    $res = dbQuery($query." ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getGodownList($col = 'id,godown_name'){
    global $list_godown_table;
    $res = dbQuery("SELECT $col FROM $list_godown_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getGodownListWithLot(){
    global $list_godown_table,$lot_list_table;
    $godown = dbQuery("SELECT id,godown_name FROM $list_godown_table")['data'];
    $lot = dbQuery("SELECT id,CONCAT('LOT-',lot_number) AS lot_number,godown_ref_id FROM $lot_list_table")['data'];
    $data = array();
    foreach ($godown as $gd) {
      $gd['lot'] = array();
      foreach ($lot as $lt) {
        if($gd['id'] === $lt['godown_ref_id']){
          $gd['lot'][] = $lt;
        }//End if condition
      }//End foreach
      $data[] = $gd;
    }//End foreach
    // print_rp($data);
    return $data;
  }//End function

  function getGodownListForSOR($so_ref_id){
    global $so_table;
    global $lot_quantity_table;
    global $list_godown_table;
    $res = dbQuery("SELECT ac_ref_id,item_ref_id,variety_ref_id,origin_ref_id,seller_as_company_ref_id,branch_ref_id FROM $so_table WHERE id = '$so_ref_id'");
    // print_r($res);
    $res = $res['data'][0];
    $ac_ref_id = $res['ac_ref_id'];
    $item_ref_id = $res['item_ref_id'];
    $variety_ref_id = $res['variety_ref_id'];
    $origin_ref_id = $res['origin_ref_id'];
    $company_ref_id = $res['seller_as_company_ref_id'];
    $branch_ref_id = $res['branch_ref_id'];

    $res_god = dbQuery("
      SELECT  
      godown_ref_id AS id,
      godown_table.godown_name
      FROM $lot_quantity_table AS lot_qty_table
      LEFT JOIN $list_godown_table AS godown_table ON lot_qty_table.godown_ref_id = godown_table.id
      WHERE ac_ref_id = '$ac_ref_id' AND item_ref_id = '$item_ref_id' AND variety_ref_id = '$variety_ref_id' AND origin_ref_id = '$origin_ref_id' AND company_ref_id = '$company_ref_id' AND branch_ref_id = '$branch_ref_id'
      AND COALESCE(status, '') != 'completed'
    ");
    $res_god = $res_god['data'];

    if(sizeof($res_god) > 0){
      $res_god = array_unique_multidimensional_by_key($res_god,'id');
      //Reset key
      $i = 1;
      foreach($res_god as $key => $value){$res_god[$key]['key'] = $i;$i++;}//End foreach
    }//End if condition
    // print_rp($res_god);
    return $res_god;

  }//End function


  function getLoaderList(){
    global $list_loader_table;
    $res = dbQuery("SELECT id,loader_name FROM $list_loader_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getTransporterList(){
    global $list_transporter_table;
    $res = dbQuery("SELECT id,transporter_name FROM $list_transporter_table ORDER BY id DESC");
    if($res['status']){return $res['data'];}else{return array();}    
  }//End function

  function getAllLOTList(){
    global $lot_list_table, $list_godown_table;
    return dbQuery("
      SELECT 
      lt.id AS value,CONCAT('LOT-',lt.lot_number,'-',gd.godown_abbr) AS label 
      FROM $lot_list_table AS lt
      INNER JOIN $list_godown_table AS gd ON lt.godown_ref_id = gd.id
      ORDER BY lt.id DESC
    ");
  }//End function

  // function getLotList(){
  //   global $lot_list_table;
  //   $res = dbQuery("SELECT id,lot_number FROM $lot_list_table WHERE status IS NULL ORDER BY id DESC");
  //   if($res['status']){return $res['data'];}else{return array();}
  // }//End function

  function getLotListByGodown($godownId,$col = 'id,lot_number'){
    global $lot_list_table;
    $res = dbQuery("SELECT $col FROM $lot_list_table WHERE godown_ref_id = '$godownId'");
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getLotListByGodownWithQty($accountId,$godownId,$itemId,$varietyId,$originId,$sellerId,$sorid = false){
    global $lot_quantity_table;
    global $lot_list_table;

    $query = "
      SELECT 
      lot_qty_table.lot_ref_id,
      lot_qty_table.quantity_in,
      lot_qty_table.quantity_out,
      lot_table.lot_number
      FROM $lot_quantity_table AS lot_qty_table
      LEFT JOIN $lot_list_table AS lot_table ON lot_qty_table.lot_ref_id = lot_table.id
      WHERE lot_qty_table.ac_ref_id = '$accountId' AND lot_qty_table.godown_ref_id = '$godownId' AND lot_qty_table.item_ref_id = '$itemId' AND lot_qty_table.variety_ref_id = '$varietyId' AND lot_qty_table.origin_ref_id = '$originId' AND lot_qty_table.company_ref_id = '$sellerId'
    ";
    #If sor id is available then skip this qty
    if($sorid){$query .= " AND COALESCE(lot_qty_table.sor_ref_id,'') != '$sorid'";}
    $query .= " ORDER by lot_qty_table.lot_ref_id";
    
    $res = dbQuery($query);
    // print_rp($res);
    if($res['status']){
      $res = $res['data'];
      $data = array();
      foreach($res as $vl){
        $key = $vl['lot_ref_id'];
        $data[$key]['id'] = $vl['lot_ref_id'];
        $data[$key]['lot_number'] = $vl['lot_number'];
        $data[$key]['available_qty'] = (@$data[$key]['available_qty'] + (float) $vl['quantity_in'] - (float) $vl['quantity_out']);
      }//End foreach
      //Remove elements with '0' available quantity
      foreach($data as $key => $value){
        if($value['available_qty'] <= 0){unset($data[$key]);}//End if condition
      }//End foreach
      return array_values($data);
    }else{return array();}
  }//End function


  function getCOAGroup($col = 'id,group_name'){
    global $coa_group_table;
    $res = dbQuery("SELECT $col FROM $coa_group_table",array('reverse' => true));
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getCOAGroupLinkType($col = 'id,group_name,link_type'){
    global $coa_group_table;
    $res = dbQuery("SELECT $col FROM $coa_group_table WHERE COALESCE(link_type, '') != '' ORDER BY group_name");
    if($res['status']){
      $data = array();
      foreach($res['data'] as $v){$data[$v['link_type']][] = $v;}//End foreach
      return $data;
    }else{return array();}
  }//End function

  function getCOASubGroup($col = 'id AS value,sub_group_name AS label'){
    global $coa_sub_group_table;
    $res = dbQuery("SELECT $col FROM $coa_sub_group_table",array('reverse' => true));
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getCOAAcReportGroup($col = 'id,group_name',$used = false){
    global $report_ac_group_table;
    $query = "SELECT $col FROM $report_ac_group_table";
    if($used){ $query .= " WHERE COALESCE(coa_ids, '') != ''";}
    $res = dbQuery($query,array('reverse' => true));
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getCOAByCatId($catIds = '1',$col = 'id,ac_name',$all = false){
    global $coa_table;
    $col = $col.',ac_category_ref_id';
    $catIdsEp = explode(',',$catIds);
    $catIdsCh = explode(',',$catIds);
    foreach($catIdsEp as $key => $vl){$catIdsEp[$key] = "(ac_category_ref_id = '$vl' OR ac_category_ref_id_joint LIKE '%$vl%')";}
    $query = "SELECT $col,ac_category_ref_id_joint FROM $coa_table WHERE ".implode(' OR ',$catIdsEp);
    if(!$all){$query .= " AND COALESCE(quantity_close, '') != 'true'";}
    $pdo_res = executePDO($query);
    $arr = array();
    if($pdo_res['errorMsg']){echo $pdo_res['errorMsg'];die();}
    while($row = $pdo_res['data']->fetch()){
      $arr[$row['ac_category_ref_id']][] = $row;
      #add joint category account in array
      if($row['ac_category_ref_id_joint']){
        $cgv = explode(',',$row['ac_category_ref_id_joint']);
        foreach($cgv as $v){if(in_array($v, $catIdsCh)) {$arr[$v][] = $row;}}//End foreach
      }//End if condition
    }//End while loop
    foreach($catIdsCh as $vl){if(!@$arr[$vl]){ $arr[$vl] = array();}}//Set empty array if there is no record in specific category
    return $arr;
  }//End function

  function getCOAViewDetails($coaId){
    global $coa_table, $coa_account_type_table, $coa_group_table, $dropdown_table, $ex_cat_table, $coa_account_category_table, $users_table,$coa_sub_group_table,$list_item_table,$list_variety_table,$list_origin_table,$companies_table,$branches_table,$list_godown_table,$lot_list_table;
    $res = dbQuery("
      SELECT
        coa_table.*,
        coa_account_type.type,
        IFNULL(coa_group.group_name,'z0') AS group_name,
        IFNULL(coa_category.category,'z0') AS category_name,
        dp.name AS purchase_type_name,
        coa_account_type.type,
        IFNULL(coa_group.group_name,'z0') AS group_name,
        IFNULL(coa_category.category,'z0') AS category_name,
        ec.name AS exp_cat_name,
        user_ins.first_name AS inserted_by_first_name,
        user_ins.last_name AS inserted_by_last_name,
        IFNULL(user_upt.first_name,'') AS updated_by_first_name,
        IFNULL(user_upt.last_name,'') AS updated_by_last_name
      FROM $coa_table AS coa_table
      INNER JOIN $coa_account_type_table AS coa_account_type ON coa_table.ac_type_ref_id = coa_account_type.id
      LEFT JOIN $coa_group_table AS coa_group ON coa_table.group_ref_id = coa_group.id
      LEFT JOIN $dropdown_table AS dp ON coa_table.purchase_type_ref_id = dp.id
      LEFT JOIN $ex_cat_table AS ec ON coa_table.exp_cat_dropdown_ref_id = ec.id
      LEFT JOIN $coa_account_category_table AS coa_category ON coa_table.ac_category_ref_id = coa_category.id
      LEFT JOIN $users_table AS user_ins ON coa_table.inserted_by = user_ins.id
      LEFT JOIN $users_table AS user_upt ON coa_table.updated_by = user_upt.id
      WHERE coa_table.id = '$coaId'
    ");
  
    if ($res['status']) {
      $dt = $res['data'][0];
    
      //@ Getting Sub-Group List ---------------------#
      $subGroup = dbQuery("SELECT id,sub_group_name FROM $coa_sub_group_table");
      $data = array();
      foreach($subGroup['data'] as $key => $vl){$data[$vl['id']] = $vl;}
      $subGroup = $data;
      //@#--------------------------------------------#
      // print_rp($subGroup);
      //@ Add Sub Group Name
      if($dt['sub_group_ref_id']){
        $dt['sub_group_name'] = array();
        $subGroupId = explode(',',$dt['sub_group_ref_id']);
        foreach($subGroupId as $sgk => $sgid){$dt['sub_group_name'][] = trim($subGroup[$sgid]['sub_group_name']);}//End foreach
      }else{
        $dt['sub_group_name'] = 'z0';
      }//End if condition
      //@#--------------------------------------------#
    
      //@ Get Item Details (Stock Data)
      $itemDetails = dbQuery("SELECT item_details_json FROM $coa_table WHERE id = '$coaId'")['data'][0]['item_details_json'];
      $itemDetails = $itemDetails ? json_decode($itemDetails,true) : false;
      // print_rp($itemDetails);
      $response = array();
      if($itemDetails){
        foreach($itemDetails['item_ref_id'] as $key => $vl){
          $variety_ref_id = @$itemDetails['variety_ref_id'][$key] ? $itemDetails['variety_ref_id'][$key] : '0';
          $origin_ref_id = @$itemDetails['origin_ref_id'][$key] ? @$itemDetails['origin_ref_id'][$key] : '0';
          //? Getting Item dat
          $itData = dbQuery("SELECT it.item_name,vr.variety_title,ori.origin FROM $list_item_table AS it
              LEFT JOIN $list_variety_table AS vr ON $variety_ref_id = vr.id
              LEFT JOIN $list_origin_table AS ori ON $origin_ref_id = ori.id
              WHERE it.id = '$vl'
          ")['data'][0];
          //? Getting Company and Branch Data
          $cid = explode('=>', $itemDetails['company_ref_id'][$key]);
          $itData['company_name'] = dbQuery("SELECT company_name FROM $companies_table WHERE id = '".$cid[0]."'")['data'][0]['company_name'];
          $itData['branch_name'] = @$cid[1] ? dbQuery("SELECT branch FROM $branches_table WHERE id = '".$cid[1]."'")['data'][0]['branch'] : '';
          //?Getting Godown and Lot Data
          $itData['godown_name'] = dbQuery("SELECT godown_name FROM $list_godown_table WHERE id = '".$itemDetails['godown_ref_id'][$key]."'")['data'][0]['godown_name'];
          $itData['lot_number'] = dbQuery("SELECT lot_number FROM $lot_list_table WHERE id = '".$itemDetails['lot_ref_id'][$key]."'")['data'][0]['lot_number'];
          //?Getting On Account Data
          $itData['on_account_name'] = @$itemDetails['on_account_ref_id'][$key] ? dbQuery("SELECT ac_name FROM $coa_table WHERE id = '".$itemDetails['on_account_ref_id'][$key]."'")['data'][0]['ac_name'] : '';
          //? Stock details
          $itData['op_stock_date'] = $itemDetails['op_stock_date'][$key] ? date('d-m-Y', strtotime($itemDetails['op_stock_date'][$key])) : '';
          $itData['op_stock_qty'] = $itemDetails['op_stock_qty'][$key];
          $response[] = $itData;
        }//End foreach
        // print_rp($response);die();
        $dt['itemData'] = $response;
      }//End if condition
      //@#--------------------------------------------#
      $dt['ac_category_ref_id_joint_names'] = getJointCategoryNameByIds($dt['ac_category_ref_id_joint']);
      $dt['inserted_date'] = date('M jS Y', strtotime($dt['inserted_date']));
      $dt['updated_date'] = $dt['updated_date'] ? date('M jS Y', strtotime($dt['updated_date'])) : '';
    
      $res['data'] = $dt;
    }//End if condition
    return $res;
  }//End function


  function getDropdownByListName($listNames = false){
    if(!$listNames){echo 'Please provide List Name';die();}
    global $dropdown_table;
    $listNames = explode(',',$listNames);
    foreach($listNames as $key => $vl){$listNames[$key] = "list_name = '$vl'";}
    $pdo_res = executePDO("SELECT id AS value,name AS label,list_name FROM $dropdown_table WHERE ".implode(' OR ',$listNames));
    $arr = array();
    if($pdo_res['errorMsg']){echo $pdo_res['errorMsg'];die();}
    $key = 1;
    while($row = $pdo_res['data']->fetch()){
      $row['key'] = $key;
      $arr[$row['list_name']][] = $row;
      $key++;
    }//End while loop
    return $arr;
  }//End function

  function getContractPO($col = 'id,ac_name'){
    global $coa_table;
    $res = dbQuery("SELECT $col FROM $coa_table WHERE ac_category_ref_id = '4' AND COALESCE(quantity_close, '') != 'true'",array('reverse' => true));    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getContractSO($col = 'coa_table.id,coa_table.ac_name'){
    global $coa_table;
    global $po_table;
    //@ Available Purchase account
    $res = dbQuery("
     SELECT 
      coa_table.id,coa_table.ac_name
      FROM $po_table AS lt
      INNER JOIN $coa_table AS coa_table ON lt.ac_ref_id = coa_table.id AND COALESCE(coa_table.quantity_close,'') != 'true'
      WHERE COALESCE(lt.quantity_close,'') != 'true'
      ORDER by coa_table.id DESC
    ");
    //@ Merge accounts who has Opening Stocks 
    $res['data'] = array_merge($res['data'],
      dbQuery("
      SELECT 
        id,ac_name
        FROM $coa_table
        WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != ''
        ORDER by id DESC
      ")['data']
    );
    //@Reset keys
    $res['data'] = resetKeyValueOfMultiArray($res['data']);
    if($res['status']){
      return array_unique_multidimensional_by_key($res['data'],'ac_name');
    }else{
      return array();
    }//End if condition
  }//End function

  function quantityClosePO($ac_ref_id,$item_ref_id,$variety_ref_id,$origin_ref_id){
    global $lot_quantity_table;
    global $po_table;
    global $coa_table;
    #Check Purchase account is local or Imported
    #Local purchase account should not close because this a/c could use again for local purchase
    $purchaseType = dbQuery("SELECT purchase_type_ref_id FROM $coa_table WHERE id = '$ac_ref_id'")['data'][0]['purchase_type_ref_id'];
    //44 means this is set for multiple
    //45 means this is set for one time use
    #Means if it '45' then close it because it was for single use
    if($purchaseType === '45'){ 
      $res = dbQuery("SELECT SUM(quantity_in) AS quantity_in, SUM(quantity_out) AS quantity_out FROM $lot_quantity_table WHERE ac_ref_id = '$ac_ref_id' AND item_ref_id = '$item_ref_id' AND variety_ref_id = '$variety_ref_id' AND origin_ref_id = '$origin_ref_id'");
      $lotQuantity = ($res['data'][0]['quantity_in'] - $res['data'][0]['quantity_out']);
      $lotQuantity = $lotQuantity > 0 ? true : false;
      if(!$lotQuantity){
        $res = dbQuery("UPDATE $po_table SET quantity_close = 'true' WHERE status = 'received' AND ac_ref_id = '$ac_ref_id' AND item_ref_id LIKE '$item_ref_id%%' AND variety_ref_id LIKE '$variety_ref_id%%' AND origin_ref_id LIKE '$origin_ref_id%%'");
        if($res['status']){
          $res = dbQuery("SELECT COUNT(id) AS countData FROM $po_table WHERE ac_ref_id = '$ac_ref_id' AND COALESCE(quantity_close, '') != 'true'");
          if($res['data'][0]['countData'] == '0'){
            $res = dbQuery("UPDATE $coa_table SET quantity_close = 'true' WHERE id = '$ac_ref_id'");
          }//End if condition
        }//End if condition    
      }//End if condition
      return $res;
    }//if condition
  }//End function

  function getItemFromContract($id){
    global $coa_table;
    global $list_item_table;
    global $list_variety_table;
    global $list_origin_table;
    $data = dbQuery("SELECT item_details_json FROM $coa_table WHERE id = '$id'",array('reverse' => true));
    $data = json_decode($data['data'][0]['item_details_json'],true);
  // print_rp($data);
    $response = array();
    if($data){
      $response['status'] = true;
      foreach($data['item_ref_id'] as $key => $vl){
          if($vl){
              $item_ref_id = $vl;
              $variety_ref_id = @$data['variety_ref_id'][$key] ? $data['variety_ref_id'][$key] : '0';
              $origin_ref_id = @$data['origin_ref_id'][$key] ? @$data['origin_ref_id'][$key] : '0';
              $item = dbQuery("
                SELECT 
                it.id AS item_id,it.item_name,
                vr.id AS variety_id,vr.variety_title,
                ori.id AS origin_id,ori.origin
                FROM $list_item_table AS it
                LEFT JOIN $list_variety_table AS vr
                ON $variety_ref_id = vr.id
                LEFT JOIN $list_origin_table AS ori
                ON $origin_ref_id = ori.id
                WHERE it.id = '$vl'
              ");
              #Adding "%$key" in id because id is a value of front-end dropdown, and it could not be same in dropdown list
              $item = $item['data'][0];
              $response['data']['item'][] = array('id' => $item['item_id']."%$key", 'item_name' => $item['item_name'], 'key' => ($key+1));
              $response['data']['variety'][] = array('id' => $item['variety_id']."%$key", 'variety_title' => $item['variety_title'] ? $item['variety_title'] : '-', 'key' => ($key+1));
              $response['data']['origin'][] = array('id' => $item['origin_id']."%$key", 'origin' => $item['origin'] ? $item['origin'] : '-', 'key' => ($key+1));
              $response['data']['origin_hold'][] = array('id' => $item['origin_id']."%$key", 'origin' => $item['origin'] ? $item['origin'] : '-', 'key' => ($key+1));
          }//End if condition
        }//End foreach
    }else{
      $response['status'] = false;
      $response['data'] = '';
    }//End if condition
    return $response;
  }//End function

  function getItemFromContractSO($id){
    global $po_table,$list_item_table,$coa_table;
    $data = dbQuery("
       SELECT it.id, it.item_name
       FROM $po_table AS pt 
       INNER JOIN $list_item_table AS it
       ON pt.item_ref_id = it.id
       WHERE pt.ac_ref_id = '$id' AND COALESCE(pt.quantity_close, '') != 'true'
    ");
    //@ Get Item from COA Directly if there is Opening Stock 
    $coaDt = @dbQuery("
      SELECT 
      item_ref_id
      FROM $coa_table
      WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != '' AND id = '$id'
    ")['data'][0]['item_ref_id'];
    if($coaDt){
      $coaDt = implode(',',array_unique(explode(',', $coaDt)));
      $coaDt = dbQuery("SELECT id,item_name FROM $list_item_table WHERE id IN (" . $coaDt . ")")['data'];
      $data['data'] = array_merge($data['data'], $coaDt);
    }//End if condition
    //@Reset key
    $data['data'] = resetKeyValueOfMultiArray($data['data']);
    $data['data'] = array_unique_multidimensional_by_key($data['data'],'id');
    return $data;
  }//End function

  function getAllPOIMList($type){
    global $po_table,$im_table;
    if($type === 'po'){
      $table = $po_table;
      $refNumberCol = 'po_number';
    }else{
      $table = $im_table;
      $refNumberCol = 'im_number';
    }//End if condition
    return dbQuery("SELECT id AS value,$refNumberCol AS label FROM $table");
  }//end function
  
  function getRemainPOList($sellerId = false,$id,$allowTerm = false){
    global $po_so_amount_table, $po_table, $server_date;
    if(!$allowTerm){#if it's true then get all PO of this seller otherwise get Due PO of this seller
      $data = dbQuery("SELECT id AS value,po_number AS label, purchase_price * quantity AS amount,item_ref_id FROM $po_table WHERE seller_ref_id = '$sellerId' AND COALESCE(payment_close,'') != 'closed'");
    }else{
      $query = "SELECT po_ref_id FROM $po_so_amount_table WHERE po_ref_id != '' AND COALESCE(status, '') != 'set'";
      //Seller condition
      if($sellerId) { $query .= " AND seller_ref_id = '$sellerId'";}//End Seller condition
      if($id){foreach(explode(',',$id) as $id){$query .= " OR id = '$id'";}}//End if condition
      $data = dbQuery($query);
      $poNumber = array();
      foreach($data['data'] as $vl){$poNumber[] = $vl['po_ref_id'];}//End foreach
      $poNumber = array_unique($poNumber);
      if(sizeof($poNumber) > 0){
        $data = dbQuery("SELECT id AS value,po_number AS label, purchase_price * quantity AS amount,item_ref_id FROM $po_table WHERE id IN (".implode(',',$poNumber).")");
      }//End if condition
      // print_rp($data);die();

      if($allowTerm){
        // 5 = Advance
        // 6 = After Soda
        $dataByTerm = dbQuery("SELECT id AS value,po_number AS label,purchase_price * quantity AS amount,item_ref_id FROM $po_table WHERE seller_ref_id = '$sellerId' AND (term_ref_id = '5' OR term_ref_id = '6' OR (term_ref_id = '8' AND STR_TO_DATE(term_date,'%d-%m-%Y') <= '$server_date'))");
        $data['data'] = array_merge($data['data'],$dataByTerm['data']);
        $data['data'] = array_unique_multidimensional_by_key($data['data'],'value');
      }//End if condition
    }//End if condition
    $data['data'] = insertItemInSOPORemainingList($data['data']);
    // print_rp($data['data']);die();
    return array('po' => $data['data'], 'im' => array());    
  }//End function

  function getRemainSOList($buyerId = false,$id,$allowTerm = false){
    global $po_so_amount_table, $so_table, $server_date;;
    if(!$allowTerm){#if it's true then get all SO of this buyer otherwise get Due SO of this buyer
      $data = dbQuery("SELECT id AS value,so_number AS label, selling_price * quantity AS amount,item_ref_id FROM $so_table WHERE buyer_ref_id = '$buyerId' AND COALESCE(payment_close,'') != 'closed'");
    }else{
      $query = "SELECT so_ref_id FROM $po_so_amount_table WHERE so_ref_id != '' AND COALESCE(status, '') != 'set'";
      //Seller condition
      if($buyerId) { $query .= " AND buyer_ref_id = '$buyerId'";}//End Seller condition
      if($id){foreach(explode(',',$id) as $id){$query .= " OR id = '$id'";}}//End if condition
      $data = dbQuery($query);
      $soNumber = array();
      foreach($data['data'] as $vl){$soNumber[] = $vl['so_ref_id'];}//End foreach
      $soNumber = array_unique($soNumber);
      if(sizeof($soNumber) > 0){
        $data = dbQuery("SELECT id AS value,so_number AS label, selling_price * quantity AS amount,item_ref_id FROM $so_table WHERE id IN (".implode(',',$soNumber).")");
      }//End if condition
      
      if($allowTerm){
        // 5 = Advance
        // 6 = After Soda
        $dataByTerm = dbQuery("SELECT id AS value,so_number AS label,selling_price * quantity AS amount,item_ref_id FROM $so_table WHERE buyer_ref_id = '$buyerId' AND (term_ref_id = '5' OR term_ref_id = '6' OR (term_ref_id = '8' AND STR_TO_DATE(term_date,'%d-%m-%Y') <= '$server_date'))");
        $data['data'] = array_merge($data['data'],$dataByTerm['data']);
        $data['data'] = array_unique_multidimensional_by_key($data['data'],'value');
      }//End if condition
    }//End if condition
    $data['data'] = insertItemInSOPORemainingList($data['data']);
    return array('so' => $data['data'], 'im' => array());   
  }//End function

  function insertItemInSOPORemainingList($data){
    global $list_item_table;
    if($data){
      $itemIds = array();
      foreach($data as $vl){$itemIds[] = implode(',',explode('%',$vl['item_ref_id']));}//End foreach
      $itemIds = array_unique($itemIds);
      if(sizeof($itemIds) > 0){
        $itemData = dbQuery("SELECT id,item_name FROM $list_item_table WHERE id IN (".implode(',',$itemIds).")",array('indexAsId' => true));
        $itemData = $itemData['data'];

        foreach($data as $k => $v){
          $iti = explode('%',$v['item_ref_id']);
          $itn = array();
          foreach($iti as $it){$itn[] = @$itemData[$it]['item_name'];}
          $v['item_name'] = implode(', ', $itn);
          $data[$k] = $v;
        }//End foreach
      }//End if condition
    }//End if condition
    return $data;
  }//End function

  function getRemainBalanceSOPOList($list,$keyword){
    global $po_so_amount_table;
    if($keyword == 'so'){
      $col = 'so_ref_id';
      $balanceUpon = $_SESSION['dst']['form']['re']['allowSOAmountOnDeliveryOrSoda'];
    }else{
      $col = 'po_ref_id';
      $balanceUpon = $_SESSION['dst']['form']['py']['allowPOAmountOnReceivingOrSoda'];
    }//End if condition
    // print_rp($list[$keyword]);
    foreach($list[$keyword] as $ky => $vl){
      $data = dbQuery("SELECT amount_in,amount_out FROM $po_so_amount_table WHERE $col = '".$vl['value']."'");
      if($balanceUpon == '1'){//If balance upon is 'Soda'
        foreach($data['data'] as $v){
          if($keyword == 'so'){
            $list[$keyword][$ky]['amount'] = (float) $list[$keyword][$ky]['amount'] - (float) $v['amount_in'];
          }else{
            $list[$keyword][$ky]['amount'] = (float) $list[$keyword][$ky]['amount'] - (float) $v['amount_out'];
          }//End if condition
        }//End foreach 
      }else{//If balance upon is 'Delivery or Receiving'
        $amount = 0;
        foreach($data['data'] as $v){
          if($keyword == 'so'){
            $amount = $amount + $v['amount_out'];
            $amount = $amount - $v['amount_in'];
          }else{
            $amount = $amount + $v['amount_in'];
            $amount = $amount - $v['amount_out'];
          }//End if condition
          $list[$keyword][$ky]['amount'] = $amount;
        }//End foreach
        #if there is no data in po_so_amount_table then set amount as '0' because balance is count on Delivery pr Receiving and there is no transaction
        if(sizeof($data['data']) == 0){$list[$keyword][$ky]['amount'] = 0;}//End if condition
      }//End if condition
      // print_r($data);
      $list[$keyword][$ky]['amount'] = @addDefaultDecimal($list[$keyword][$ky]['amount'],true);
    }//End foreach
    return $list;
  }//End function

  function amountTablePOPayment($poRefId,$trDate,$sellerId,$paymentAmount,$pyRefId = false,$updateId = false,$rowIds = false,$gjEntriesData = false,$moduleRefId = 'py_ref_id'){
    global $po_so_amount_table;
    global $po_table;

    #$moduleRefId could be py_ref_id or ch_ref_id

    if($updateId){
       #Reset status as empty before update anything because amount could be change in update and it could be pending again
       #Reset link_ids_rows also, avoid $updateId from link_ids_rows because po_number could be change, if it happen then this updated entry must not be link with previous linked entries 
       $rowIdsInsted = explode(',',$rowIds);
       $rowIdsInsted = remove_element_from_array_by_value($rowIdsInsted,$updateId);
       $rowIdsInsted = implode(',',$rowIdsInsted);
       #Select and Update in one connection to save time (Select is first because it give response or first query, and we don't need second query response)
       $res = dbQuery("
          SELECT id,amount_in,amount_out FROM $po_so_amount_table WHERE po_ref_id = '$poRefId' AND seller_ref_id = '$sellerId' AND COALESCE($moduleRefId, '') != '$pyRefId';
          UPDATE $po_so_amount_table SET status = '',link_ids_rows = '$rowIdsInsted' WHERE id IN ($rowIds);
       ");
    }else{
       $res = dbQuery("SELECT id,amount_in,amount_out FROM $po_so_amount_table WHERE po_ref_id = '$poRefId' AND seller_ref_id = '$sellerId'");
    }//End if condition

    #Getting Remaining amount after payment
    $amountIn = 0;
    $amountOut = 0;
    $ids = array();
    foreach($res['data'] as $vl){
       $amountIn = $amountIn + (float) $vl['amount_in'];
       $amountOut = $amountOut + (float) $vl['amount_out'];
       $ids[] = $vl['id'];
    }//End foreach
    $amountOut = $amountOut + $paymentAmount;
    $amount = $amountIn - $amountOut;
    //---------------------------------------------//
    
    #Add PY Entry in DB -------------------------//
    //Getting missing data for py entry
    $poData = dbQuery("SELECT buyer_as_company_ref_id AS company_ref_id,branch_ref_id,item_ref_id,variety_ref_id,origin_ref_id,ac_ref_id FROM $po_table WHERE id = '$poRefId'");
    $data = $poData['data'][0];
    unset($data['key']);
    $data['item_ref_id'] = explode('%',$data['item_ref_id'])[0];
    $data['variety_ref_id'] = explode('%',$data['variety_ref_id'])[0];
    $data['origin_ref_id'] = explode('%',$data['origin_ref_id'])[0];
    //Mearege array 
    $data = array_merge(array('tr_date' => $trDate, 'id' => $updateId,'po_ref_id' => $poRefId, $moduleRefId => $pyRefId, 'seller_ref_id' => $sellerId, 'amount_out' => $paymentAmount), $data);
    if($gjEntriesData){
      $data['gj_log_ref_id'] = $gjEntriesData[0];
      $data['gj_entry_all_debit_ref_ids'] = $gjEntriesData[1];
      $data['gj_entry_all_credit_ref_ids'] = $gjEntriesData[2];
      $data['gj_entry_desc_ref_id'] =  $gjEntriesData[3];
    }//End if condition
    //print_r($data);die();
    $res = dbQuery('post',$data,$po_so_amount_table);
    $ids[] = $res['id'];
    $insertedOrUpdatedId = $res['id'];
    #------------------------------------------//

    #Update status and link_ids_rows
    $status = ($amount <= 0) ? 'set' : '';
    $res = dbQuery("UPDATE $po_so_amount_table SET status = '$status', link_ids_rows = '".implode(',',$ids)."' WHERE id IN (".implode(',',$ids).")");

    $res['id'] = $insertedOrUpdatedId;
    return $res;
    //print_r($res);
 }//End function

 function amountTableSOReceive($soRefId,$trDate,$buyerId,$receiveAmount,$reRefId = false,$updateId = false,$rowIds = false,$gjEntriesData = false,$moduleRefId = 're_ref_id'){
  global $po_so_amount_table;
  global $so_table;

  #$moduleRefId could be re_ref_id or ch_ref_id

  if($updateId){
     #Reset status as empty before update anything because amount could be change in update and it could be pending again
     #Reset link_ids_rows also, avoid $updateId from link_ids_rows because so_number could be change, if it happen then this updated entry must not be link with previous linked entries 
     $rowIdsInsted = explode(',',$rowIds);
     $rowIdsInsted = remove_element_from_array_by_value($rowIdsInsted,$updateId);
     $rowIdsInsted = implode(',',$rowIdsInsted);
     #Select and Update in one connection to save time (Select is first because it give response or first query, and we don't need second query response)
     $res = dbQuery("
        SELECT id,amount_in,amount_out FROM $po_so_amount_table WHERE so_ref_id = '$soRefId' AND buyer_ref_id = '$buyerId' AND COALESCE($moduleRefId, '') != '$reRefId';
        UPDATE $po_so_amount_table SET status = '',link_ids_rows = '$rowIdsInsted' WHERE id IN ($rowIds);
     ");
  }else{
     $res = dbQuery("SELECT id,amount_in,amount_out FROM $po_so_amount_table WHERE so_ref_id = '$soRefId' AND buyer_ref_id = '$buyerId'");
  }//End if condition

  #Getting Remaining amount after payment
  $amountIn = 0;
  $amountOut = 0;
  $ids = array();
  foreach($res['data'] as $vl){
     $amountIn = $amountIn + (float) $vl['amount_in'];
     $amountOut = $amountOut + (float) $vl['amount_out'];
     $ids[] = $vl['id'];
  }//End foreach
  $amountIn = $amountIn + $receiveAmount;
  $amount = $amountOut - $amountIn;
  //---------------------------------------------//
  
  #Add RE Entry in DB -------------------------//
  //Getting missing data for re entry
  $soData = dbQuery("SELECT seller_as_company_ref_id AS company_ref_id,branch_ref_id,item_ref_id,variety_ref_id,origin_ref_id,ac_ref_id FROM $so_table WHERE id = '$soRefId'");
  $data = $soData['data'][0];
  unset($data['key']);
  //Mearege array 
  $data = array_merge(array('tr_date' => $trDate, 'id' => $updateId,'so_ref_id' => $soRefId, $moduleRefId => $reRefId, 'buyer_ref_id' => $buyerId, 'amount_in' => $receiveAmount), $data);
  if($gjEntriesData){
    $data['gj_log_ref_id'] = $gjEntriesData[0];
    $data['gj_entry_all_debit_ref_ids'] = $gjEntriesData[1];
    $data['gj_entry_all_credit_ref_ids'] = $gjEntriesData[2];
    $data['gj_entry_desc_ref_id'] =  $gjEntriesData[3];
  }//End if condition  
  // print_rp($data);
  // print_rp($ids);
  // die();
  $res = dbQuery('post',$data,$po_so_amount_table);
  // print_rp($res);
  $ids[] = $res['id'];
  $insertedOrUpdatedId = $res['id'];
  #------------------------------------------//

  #Update status and link_ids_rows
  $status = ($amount <= 0) ? 'set' : '';
  $res = dbQuery("UPDATE $po_so_amount_table SET status = '$status', link_ids_rows = '".implode(',',$ids)."' WHERE id IN (".implode(',',$ids).")");

  $res['id'] = $insertedOrUpdatedId;
  return $res;
  //print_r($res);
}//End function

  function getBuyer($col = 'id,ac_name'){
    global $coa_table;
    $res = dbQuery("SELECT $col FROM $coa_table WHERE ac_category_ref_id = '2'",array('reverse' => true));
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  // function getBroker($col = 'id,ac_name'){
  //   global $coa_table;
  //   $res = dbQuery("SELECT $col FROM $coa_table WHERE ac_category_ref_id = '3'",array('reverse' => true));
  //   if($res['status']){return $res['data'];}else{return array();}
  // }//End function
  
  // function getSeller($col = 'id,ac_name'){
  //   global $coa_table;
  //   $res = dbQuery("SELECT $col FROM $coa_table WHERE ac_category_ref_id = '1'",array('reverse' => true));
  //   if($res['status']){return $res['data'];}else{return array();}
  // }//End function

  function getCOACategory(){
    global $coa_account_category_table;
    $res = dbQuery("SELECT * FROM $coa_account_category_table");
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  function getAccountType(){
    global $coa_account_type_table;
    $res = dbQuery("SELECT id,type FROM $coa_account_type_table");
    if($res['status']){return $res['data'];}else{return array();}
  }//End function

  // function getDropdownList($listName = false){
  //   global $dropdown_table;
  //   $where = '';
  //   if($listName){$where = "WHERE list_name = '$listName'";}
  //   //echo "SELECT id AS value,name AS label FROM $dropdown_table $where";
  //   $res = dbQuery("SELECT id AS value,name AS label FROM $dropdown_table $where");
  //   if($res['status']){return $res['data'];}else{return array();}
  // }//End function

  function getDropdownNameById($id){
    global $dropdown_table;
    $res = dbQuery("SELECT name FROM $dropdown_table WHERE id = '$id'");
    if($res['status']){return $res['data'][0]['name'];}else{return '';}
  }//End function

  function checkMultiFieldValue($JSONData){
    $res = '';
    #If there is item details JSON
    if(isset($JSONData)){
      #Decode JSON into an array
      $itemJSON = json_decode($JSONData,true);
      $dataKyes = array_keys($itemJSON);
      #Check if item is selected or not
      $res = empty($itemJSON[$dataKyes[0]][0]) ? false : true;
    }else{
      $res = false;
    }//End if condition
    return $res;
  }//End function

  function checkExistsDataInDB($tableName,$conditionArray,$infoMsg = 'Data already exists',$infoTitle = 'Info',$skipId = false){
    #$conditionArray is multidymential array each array has column and value
    $where = array();
    // foreach($conditionArray as $value){$where[] = $value[0]." LIKE '%".$value[1]."%'";}//End foreach
    foreach($conditionArray as $value){$where[] = $value[0]." = '".$value[1]."'";}//End foreach
    $query = "SELECT id, COUNT(id) AS Records from $tableName WHERE (".implode(' AND ',$where).")";
    if($skipId){$query .= " AND id != '$skipId'";}//Skip id for update record
    //echo $query;
    $res = dbQuery($query,array('noRecordMsg' => true));
    $response = array();
    if($res['status'] AND $res['data'][0]['Records'] !== '0'){
      #Set '{count}' variable
      $infoMsg    = str_replace('{count}',$res['data'][0]['Records'],$infoMsg);
      $infoTitle  = str_replace('{count}',$res['data'][0]['Records'],$infoTitle);
      $response['status'] = true;
      $response['infoTitle'] = $infoTitle;
      $response['infoMsg'] = $infoMsg;
      $response['duplicateData'] = true;
      $response['id'] = $res['data'][0]['id'];
      $response['count'] = $res['data'][0]['Records'];
    }else{
      $response['status'] = false;
    }//End if condition
    #If duplicate found just stop executaion and send Error
    if($response['status']){echo json_encode($response);die();};
  }//End function

  function getBrokerNameAndTypeMultiFieldJSON($data){
    global $coa_table;
    global $dropdown_table;
    if($data){
      #Get Broker Name and Brokery Type
      $data = json_decode($data,true);
      $broker = $data['broker_ref_id'];
      if(@$broker[1]){
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        $brokerName = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN (".implode(',',array_unique($data['broker_ref_id'])).")");
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        $brokeryType = dbQuery("SELECT id,name FROM $dropdown_table WHERE id IN (".implode(',',array_unique($data['brokery_type_ref_id'])).")");
        foreach($broker as $key => $value){
          //print_r($data[$key]);
          #Broker Name
          $brokerNameIndex = search_array_in_multidimensional($brokerName['data'],'id',$value);
          $data['broker_name'][$key] = $brokerName['data'][$brokerNameIndex]['ac_name'];
          #Brokert Type
          $brokeryTypeIndex = search_array_in_multidimensional($brokeryType['data'],'id',$data['brokery_type_ref_id'][$key]);
          $data['brokery_type'][$key] = $brokeryType['data'][$brokeryTypeIndex]['name'];
        }//End foreach
      }else{
        $data = array();
      }//End if condition
    }else{
      $data = array();
    }//End if condition
    return $data;
  }//End function

  function getOnAccountNameAndTypeMultiFieldJSON($data){
    global $coa_table;
    global $dropdown_table;
    if($data){
      #Get Real Buyer Name and Type
      $data = json_decode($data,true);
      //print_r($data);die();
      $buyer = $data['on_account_of'];
      if($buyer[1]){

        $buyerIds = $data['on_account_of'];
        $typeId = $data['on_account_type'];
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        $buyersName = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN (".implode(',',array_unique($buyerIds)).")");
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        $typeName = dbQuery("SELECT id,name FROM $dropdown_table WHERE id IN (".implode(',',array_unique($typeId)).")");
      
        foreach($buyer as $key => $value){
          #Buyer Name
          $buyerNameIndex = search_array_in_multidimensional($buyersName['data'],'id',$value);
          $data['on_account_name'][$key] = $buyersName['data'][$buyerNameIndex]['ac_name'];
          #Buyer Amount Type
          $reduceTypeIndex = search_array_in_multidimensional($typeName['data'],'id',$data['on_account_type'][$key]);
          $data['on_account_amount'][$key] = $typeName['data'][$reduceTypeIndex]['name'];
        }//End foreach
      }else{
        $data = array();
      }//End if condition
    }else{
      $data = array();
    }//End if condition
    //print_r($data);die();
    return $data;
  }//End function

  function getOnAccountReduceNameAndTypeFromJSON($data){
    global $coa_table;
    global $dropdown_table;
    if($data){
      #Get Real Buyer Name and Type
      $data = json_decode($data,true);
      $ids = get_single_array_form_multidimensional_array_by_key($data,array('id','reduceType'));
      //print_r($ids);
      $buyerIds = $ids['id'];
      $typeId = $ids['reduceType'];
      #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
      $buyersName = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN (".implode(',',array_unique($buyerIds)).")");
      #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
      $typeName = dbQuery("SELECT id,name FROM $dropdown_table WHERE id IN (".implode(',',array_unique($typeId)).")");
      foreach($data as $key => $value){
        #Buyer Name
        $buyerNameIndex = search_array_in_multidimensional($buyersName['data'],'id',$value['id']);
        $data[$key]['buyerName'] = $buyersName['data'][$buyerNameIndex]['ac_name'];
        #Reduce Type Name
        $reduceTypeIndex = search_array_in_multidimensional($typeName['data'],'id',$value['reduceType']);
        $data[$key]['reduceTypeName'] = $typeName['data'][$reduceTypeIndex]['name'];
      }//End foreach
    }else{
      $data = array();
    }//End if condition
    return $data;
  }//End function

  function getDeliveryMethidNameMultiFieldJSON($data){
    global $coa_table;
    //print_r($data);
    if($data AND $data !== '[]'){
      $data = json_decode($data,true);
      $nested = @$data['nested'];
      unset($data['nested']);
      $bb = $data['delivery_from'];
      if($bb[1]){

        //Getting all buyer ids -----------------------------------------------------------------------//
        $delFromIds = $data['delivery_from'];
        //Getting all buyers id from nested array
        if($nested){
          foreach($nested as $key => $value){$delFromIds[] = implode(',',$value['delivery_from_nes'.$key]);}
          $delFromIds = implode(',',$delFromIds);
          $delFromIds = explode(',',$delFromIds);
        }//End if condition
        //print_r($delFromIds);die();
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        $buyersName = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN (". implode(',',array_unique($delFromIds)).")");
        $buyersName = $buyersName['data'];
        //print_r($buyersName);die();
        //----------------------------------------------------------------------------------------------//

        foreach($bb as $key => $value){
          $buyerNameIndex = search_array_in_multidimensional($buyersName,'id',$value);
          $data['delivery_from_name'][$key] = $buyersName[$buyerNameIndex]['ac_name'];
        }//End foreach
        if($nested){
          $data['nested'] = $nested;
          foreach($nested as $key => $value){
            foreach($value['delivery_from_nes'.$key] as $k => $v){
              $buyerNameIndex = search_array_in_multidimensional($buyersName,'id',$v);
              $br = dbQuery("SELECT ac_name FROM $coa_table WHERE id = '$v'");
              $data['nested'][$key]['delivery_from_name_nes'.$key][$k] = $buyersName[$buyerNameIndex]['ac_name'];;
            }//End foreach
          }//End foreach
        }//End if condition
      }else{
        $data = array();
      }//End if condition
    }else{
      $data = array();
    }//End if condition
    return $data;
  }//End function

  function getItemNameModelVarietyBrandMultiFieldJSON($data){
    global $list_item_table;
    global $list_model_table;
    global $list_variety_table;
    global $list_brand_table;
  
    #Get Broker Name and Brokery Type
    $data = json_decode($data,true);
    $item = $data['item_ref_id'];
    $model = $data['model_ref_id'];
    $variety = $data['variety_ref_id'];
    $brand = $data['brand_ref_id'];
      
      $itemName = dbQuery("SELECT id,item_name FROM $list_item_table WHERE id IN (".implode(',',array_unique($data['item_ref_id'])).")");
      $modelName = dbQuery("SELECT id,model_title FROM $list_model_table WHERE id IN (".implode(',',array_unique($data['model_ref_id'])).")");
      $varietyName = dbQuery("SELECT id,variety_title FROM $list_variety_table WHERE id IN (".implode(',',array_unique($data['variety_ref_id'])).")");
      $brandName = dbQuery("SELECT id,brand FROM $list_brand_table WHERE id IN (".implode(',',array_unique($data['brand_ref_id'])).")");
  
      //$brokeryType = dbQuery("SELECT id,name FROM $dropdown_table WHERE id IN (".implode(',',array_unique($data['brokery_type_ref_id'])).")");
      foreach($item as $key => $value){
        #Item Name
        $itemNameIndex = search_array_in_multidimensional($itemName['data'],'id',$value);
        $data['item_name'][$key] = $itemName['data'][$itemNameIndex]['item_name'];
        #Model Name
        $modelNameIndex = search_array_in_multidimensional($modelName['data'],'id',$data['model_ref_id'][$key]);
        $data['model_name'][$key] = $modelName['data'][$modelNameIndex]['model_title'];
        #Variety Name
        $varietyNameIndex = search_array_in_multidimensional($varietyName['data'],'id',$data['variety_ref_id'][$key]);
        $data['variety_name'][$key] = $varietyName['data'][$varietyNameIndex]['variety_title'];
        #Brand Name
        $brandNameIndex = search_array_in_multidimensional($brandName['data'],'id',$data['brand_ref_id'][$key]);
        $data['brand_name'][$key] = $brandName['data'][$brandNameIndex]['brand'];
      }//End foreach
  
    return $data;
  }//End function
  
  function getLotNumberMultiFieldJSON($data){
    global $lot_list_table;
    if($data AND $data !== '[]'){
      #Get Broker Name and Brokery Type
      $data = json_decode($data,true);
      $lot = $data['lot_ref_id'];
      foreach($lot as $key => $value){
        #Broker Name
        $br = dbQuery("SELECT lot_number FROM $lot_list_table WHERE id = '$value'");
        $data['lot_number'][$key] = $br['data'][0]['lot_number'];
      }//End foreach
    }else{
      $data = array();
    }//End if condition
    return $data;
  }//End function

  function getSOIMNumberCHMultiFieldJSON($data,$soIm){
    global $so_table,$im_table,$list_general_bank_table;
    if($data AND $soIm){
      #Get SO / IM Name
      $data = json_decode($data,true);
      if($soIm == 'SO'){
          $tableName = $so_table;
          $col = 'id,so_number AS number';
      }else{
          $tableName = $im_table;
          $col = 'id,im_number AS number';   
      }//End if condition
      $number = $data['so_im_number'];
      
      if($number[1]){
        #SELECT so/im number FROM $coa_table WHERE id IN ('8','9','23','25');
        $dt = dbQuery("SELECT $col FROM $tableName WHERE id IN (".implode(',',$data['so_im_number']).")");
        #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
        @$bankName = dbQuery("SELECT id,bank_title FROM $list_general_bank_table WHERE id IN (".implode(',',array_unique($data['cheque_bank_ref_id'])).")");
        // print_rp($bankName);
        foreach($data['so_im_number'] as $key => $value){
          #SO/IM Name
          $index = search_array_in_multidimensional($dt['data'],'id',$value);
          $data['so_im_number'][$key] = $dt['data'][$index]['number'];
          $data['cheque_date'][$key] = date('d-m-Y',strtotime($data['cheque_date'][$key]));
          $data['amount'][$key] = addDefaultDecimal($data['amount'][$key],true);
          #Bank Name
          if(@$data['cheque_bank_ref_id'][$key]){
          $bankNameIndex = search_array_in_multidimensional($bankName['data'],'id',$data['cheque_bank_ref_id'][$key]);
          $data['bank_name'][$key] = $bankName['data'][$bankNameIndex]['bank_title'];
          }else{
            $data['bank_name'][$key] = '-';
          }//End if condition
        }//End foreach

      }else{
        $data = array();
      }//End if condition
    }else{
      $data = '';
    }//End if condition
    return $data;
  }//End function

  function getPOIMNumberCHMultiFieldJSON($data,$poIm){
    global $po_table;
    global $im_table;
    if($data AND $poIm){
      #Get PO / IM Name
      $data = json_decode($data,true);
      if($poIm == 'PO'){
          $tableName = $po_table;
          $col = 'id,po_number AS number';
      }else{
          $tableName = $im_table;
          $col = 'id,im_number AS number';   
      }//End if condition
      $number = $data['po_im_number'];
      
      if($number[1]){
        #SELECT so/im number FROM $coa_table WHERE id IN ('8','9','23','25');
        $dt = dbQuery("SELECT $col FROM $tableName WHERE id IN (".implode(',',$data['po_im_number']).")");
                  
        foreach($data['po_im_number'] as $key => $value){
          #SO/IM Name
          $index = search_array_in_multidimensional($dt['data'],'id',$value);
          $data['po_im_number'][$key] = $dt['data'][$index]['number'];
        }//End foreach

      }else{
        $data = array();
      }//End if condition
    }else{
      $data = '';
    }//End if condition
    return $data;
  }//End function

  function getPORemainingQuantity($id){
    global $po_table;
    global $por_table;
    #GET PO quantity
    $pod = dbQuery("SELECT quantity FROM $po_table WHERE id = '$id'");
    $pod = $pod['data'][0]['quantity'];
    #GET POR Quantity
    $pord = dbQuery("SELECT lot_quantity,cross_sor_quantity FROM $por_table WHERE po_ref_id = '$id'");
    $recQuantity = array();
    foreach($pord['data'] as $value){$recQuantity[] = $value['cross_sor_quantity'] ? $value['cross_sor_quantity'] : array_sum(explode(',',$value['lot_quantity']));}//End foreach
    #Return difference between PO and POR
    return ($pod - array_sum($recQuantity));
 }//End Function

 function getSORemainingQuantity($id){
  global $so_table;
  global $sor_table;
  #GET PO quantity
  $sod = dbQuery("SELECT quantity FROM $so_table WHERE id = '$id'");
  $sod = $sod['data'][0]['quantity'];
  #GET POR Quantity
  $sord = dbQuery("SELECT lot_quantity,cross_por_quantity FROM $sor_table WHERE so_ref_id = '$id'");
  $payQuantity = array();
  foreach($sord['data'] as $value){$payQuantity[] = $value['cross_por_quantity'] ? $value['cross_por_quantity'] : array_sum(explode(',',$value['lot_quantity']));}//End foreach
  #Return difference between SO and SOR
  return ($sod - array_sum($payQuantity));
}//End Function

function addDefaultDecimalCommaSeparatedAmounts($amountsCommaSeparated, $separator = ','){
  if($amountsCommaSeparated){
    $d = explode(',',$amountsCommaSeparated);
    foreach($d as $k => $v){$d[$k] = addDefaultDecimal($d[$k],true);}//End foreach
    $amountsCommaSeparated = implode($separator,$d);
  }//End if condition
  return $amountsCommaSeparated;
}//End function

 function maxLengthArray($arr1,$arr2){
  if(sizeof($arr1) > sizeof($arr2)){
    return $arr1;
  }else{
    return $arr2;
  }//End if condition
 }//End function

 function makeGJEntries($gjArr){
  //print_r($gjArr);
  global $gj_log_table;
  global $gj_entries_table;
  #Getting Total of Debit and Credit
  $totalDebit = 0;
  foreach ($gjArr['debit'] as $item) {$totalDebit += (float) $item[1];}
  $totalCredit = 0;
  foreach ($gjArr['credit'] as $item) {$totalCredit += (float) $item[1];}
  if((float) $totalDebit !== (float) $totalCredit){return array('status' => false, 'errorMsg' => 'Debit Credit are not equal');}//End if condition
  #Separating debit and credit array
  $debitArr = $gjArr['debit'];
  $creditArr = $gjArr['credit'];
  unset($gjArr['debit']);
  unset($gjArr['credit']);
  #Set essential values
  
  $gjArr['amount'] = $totalDebit;

  if(@$gjArr['id']){
      $onAcIds = dbQuery("SELECT id,debit,credit FROM $gj_entries_table WHERE gj_log_ref_id = '".$gjArr['id']."'");
      $where = array();
      foreach($onAcIds['data'] as $vl){$where[] = "id = '".$vl['id']."'";}//End foreach
      dbQuery("DELETE FROM $gj_entries_table WHERE ".implode(' OR ',$where));
  }else{
    $gjArr['voucher_no'] = getNewVoucherNumber();
  }//End if condition
  //print_r($updateIds);

  #Make entry in GJ table
  $res = dbQuery('post', $gjArr, $gj_log_table);
  $gj_log_ref_id = $res['id'];
  #Skip cols for dbQuery function
  $skipCol = 'inserted_date,inserted_time,inserted_by,updated_date,updated_time,updated_by';
  $debitCreditRes = array();
  #Inserting Debit rows
  foreach($debitArr as $k => $vl){
     if($vl[1]){
        $res = dbQuery('post', 
          array(
            'gj_log_ref_id' => $gj_log_ref_id,
            'account_ref_id' => $vl[0],
            'debit' => $vl[1],
            'description' => $vl[2],
            'gj_date' => @$gjArr['gj_date'],
            'gj_ref_no' => @$gjArr['gj_ref_no'],
            'gj_cross_ref_no' => @$gjArr['gj_cross_ref_no'],
            'gj_ref_id' => @$gjArr['gj_ref_id'],
            'po_ref_id' => @$gjArr['po_ref_id'],
            'por_ref_id' => @$gjArr['por_ref_id'],
            'so_ref_no' => @$gjArr['so_ref_no'],
            'so_ref_id' => @$gjArr['so_ref_id'],
            'sor_ref_id' => @$gjArr['sor_ref_id'],
            'py_ref_id' => @$gjArr['py_ref_id'],
            're_ref_id' => @$gjArr['re_ref_id'],
            'ch_ref_id' => @$gjArr['ch_ref_id'],
            'company_ref_id' => @$gjArr['company_ref_id'],
            'branch_ref_id' => @$gjArr['branch_ref_id'],
            'is_default_company' => @$gjArr['is_default_company']
          ),
         $gj_entries_table,$skipCol);
        $debitCreditRes['debit_ids'][] = $res['id'];
     }//End if condition
  }//End foreach
  #Inserting Credit rows
  $creditRes = array();
  foreach($creditArr as $k => $vl){
     if($vl[1]){
        $res = dbQuery('post', 
        array(
          'gj_log_ref_id' => $gj_log_ref_id,'account_ref_id' => $vl[0],'credit' => $vl[1],'description' => $vl[2],
          'gj_date' => @$gjArr['gj_date'],
          'gj_ref_no' => @$gjArr['gj_ref_no'],
          'gj_cross_ref_no' => @$gjArr['gj_cross_ref_no'],
          'gj_ref_id' => @$gjArr['gj_ref_id'],
          'po_ref_id' => @$gjArr['po_ref_id'],
          'por_ref_id' => @$gjArr['por_ref_id'],
          'so_ref_no' => @$gjArr['so_ref_no'],
          'so_ref_id' => @$gjArr['so_ref_id'],
          'sor_ref_id' => @$gjArr['sor_ref_id'],
          'py_ref_id' => @$gjArr['py_ref_id'],
          're_ref_id' => @$gjArr['re_ref_id'],
          'ch_ref_id' => @$gjArr['ch_ref_id'],
          'company_ref_id' => @$gjArr['company_ref_id'],
          'branch_ref_id' => @$gjArr['branch_ref_id'],
          'is_default_company' => @$gjArr['is_default_company']
        ), $gj_entries_table,$skipCol);
        $debitCreditRes['credit_ids'][] = $res['id'];
     }//End if condition
  }//End foreach
  return array('status' => true, 'id' => $gj_log_ref_id, 'ids' => $debitCreditRes);
}//End function

function getVarietyByItemAndContract($acId,$itemId){
  global $po_table,$list_variety_table,$coa_table;
  $res = dbQuery("
    SELECT vr.id,vr.variety_title
    FROM $po_table AS pt
    INNER JOIN $list_variety_table AS vr
    ON pt.variety_ref_id = vr.id 
    WHERE pt.ac_ref_id = '$acId' AND pt.item_ref_id LIKE '$itemId%' AND COALESCE(pt.quantity_close, '') != 'true'
  ");
  //@ Get Variety from COA Directly if there is Opening Stock
  $coaDt = @dbQuery("
    SELECT 
    variety_ref_id
    FROM $coa_table
    WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != '' AND id = '$acId'
  ")['data'][0]['variety_ref_id'];
  // print_rp($coaDt);
  if($coaDt){
    $coaDt = implode(',',array_unique(explode(',', $coaDt)));
    // echo "SELECT id,variety_title FROM $list_variety_table WHERE id IN (" . $coaDt . ")";
    $coaDt = dbQuery("SELECT id,variety_title FROM $list_variety_table WHERE id IN (" . $coaDt . ") AND item_ref_id = '$itemId'")['data'];
    $res['data'] = array_merge($res['data'], $coaDt);
  }//End if condition
  //@Reset key
  $res['data'] = resetKeyValueOfMultiArray($res['data']);
  $res['data'] = array_unique_multidimensional_by_key($res['data'],'id');
  return $res;
}//End function

function getOriginByVarietyItemAndContract($acId,$itemId,$vrid){
  global $po_table,$list_origin_table,$coa_table;
  $res = dbQuery("
    SELECT ori.id, ori.origin
    FROM $po_table AS pt
    INNER JOIN $list_origin_table AS ori
    ON pt.origin_ref_id = ori.id 
    WHERE pt.ac_ref_id = '$acId' AND pt.item_ref_id LIKE '$itemId%' AND pt.variety_ref_id LIKE '$vrid%' AND COALESCE(pt.quantity_close, '') != 'true'
  ");

  //@ Get Origin from COA Directly if there is Opening Stock
  $coaDt = @dbQuery("
    SELECT 
    item_ref_id,variety_ref_id,origin_ref_id
    FROM $coa_table
    WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != '' AND id = '$acId'
  ")['data'][0];
  if($coaDt){
    //? Get Exact Origin Id according to Item and Variety Id
    $item = explode(',', $coaDt['item_ref_id']);
    $variety = explode(',', $coaDt['variety_ref_id']);
    $origin = explode(',', $coaDt['origin_ref_id']);
    $originIds = array();
    foreach($item as $k => $vl){
      if($itemId === $vl AND $vrid === $variety[$k]){$originIds[] = $origin[$k];}//Endif condition
    }//End foreach
    //?====================================================//    
    $coaDt = implode(',',array_unique($originIds));
    $coaDt = dbQuery("SELECT id,origin FROM $list_origin_table WHERE id IN (" . $coaDt . ")")['data'];
    $res['data'] = array_merge($res['data'], $coaDt);
  }//End if condition
  //@Reset key
  $res['data'] = resetKeyValueOfMultiArray($res['data']);
  $res['data'] = array_unique_multidimensional_by_key($res['data'],'id');
  return $res;
}//End function

function getCompanyByVarietyItemOriginAndContract($acId,$itemId,$vrid,$orid){
  global $po_table,$companies_table, $branches_table,$coa_table;
  $res = dbQuery("
     SELECT co.id, co.company_name, br.id AS brId, br.branch
     FROM $po_table AS pt
     INNER JOIN $companies_table AS co ON pt.buyer_as_company_ref_id = co.id
     LEFT JOIN $branches_table AS br ON pt.branch_ref_id = br.id
     WHERE pt.ac_ref_id = '$acId' AND pt.item_ref_id LIKE '$itemId%' AND pt.variety_ref_id LIKE '$vrid%' AND pt.origin_ref_id LIKE '$orid%' AND COALESCE(pt.quantity_close, '') != 'true'
     GROUP BY co.company_name
  ");

  //@ Get Company from COA Directly if there is Opening Stock
  $coaDt = @dbQuery("
    SELECT 
    item_ref_id,variety_ref_id,origin_ref_id,company_ref_id
    FROM $coa_table
    WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != '' AND id = '$acId'
  ")['data'][0];
  if($coaDt){
    //? Get Exact Company and Branch Id according to Item, Variety and Origin Id
    $item = explode(',', $coaDt['item_ref_id']);
    $variety = explode(',', $coaDt['variety_ref_id']);
    $origin = explode(',', $coaDt['origin_ref_id']);
    $company = explode(',', $coaDt['company_ref_id']);
    $companyIds = array();
    $branchIds = array();
    foreach($item as $k => $vl){
      if($itemId === $vl AND $vrid === $variety[$k] AND $orid === $origin[$k]){
        $co = explode('=>', $company[$k]);
        $companyIds[] = $co[0];
        $branchIds[] = @$co[1];
      }//Endif condition
    }//End foreach
    // print_rp($companyIds);
    // print_rp($branchIds);
    //?====================================================//    
    //@Getting Company Data
    $comDt = implode(',',array_unique($companyIds));
    $comDt = dbQuery("SELECT id,company_name FROM $companies_table WHERE id IN (" . $comDt . ")",array('indexAsId' => 'id'))['data'];
    //@Set Branch Ids and Get Branch Data
    $brIds = array();
    foreach ($branchIds as $value) {
      if ($value) {$brIds[] = $value;}//End if condition
    }//End foreach
    //? Branch ids available the get data from DB
    $brDt = array();
    if(sizeof($brIds) > 0){
      //?Getting Branches Data
      $brDt = implode(',',array_unique($brIds));
      $brDt = dbQuery("SELECT id,branch FROM $branches_table WHERE id IN (" . $brDt . ")",array('indexAsId' => 'id'))['data'];
    }//End if condition
    //@ SEt or Merge Company and Branch Data
    $coaDt = array();
    foreach ($companyIds as $key => $value) {
      $k = $comDt[$value];
      $k['brId'] = @$brDt[$branchIds[$key]]['id'];
      $k['branch'] = @$brDt[$branchIds[$key]]['branch'];
      $coaDt[] = $k;
    }//End foreach
    $coaDt = array_unique_multidimensional($coaDt);
    $res['data'] = array_merge($res['data'], $coaDt);
  }//End if condition
  //@Reset key
  $res['data'] = resetKeyValueOfMultiArray($res['data']);
  $res['data'] = array_unique_multidimensional($res['data']);
  // $res['data'] = array_unique_multidimensional_by_key($res['data'],'id');

  foreach($res['data'] as $k => $v){
    if($v['brId']){
      $v['id'] = $v['id'].'=>'.$v['brId'];
      $v['company_name'] = $v['company_name'].' - ('.$v['branch'].')';
    }else{
      $v['id'] = $v['id'].'=>';
      // $v['company_name'] = $v['company_name'];
    }//End if condition
    $res['data'][$k] = $v;
  }//End foreach
  // print_r($res['data']);
  return $res;
}//End function

function getOnAccountByCompanyOriginVarietyItemAndContractPO($acId,$itemId,$vrid,$orid,$coid,$brid){
  global $po_table,$coa_table,$lot_quantity_table;
  $coid = explode('=>',$coid)[0];
  $brid = ($brid == 'false') ? '' : $brid;

  $data = dbQuery("SELECT id AS po_id,po_number,quantity,on_account_ref_id,on_account_type_ref_id,on_account_value FROM $po_table WHERE ac_ref_id = '$acId' AND item_ref_id LIKE '$itemId%' AND variety_ref_id LIKE '$vrid%' AND origin_ref_id LIKE '$orid%' AND buyer_as_company_ref_id = '$coid' AND COALESCE(branch_ref_id, '') = '$brid' AND COALESCE(quantity_close, '') != 'true'")['data'];
  // print_rp($data);
  
  //@ Get adjusted stock stock =================================================================//  
  $adjustment = dbQuery("SELECT quantity_in,quantity_out FROM $lot_quantity_table WHERE ac_ref_id = '$acId' AND item_ref_id = '$itemId' AND variety_ref_id = '$vrid' AND origin_ref_id = '$orid' AND po_ref_id = '".$data[0]['po_id']."' AND status = 'adjustment'");  
  //? If adjusted stock available then marge it with quantity and On Account Equally
  if(sizeof($adjustment['data']) > 0){
    // print_rp($adjustment);
    $oav = explode(',',$data[0]['on_account_value']);
    foreach($adjustment['data'] as $vl){
      if($vl['quantity_in']){
        $data[0]['quantity'] = $data[0]['quantity'] + $vl['quantity_in'];
        $vl['quantity_in'] = ((float) $vl['quantity_in'] / sizeof($oav));
        foreach ($oav as $k => $v) {$oav[$k] = (float) $oav[$k] + $vl['quantity_in'];}//End foreach
      }//End if condition
      if($vl['quantity_out']){
        $data[0]['quantity'] = $data[0]['quantity'] - $vl['quantity_out'];
        $vl['quantity_out'] = ((float) $vl['quantity_out'] / sizeof($oav));
        foreach ($oav as $k => $v) {$oav[$k] = (float) $oav[$k] - $vl['quantity_out'];}//End foreach
      }//End if condition
    }//End foreach
    $data[0]['on_account_value'] = implode(',',$oav);
  }//End if condition
  // print_rp($data);
  //@===============================================================================================//
  
  //@ Get On Account and Qty from COA Directly if there is Opening Stock
  $coaDt = @dbQuery("
    SELECT 
    item_ref_id,variety_ref_id,origin_ref_id,company_ref_id,on_account_ref_id,op_stock_qty
    FROM $coa_table
    WHERE COALESCE(quantity_close,'') != 'true' AND COALESCE(lot_qty_table_ref_ids,'') != '' AND id = '$acId'
  ")['data'][0];
  // print_rp($coaDt);
  if($coaDt){
    //? Get Exact On Account and Qty according to Item, Variety, Origin, Company and Branch Id
    $item = explode(',', $coaDt['item_ref_id']);
    $variety = explode(',', $coaDt['variety_ref_id']);
    $origin = explode(',', $coaDt['origin_ref_id']);
    $company = explode(',', $coaDt['company_ref_id']);
    $stock = explode(',', $coaDt['op_stock_qty']);
    $onAccount = explode(',', $coaDt['on_account_ref_id']);
    $branch = array();
    foreach ($company as $k => $value) {
      $dt = explode('=>', $value);
      $company[$k] = $dt[0];
      $branch[$k] = @$dt[1] ? $dt[1] : 'false';
    }//End foreach
    $onAccountData = array();
    foreach($item as $k => $vl){
      $branId = $brid ? $brid : 'false';
      if($itemId === $vl AND $vrid === $variety[$k] AND $orid === $origin[$k] AND $coid === $company[$k] AND $branId === $branch[$k]){
        $onAccountData[] = array(
          'quantity' => $stock[$k],
          'on_account_ref_id' => $onAccount[$k],
          'on_account_type_ref_id' => '10',//@ Type Quantity
          'on_account_value' => $stock[$k]
        );
      }//Endif condition
    }//End foreach
    $data = array_merge($data, $onAccountData);
  }//End if condition
  //@Reset key
  $data = resetKeyValueOfMultiArray($data);

  //@#Get Buyer total quantity
  $arr = array();
  $buyerIds = array();
  foreach ($data as $row) {
    // print_r($row);
    foreach(explode(',',$row['on_account_ref_id']) as $ky => $vl){
      // print_r($vl);
      $buyerIds[] = $vl;
      if(explode(',',$row['on_account_type_ref_id'])[$ky] === '9'){#if it has percentage then canculate amount
        $arr[$vl] = @$arr[$vl] + percentToAmountFoOnAccount(explode(',',$row['on_account_value'])[$ky],$row['quantity']);
      }else{
        $arr[$vl] = @$arr[$vl] + explode(',',$row['on_account_value'])[$ky];
      }//End if condition
    }//End foreach
  }//End foreach
  // while($row = $pdo_res['data']->fetch()){
  // }//End while loop
  // print_rp($arr);
  #Get Buyers name by their ids
  #SELECT id,ac_name FROM $coa_table WHERE id IN ('8','9','23','25');
  $buyerIds = sizeof($buyerIds) > 0 ? implode(',',array_unique($buyerIds)) : "''";
  $res = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN (".$buyerIds.")");
  #Add buyer total quantity into buyer array
  foreach($res['data'] as $ky => $vl){$res['data'][$ky]['quantity'] = $arr[$vl['id']];}//End foreach
  // print_rp($res);
  #Set Total quantity 
  $data = array();
  $data['totalQuantity'] = multidimensional_array_sum_by_key($res['data'],'quantity');
  $data['onAccountList'] = $res['data'];
  $res['data'] = $data;
  // print_rp($res);
  return $res;
}//End function

function percentToAmountFoOnAccount($percent,$totalAmount){
  return $totalAmount * $percent / 100;
}//End function

function checkArrSingleLength($arr){
  if(isset($arr['data'])){$arr = $arr['data'];}
  if(sizeof($arr) === 1){
     return true;
  }else{
     return false;
  }//End if condition
}//End function

function brokeryVariablesSetForGJNarration($trData,$brokeryVarName = 'brokery',$justFixedBrokery = false){
  $trData['brokery'] = (gettype($trData[$brokeryVarName]) === 'array') ? $trData[$brokeryVarName] : json_decode($trData[$brokeryVarName],true);
  //@ If brokery details is exists the process farther
  if($trData['brokery']){

    if($justFixedBrokery){
      foreach($trData['brokery']['brokery_type_ref_id'] as $k => $v){
        if($v !== '4'){
          #Unset and reset index starting from 1
          unset($trData['brokery']['broker_name'][$k]);
          $trData['brokery']['broker_name'] = array_values($trData['brokery']['broker_name']);
          array_unshift($trData['brokery']['broker_name'],"");
          unset($trData['brokery']['broker_name'][0]);
          #Unset and reset index starting from 1
          unset($trData['brokery']['brokery'][$k]);
          $trData['brokery']['brokery'] = array_values($trData['brokery']['brokery']);
          array_unshift($trData['brokery']['brokery'],"");
          unset($trData['brokery']['brokery'][0]);
          #Unset and reset index starting from 1
          unset($trData['brokery']['brokery_type'][$k]);
          $trData['brokery']['brokery_type'] = array_values($trData['brokery']['brokery_type']);
          array_unshift($trData['brokery']['brokery_type'],"");
          unset($trData['brokery']['brokery_type'][0]);
        }//End if condition
      }//End foreach
    }//End if condition
    unset($trData['brokery']['broker_ref_id']);
    unset($trData['brokery']['brokery_type_ref_id']);
    unset($trData['brokery']['brokery_cal']);
    foreach($trData['brokery']['broker_name'] as $k => $v){
      $trData['broker_name_'.$k] = $v;
      $trData['broker_type_'.$k] = $trData['brokery']['brokery_type'][$k];
      $trData['broker_rate_'.$k] = $trData['brokery']['brokery'][$k];
    }//End foreach
    $trData['broker_name'] = implode(', ',$trData['brokery']['broker_name']);
    $trData['broker_type'] = implode(', ',$trData['brokery']['brokery_type']);
    $trData['broker_rate'] = implode(', ',$trData['brokery']['brokery']);

  }//End if condition
  // print_rp($trData['brokery']);die();
  return $trData;
}//End function

function calculateBrokeryAndSukriPOSO($brokeryDetailsJSON,$amount,$bags,$selectedQty,$sukriAllow,$sukriType,$sukriRatio,$sukriFixed,$totalQuantity){
  if (!$brokeryDetailsJSON) { return false; }

  if(is_array($brokeryDetailsJSON)){
    $brokeryDetails = $brokeryDetailsJSON;
  }else{
    $brokeryDetails = json_decode($brokeryDetailsJSON,true);
  }//End if condition
  // print_r($brokeryDetails);
  $brokerCount = sizeof($brokeryDetails['broker_ref_id']);
  $fixedSukriPerBorkerAmount = false;
  if($sukriAllow === 'true' AND $sukriType === '2'){//Fixed sukri
      $perFixed = ($sukriFixed / $totalQuantity);
      $currentFixedSukri = ($perFixed * $selectedQty);
      $fixedSukriPerBorkerAmount = ($currentFixedSukri / $brokerCount);
  }//End if condition

  $brokeryDetails['broker_cal'] = array();
  $brokeryDetails['sukri_cal'] =array();
  $brokeryDetails['broker_cal_decimal'] = array();
  $brokeryDetails['sukri_cal_decimal'] = array();

  $brokery = array();
  $brokeryDecimal = array();
  $sukri = array();
  $sukriDecimal = array();
  $calAmount = 0;
  foreach(array_keys($brokeryDetails['broker_ref_id']) as $i => $item){
      if ($brokeryDetails['brokery_type_ref_id'][$item] === '3') {//Percentage
        $calAmount = ($amount * $brokeryDetails['brokery'][$item]) / 100;
      }//End if condition
      if ($brokeryDetails['brokery_type_ref_id'][$item] === '2') {//Per kg rate
        $calAmount = $selectedQty * $brokeryDetails['brokery'][$item];
      }//End if condition
      if ($brokeryDetails['brokery_type_ref_id'][$item] === '4') {//Fixed Amount
        $brokeryRatio = (($selectedQty / $totalQuantity) * 100);
        $calAmount = (($brokeryDetails['brokery'][$item] * $brokeryRatio) / 100);
        if($calAmount > $brokeryDetails['brokery'][$item]){$calAmount = $brokeryDetails['brokery'][$item];}//End if condition
      }//End if condition
      if ($brokeryDetails['brokery_type_ref_id'][$item] === '1') {//Per Bags
        $calAmount = $bags * $brokeryDetails['brokery'][$item];
      }//End if condition

      $brokery[$i] = $calAmount;
      $brokeryDecimal[$i] = addDefaultDecimal($brokery[$i],true);

      $brokeryDetails['broker_cal'][$item] = $calAmount;
      $brokeryDetails['broker_cal_decimal'][$item] = $brokeryDecimal[$i];

      if($sukriAllow === 'true'){
        $sukri[$i] = $fixedSukriPerBorkerAmount ? $fixedSukriPerBorkerAmount : (((float) $brokeryDecimal[$i] * (float) $sukriRatio) / 100);
        $sukriDecimal[$i] = addDefaultDecimal($sukri[$i],true);
        $brokeryDetails['sukri_cal'][$item] = $fixedSukriPerBorkerAmount ? $fixedSukriPerBorkerAmount : (($calAmount * $sukriRatio) / 100);
        $brokeryDetails['sukri_cal_decimal'][$item] = $sukriDecimal[$i];
      }else{
        $brokeryDetails['sukri_cal'][$item] = 0;
        $brokeryDetails['sukri_cal_decimal'][$item] = 0;
      }//End if condition

  }//End foreach
  $brokeryDetails['total'] = array_sum($brokery);
  $brokeryDetails['each'] = implode(',',$brokery);
  $brokeryDetails['sukriType'] = $sukriType;
  $brokeryDetails['sukriRatio'] = $sukriRatio;
  $brokeryDetails['sukriFixed'] = $sukriFixed;
  $brokeryDetails['totalDecimal'] = addDefaultDecimal(array_sum($brokeryDecimal),true);
  
  if($sukriAllow === 'true'){
    $brokeryDetails['sukri'] = ($sukriType === '2') ? ($fixedSukriPerBorkerAmount * $brokerCount) : (($brokeryDetails['total'] * $sukriRatio) / 100);
    $brokeryDetails['sukriDecimal'] = addDefaultDecimal(array_sum($sukriDecimal), true);
  }else{
    $brokeryDetails['sukri'] = 0;
    $brokeryDetails['sukriDecimal'] = 0;
  }//End if condition

  return $brokeryDetails;
}//End function

function calculateTotalBrokeryAtTheEndPOSO($posoId,$trData,$nrData,$checkLastEntry = true,$type){
  global $por_table,$sor_table;
  if($type === 'po'){
    $posoTable = $por_table;
    $recDelQty = 'received_qty';
    $crossCol = 'cross_sor_quantity';
    $posoRefId = 'po_ref_id';
    $priceCol = 'purchase_price';
  }else{
    $recDelQty = 'paid_qty';
    $posoTable = $sor_table;
    $crossCol = 'cross_por_quantity';
    $posoRefId = 'so_ref_id';
    $priceCol = 'selling_price';
  }//End if condition
  $brokery = array();
  if(@$trData['amount']){$brokery[] = calculateBrokeryAndSukriPOSO($trData['brokery_details_json'],$trData['amount'],$trData['no_of_bags'],$trData[$recDelQty],$trData['allowSukri'],$trData['sukriType'],$trData['sukriRatio'],$trData['sukriFixed'],$trData['quantity']);}
  $eachBrokery = dbQuery("SELECT id,lot_quantity,$crossCol,no_of_bags FROM $posoTable WHERE $posoRefId = '$posoId' AND id != '".@$trData['id']."'")['data'];
  $trData['totalBrokeryStatus'] = true;
  foreach($eachBrokery as $v){
    #If partial entry id in Edit mode and it's not a last entry then do not make brokery entry
    #Because brokery entry is been done at last transaction and it's not a last, it in Edit mode
    if($checkLastEntry AND @$trData['id'] AND ($v['id'] > @$trData['id'])){
      $trData['totalBrokeryStatus'] = false;
      return $trData;break;
    }//End if condition
    $v[$recDelQty]  = $v['lot_quantity'] ? array_sum(explode(',',$v['lot_quantity'])) : $v[$crossCol];
    $v['amount']  = ($v[$recDelQty] * $trData[$priceCol]);
    $brokery[] = calculateBrokeryAndSukriPOSO($trData['brokery_details_json'],$v['amount'],$v['no_of_bags'],$v[$recDelQty],$trData['allowSukri'],$trData['sukriType'],$trData['sukriRatio'],$trData['sukriFixed'],$trData['quantity']);
  }//End foreach
  // print_rp($brokery);die();
  $brokeryWhole = array();
  foreach($brokery as $key => $value){
     // print_r($value);
     foreach($value['broker_cal'] as $k => $v){@$brokeryWhole['broker_cal'][$k] = @$brokeryWhole['broker_cal'][$k] + $v;}//End foreach
     foreach($value['sukri_cal'] as $k => $v){@$brokeryWhole['sukri_cal'][$k] = @$brokeryWhole['sukri_cal'][$k] + $v;}//End foreach
     foreach($value['broker_cal_decimal'] as $k => $v){@$brokeryWhole['broker_cal_decimal'][$k] = @$brokeryWhole['broker_cal_decimal'][$k] + $v;}//End foreach
     foreach($value['sukri_cal_decimal'] as $k => $v){@$brokeryWhole['sukri_cal_decimal'][$k] = @$brokeryWhole['sukri_cal_decimal'][$k] + $v;}//End foreach
     @$brokeryWhole['total'] = @$brokeryWhole['total'] + $value['total'];
     @$brokeryWhole['sukri'] = @$brokeryWhole['sukri'] + $value['sukri'];
     @$brokeryWhole['totalDecimal'] = @$brokeryWhole['totalDecimal'] + $value['totalDecimal'];
     @$brokeryWhole['sukriDecimal'] = @$brokeryWhole['sukriDecimal'] + $value['sukriDecimal'];
     @$brokeryWhole['sukriType'] = $value['sukriType'];
     @$brokeryWhole['sukriRatio'] = $value['sukriRatio'];
     @$brokeryWhole['sukriFixed'] = $value['sukriFixed'];
  }//End foreach
  
  $trData['brokery_details_json'] = array_merge($trData['brokery_details_json'],$brokeryWhole);
  // print_rp($trData);die();
  return $trData;
}//End function

function setBrokeryAndSukriGeneralEntryPOSO($calculatedBrokeryArr,$gjArr,$trData,$nrData,$type){
  global $sukri_ref_id,$local_brokery;
  $brokery = $calculatedBrokeryArr;
  if($type === 'po'){
    //Add brokery in purchase (In Debit)
    $gjArr['debit'][0][1] = $gjArr['debit'][0][1] + @$brokery['total'];
  }else{
    //Add broker(s) In Credit
    $gjArr['credit'][0][1] = ($gjArr['credit'][0][1] - @$brokery['total']);
  }//End if condition
  #Set sukri variables if it's allowed
  if($trData['allowSukri'] === 'true'){
    if($brokery['sukriType'] === '1'){$sukriRate = $brokery['sukriRatio'];}#Sukri in Percentage Ratio
    if($brokery['sukriType'] === '2'){$sukriFixed = $brokery['sukriFixed'];}#Sukri in Percentage Ratio
  }//End if condition
  //Add broker(s) In Credit
  foreach($brokery['broker_ref_id'] as $key => $vl){
    $brokeryAmount = $brokery['broker_cal'][$key];
    if(@$sukriRate){$brokeryAmount = $brokeryAmount - (($brokery['broker_cal'][$key] * $sukriRate)/100);}//Brokery with less sukri
    if(@$sukriFixed){$brokeryAmount = $brokeryAmount - $brokery['sukri_cal'][$key] ;}//Brokery with less sukri
    array_unshift($gjArr['credit'],array($vl,$brokeryAmount,makeGJNarration($trData,$nrData['broker'],$key)));
  }//End foreach
  //Add Sukri if available
  if($trData['allowSukri'] === 'true'){
    array_unshift($gjArr['credit'],array($sukri_ref_id,$brokery['sukri'],makeGJNarration($trData,$nrData['sukri'])));
  }//End if condition

  #Set Entry with Local Brokery ======================================================//
  $localBrokeryAmount = 0;
  foreach($gjArr['credit'] as $vl){
    //Default Local Brokery ID
    if($vl[0] === $local_brokery){$localBrokeryAmount = (($localBrokeryAmount + (float) @$brokery['sukri']) + $vl[1]);}//End if condition
  }//End foreach
  foreach($gjArr['credit'] as $k => $vl){
    if($type === 'po'){
      //@# Local Brokery Less from Seller
      if($vl[0] === $trData['seller_ref_id']){$gjArr['credit'][$k][1] = ($gjArr['credit'][$k][1] - $localBrokeryAmount);}//End if condition
    }else{
      //@# Local Brokery Less from Purchase
      if($vl[0] === $trData['ac_ref_id']){$gjArr['credit'][$k][1] = ($gjArr['credit'][$k][1] - $localBrokeryAmount);}//End if condition      
    }//End if condition      
  }//End foreach
  $gjArr['debit'][0][1] = ($gjArr['debit'][0][1] - $localBrokeryAmount);
  //=====================================================================================//
  return $gjArr;
}//End function

function updateBrokeryNotPartialPOSO($id,$posoId,$gjArr,$gjDebit,$gjCredit,$trData,$nrData,$totalRecDelQty,$type){
  global $por_table,$sor_table;
  #Setting Variables for PO / SO
  $posoTable = ($type === 'po') ? $por_table : $sor_table;
  $posoCol = ($type === 'po') ? 'po_ref_id' : 'so_ref_id';
  $porsorCol = ($type === 'po') ? 'por_ref_id' : 'sor_ref_id';
  $posoCrossCol = ($type === 'po') ? 'cross_sor_quantity' : 'cross_por_quantity';
  $recDelQuantity = ($type === 'po') ? 'received_qty' : 'paid_qty';
  $price = ($type === 'po') ? 'purchase_price' : 'selling_price';

  if($id AND !$trData['allowPartialBrokery']){
    $lastPartial = @dbQuery("SELECT id,gj_log_ref_id,lot_quantity,$posoCrossCol FROM $posoTable WHERE $posoCol = '".$posoId."' AND last_partial = 'true'")['data'][0];
    // print_r($lastPartial);die();
    #If there is a last entry and updated entry is not a last entry
     if(@$lastPartial['id'] AND ($id !== @$lastPartial['id'])){
        $dt = dbQuery("SELECT lot_quantity,$posoCrossCol FROM $posoTable WHERE id = '".$id."'")['data'][0];
        $dt['quantity'] = ($dt['lot_quantity'] ? array_sum(explode(',',$dt['lot_quantity'])) : $dt[$posoCrossCol]);
        #If total quantity is not equal to updated entry's quantity then process farther
        if($trData[$recDelQuantity] != $dt['quantity']){
           #First remove brokery transaction from last entry then check farther
          //  removeBrokeryFromLastEntry($lastPartial,$gjDebit,$gjCredit,$trData,$price);
           $lastPartial['amount'] = ($lastPartial['lot_quantity'] ? array_sum(explode(',',$lastPartial['lot_quantity'])) : $lastPartial[$posoCrossCol]) * $trData[$price];
           $gjArr['debit'] = $gjDebit;
           $gjArr['credit'] = $gjCredit;
           $gjArrUpdate = $gjArr;
           $gjArrUpdate['id'] = $lastPartial['gj_log_ref_id'];
           $gjArrUpdate[$porsorCol] = $lastPartial['id'];
           $gjArrUpdate['debit'][0][1] = $lastPartial['amount'];
           $gjArrUpdate['credit'][0][1] = $lastPartial['amount'];
          //  echo 'cccc';print_rp($gjArrUpdate);
           makeGJEntries($gjArrUpdate);
           #Make Brokery transaction if Entry quantity or Total of all entry quantity is grater then Total Quantity
          //  echo '('.$trData[$recDelQuantity].' > '.$dt['quantity'].') OR ('.$totalRecDelQty.' >= '.$trData['quantity'].')'; 
           if(($trData[$recDelQuantity] > $dt['quantity']) OR ($totalRecDelQty >= $trData['quantity'])){
              $trData = calculateTotalBrokeryAtTheEndPOSO($posoId,$trData,$nrData,false,$type);
              $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,$type);
           }//End if condition
        }//End if condition
     }//End if condition
     if(
        #if updated entry is the last entry then check total quantity
        (@$lastPartial['id'] AND ($id === @$lastPartial['id']) AND ($totalRecDelQty >= $trData['quantity'])) OR 
        #OR it's not a last entry but total received/delivered quantity is grater then total quantity
        (@!$lastPartial['id'] AND ($totalRecDelQty >= $trData['quantity']))
        #Then make Brokery transaction
     ){
      #First remove brokery transaction from last entry then check farther
      // if(@$lastPartial['id']){removeBrokeryFromLastEntry($lastPartial,$gjDebit,$gjCredit,$trData,$price);}
      $gjArr['debit'] = $gjDebit;
      $gjArr['credit'] = $gjCredit;
      $trData = calculateTotalBrokeryAtTheEndPOSO($posoId,$trData,$nrData,false,$type);
      $gjArr = setBrokeryAndSukriGeneralEntryPOSO($trData['brokery_details_json'],$gjArr,$trData,$nrData,$type);
     }//End if condition
  }//End if condition
  return $gjArr;
}//End if condition

function makeEntryOfRemainingFixedBrokery($poSoId,$trData,$nrData,$keyword = 'po'){
  global $po_table,$so_table,$por_table,$sor_table,$gj_entries_table,$sukri_ref_id,$local_brokery,$gj_log_table;
  #Set SO / PO table and other variables
  $table = ($keyword === 'po') ? $po_table : $so_table;
  $tableR = ($keyword === 'po') ? $por_table : $sor_table;
  $entryRefCol = ($keyword === 'po') ? 'po_ref_id' : 'so_ref_id';
  $entryRefColR = ($keyword === 'po') ? 'por_ref_id' : 'sor_ref_id';
  $poSoNumberCol = ($keyword === 'po') ? 'po_number' : 'so_number';
  $companyCol = ($keyword === 'po') ? 'buyer_as_company_ref_id' : 'seller_as_company_ref_id';
  $dateCol = ($keyword === 'po') ? 'por_date' : 'sor_date';
  $cross_quantity = ($keyword === 'po') ? 'cross_sor_quantity' : 'cross_por_quantity';
  $debitAc = ($keyword === 'po') ? 'ac_ref_id' : 'ac_ref_id';
  $localBrokeryContraAc = ($keyword === 'po') ? 'seller_ref_id' : 'buyer_ref_id';
  $localBrokeryNarration = ($keyword === 'po') ? 'seller' : 'buyer';
  #Get Brokery and relevant data
  $brokeryData = dbQuery("SELECT $debitAc AS debit_ac,$poSoNumberCol,$localBrokeryContraAc AS LBContra, $companyCol,branch_ref_id,broker_ref_id,brokery_value,broker_type_ref_id,quantity,sukriType,allowSukri,sukriRatio,sukriFixed FROM $table WHERE id = '$poSoId'")['data'][0];
  $brokeryType = explode(',',$brokeryData['broker_type_ref_id']);
  $brokeryValue = explode(',',$brokeryData['brokery_value']);
  $brokerRefId = explode(',',$brokeryData['broker_ref_id']);

  $entryArr = array();
  foreach($brokeryType as $k => $v){
    if($v === '4'){#If brokery Type is Fixed
      $arr = array();
      #Get General Entries to calculate remaining amount for Fixed brokery
      $entries = array();
      $entriesData = dbQuery("SELECT account_ref_id,debit,credit FROM $gj_entries_table WHERE $entryRefCol = '$poSoId' ORDER BY id DESC")['data'];
      // print_rp($entriesData);die();
      $fixedSukriCalculated = 0;
      foreach($entriesData as $ek => $ev){
        if($ev['account_ref_id'] === $brokerRefId[$k]){
          $entries['debit'] = @$entries['debit'] + $ev['debit'];
          $entries['credit'] = @$entries['credit'] + $ev['credit'];
        }//End if condition
        if($ev['account_ref_id'] === $sukri_ref_id){
          $fixedSukriCalculated = $fixedSukriCalculated + (float) $ev['credit'];
        }//End if condition
      }//End foreach
      // print_rp($arr);die();
      
      $arr['brokerRefId'] = $brokerRefId[$k];
      $arr['amountShouldBe'] = $brokeryValue[$k];
      if($brokeryData['allowSukri'] === 'true'){$arr['amountShouldBe'] = $brokeryValue[$k] - (($brokeryValue[$k] * $brokeryData['sukriRatio'])/100);}//End if condition
      if(@$entries['credit'] !== $arr['amountShouldBe']){ 
        $usedQuantity = dbQuery("SELECT MAX(id) AS id,MAX(DATE_FORMAT(STR_TO_DATE($dateCol,'%d-%m-%Y'),'%Y-%m-%d')) AS $dateCol,SUM(lot_quantity) AS lot_quantity,SUM($cross_quantity) AS cross_quantity FROM $tableR WHERE $entryRefCol = '$poSoId'")['data'][0];
        $arr['id'] = $usedQuantity['id'];
        $arr['entryDate'] = $usedQuantity[$dateCol];
        $usedQuantity = $usedQuantity['lot_quantity'] ? $usedQuantity['lot_quantity'] : $usedQuantity['cross_quantity'];
        $arr['entryAmount'] = $brokeryValue[$k] - (($brokeryValue[$k] / $brokeryData['quantity']) * $usedQuantity);
        if($brokeryData['allowSukri'] === 'true'){
          if($brokeryData['sukriType'] === '1'){$arr['sukri'] = (($arr['entryAmount'] * $brokeryData['sukriRatio']) / 100);}
          if($brokeryData['sukriType'] === '2'){$arr['sukri'] = $brokeryData['sukriFixed'] - $fixedSukriCalculated;}
          $arr['entryAmount'] = $arr['entryAmount'] - $arr['sukri'];
        }//End if condition
        $entryArr[] = $arr;
      }//End if condition
      // print_rp($entries);
    }//End if condition
  }//End foreach
  $sukri = multidimensional_array_sum_by_key($entryArr,'sukri');
  // print_rp($entryArr);die();
  // print_rp($totalCredit);

  #If there is nor remaining amount
  if(!(sizeof($entryArr) > 0)){return array('status' => true,'data' => 'No remaining Fixed Brokery found');die();}


  //@ Getting already partial brokery Entry if available
  //@ Because if Entry is available the update the entry otherwise insert new one
  $gjLogId = @dbQuery("SELECT id FROM $gj_log_table WHERE $entryRefCol = '".$trData[$entryRefCol]."' AND fixed_brokery_entry = 'true'")['data'][0];


  #Make GJ Entry Array
  //Set GJ Variables
  $gjArr = array(
    'gj_date' => date('Y-m-d', strtotime($entryArr[0]['entryDate'])),
    'gj_ref_no' => $brokeryData[$poSoNumberCol],
    $entryRefCol => $poSoId,
    $entryRefColR => $entryArr[0]['id'],
    'company_ref_id' => $brokeryData[$companyCol],
    'branch_ref_id' => $brokeryData['branch_ref_id'],
    'type' => strtoupper($keyword),
    'fixed_brokery_entry' => 'true',
  );
  if(@$gjLogId['id']){$gjArr['id'] = $gjLogId['id'];}
  //Set Debit Credit values
  // print_rp($nrData);
  $gjArr['debit'] = array(
    array(
      $brokeryData['debit_ac'],
      (multidimensional_array_sum_by_key($entryArr,'entryAmount') + $sukri),
      makeGJNarration($trData,$nrData['purchase'])
    )//End array
  );
  // print_rp($entryArr);die();
  foreach($entryArr as $k => $v){$gjArr['credit'][] = array($v['brokerRefId'],$v['entryAmount'],makeGJNarration($trData,$nrData['broker'],($k+1)));}//End foreach
  if($brokeryData['allowSukri'] === 'true'){
    $gjArr['credit'][] = array($sukri_ref_id,$sukri,makeGJNarration($trData,$nrData['sukri']));
  }//End if condition
    
  $gjArr['debit'] = array_reverse($gjArr['debit']);
  $gjArr['credit'] = array_reverse($gjArr['credit']);
  // print_rp($entryArr);

  // #Set Entry with Local Brokery ======================================================//
  $localBrokeryAmount = 0;
  foreach($gjArr['credit'] as $vl){
    //Default Local Brokery ID
    if($vl[0] === $local_brokery){$localBrokeryAmount = (($localBrokeryAmount + $sukri) + $vl[1]);}//End if condition
  }//End foreach
  if($localBrokeryAmount > 0){
    if(isset($gjArr['debit'][0])){$gjArr['debit'][0][1] = $gjArr['debit'][0][1] - $localBrokeryAmount;}
    $gjArr['debit'][] = array($brokeryData['LBContra'],$localBrokeryAmount,makeGJNarration($trData,$nrData[$localBrokeryNarration]));
  }//End if condition

  // print_rp($gjArr);die();
  return makeGJEntries($gjArr);
}//End function

function makeRemainingBrokeryEntry($posoId,$keyword = 'po'){
  global $po_table,$so_table,$por_table,$sor_table,$sukri_ref_id,$local_brokery,$gj_log_table;
  $table = ($keyword === 'po') ? $po_table : $so_table;
  $tableR = ($keyword === 'po') ? $por_table : $sor_table;
  $poSoNumberCol = ($keyword === 'po') ? 'po_number' : 'so_number';
  $priceCol = ($keyword === 'po') ? 'purchase_price' : 'selling_price';
  $entryRefCol = ($keyword === 'po') ? 'po_ref_id' : 'so_ref_id';
  $entryRefColR = ($keyword === 'po') ? 'por_ref_id' : 'sor_ref_id';
  $dateCol = ($keyword === 'po') ? 'por_date' : 'sor_date';
  $companyCol = ($keyword === 'po') ? 'buyer_as_company_ref_id' : 'seller_as_company_ref_id';
  $debitAc = ($keyword === 'po') ? 'ac_ref_id' : 'ac_ref_id';
  $localBrokeryContraAc = ($keyword === 'po') ? 'seller_ref_id' : 'buyer_ref_id';
  $localBrokeryNarration = ($keyword === 'po') ? 'seller' : 'buyer';
  $recDelQty = ($keyword === 'po') ? 'received_qty' : 'paid_qty';
  $crossCol = ($keyword === 'po') ? 'cross_sor_quantity' : 'cross_por_quantity';
  $remarksR = ($keyword === 'po') ? 'por_remarks' : 'sor_remarks';

  $nrData = $_SESSION['dst']['form'][$keyword]['gjNarration'];
  #Get Brokery and relevant data and make Brokery Calculation
  $trData = dbQuery("SELECT $debitAc AS debit_ac,$poSoNumberCol,$companyCol,$localBrokeryContraAc AS LBContra,allowSukri,branch_ref_id,allowPartialBrokery,brokery_details_json,broker_ref_id,sukriType,sukriRatio,sukriFixed,quantity,$priceCol FROM $table WHERE id = '$posoId'")['data'][0];
  if(!$trData['broker_ref_id']){return array('status' => true, 'data' => 'Broker is not available');}
  // print_rp($trData);die();
  $sopoData = ($keyword === 'po') ? getPODetails($posoId)['data'] : getSODetails($posoId)['data'];

  #Get POR / SOR data and merge with $trData array 
  $porsorData = @dbQuery("SELECT * FROM $tableR WHERE $entryRefCol = $posoId ORDER BY id DESC LIMIT 1")['data'][0];
  if($porsorData){
    $porsorData[$recDelQty]  = $porsorData['lot_quantity'] ? array_sum(explode(',',$porsorData['lot_quantity'])) : $porsorData[$crossCol];
    $porsorData[$remarksR] = $porsorData['remarks'];

    $trData = array_merge($trData,$sopoData,$porsorData);
    unset($trData['id']);
    // print_rp($trData);die();
    //@ Single Entry at last
    if(!$trData['allowPartialBrokery']){
      $trData = brokeryVariablesSetForGJNarration($trData,'brokery_details_json');
      $trData = calculateTotalBrokeryAtTheEndPOSO($posoId,$trData,$nrData,false,$keyword);
      $trData['brokery'] = array_merge($trData['brokery'],$trData['brokery_details_json']);
      // print_r($trData);die();
      unset($trData['brokery_details_json']);

      foreach($trData['brokery']['brokery_type_ref_id'] as $k => $v){
        if($v === '4'){//If brokery type is Fixed
          $trData['brokery']['broker_cal'][$k] = $trData['brokery']['brokery'][$k];
          // $trData['brokery']['broker_cal_decimal'][$k] = addDefaultDecimal($trData['brokery']['broker_cal'][$k],true);
        }//End if condition
        if($trData['allowSukri'] === 'true'){
          if($trData['sukriType'] === '1'){
            $trData['brokery']['sukri_cal'][$k] = (($trData['brokery']['broker_cal'][$k] * $trData['sukriRatio']) / 100);
          }else{
            $trData['brokery']['sukri_cal'][$k] = ($trData['sukriFixed']/sizeof($trData['brokery']['broker_ref_id']));  
          }//End if condition        
          // $trData['brokery']['sukri_cal_decimal'][$k] = addDefaultDecimal($trData['brokery']['sukri_cal'][$k],true);     
          $trData['brokery']['broker_cal'][$k] = $trData['brokery']['broker_cal'][$k] - $trData['brokery']['sukri_cal'][$k];
        }//End if condition
      }//End foreach
      // print_rp($trData);die();

      //@ Getting already partial brokery Entry if available
      //@ Because if Entry is available the update the entry otherwise insert new one
      $gjLogId = @dbQuery("SELECT id FROM $gj_log_table WHERE $entryRefCol = '".$trData[$entryRefCol]."' AND partial_brokery_entry = 'true'")['data'][0];


      #Make GJ Entry Array
      //Set GJ Variables
      $gjArr = array(
        'gj_date' => date('Y-m-d', strtotime($porsorData[$dateCol])),
        'gj_ref_no' => $trData[$poSoNumberCol],
        $entryRefCol => $posoId,
        $entryRefColR => $porsorData['id'],
        'company_ref_id' => $trData[$companyCol],
        'branch_ref_id' => $trData['branch_ref_id'],
        'debit' => array(),
        'credit' => array(),
        'type' => strtoupper($keyword),
        'partial_brokery_entry' => 'true',  
      );
      if(@$gjLogId['id']){$gjArr['id'] = $gjLogId['id'];}
      $sukri = ($trData['allowSukri'] === 'true') ? array_sum($trData['brokery']['sukri_cal']) : 0;

      //Set Debit Credit values
      $gjArr['debit'] = array(array($trData['debit_ac'],(array_sum($trData['brokery']['broker_cal']) + $sukri),makeGJNarration($trData,$nrData['purchase'])));
      foreach($trData['brokery']['broker_cal'] as $k => $v){$gjArr['credit'][] = array($trData['brokery']['broker_ref_id'][$k],$trData['brokery']['broker_cal'][$k],makeGJNarration($trData,$nrData['broker'],$k));}//End foreach
      if($trData['allowSukri'] === 'true'){
        $gjArr['credit'][] = array($sukri_ref_id,$sukri,makeGJNarration($trData,$nrData['sukri']));
      }//End if condition
        
      $gjArr['debit'] = array_reverse($gjArr['debit']);
      $gjArr['credit'] = array_reverse($gjArr['credit']);
      
      // #Set Entry with Local Brokery ======================================================//
      $localBrokeryAmount = 0;
      foreach($gjArr['credit'] as $vl){
        //Default Local Brokery ID
        if($vl[0] === $local_brokery){$localBrokeryAmount = (($localBrokeryAmount + $sukri) + $vl[1]);}//End if condition
      }//End foreach
      if($localBrokeryAmount > 0){
        if(isset($gjArr['debit'][0])){$gjArr['debit'][0][1] = $gjArr['debit'][0][1] - $localBrokeryAmount;}
        $gjArr['debit'][] = array($trData['LBContra'],$localBrokeryAmount,makeGJNarration($trData,$nrData[$localBrokeryNarration]));
      }//End if condition

      // print_r($gjArr);die();
      return makeGJEntries($gjArr);
    }else{
      $trData = brokeryVariablesSetForGJNarration($trData,'brokery_details_json',true);
      return makeEntryOfRemainingFixedBrokery($posoId,$trData,$nrData,$keyword);
    }//End if condition
  }//End if condition for $porsorData data availability
}//End function

// function removeBrokeryFromLastEntry($lastPartial,$gjDebit,$gjCredit,$trData,$price){
//   print_r($lastPartial);die();
//   $lastPartial['amount'] = ($lastPartial['lot_quantity'] ? array_sum(explode(',',$lastPartial['lot_quantity'])) : $lastPartial[$posoCrossCol]) * $trData[$price];
//   $gjArr['debit'] = $gjDebit;
//   $gjArr['credit'] = $gjCredit;
//   $gjArrUpdate = $gjArr;
//   $gjArrUpdate['id'] = $lastPartial['gj_log_ref_id'];
//   $gjArrUpdate['por_ref_id'] = $lastPartial['id'];
//   $gjArrUpdate['debit'][0][1] = $lastPartial['amount'];
//   $gjArrUpdate['credit'][0][1] = $lastPartial['amount'];
//   makeGJEntries($gjArrUpdate);
// }//End function

function getRemainingSOListCross($cont,$item,$vari,$orig,$comp,$bran = '',$soId = false, $sorId = false){
  global $so_table;
  global $sor_table;
  $res = dbQuery("
     SELECT 
     so_table.id AS so_id,so_table.so_number,so_table.quantity,
     sor_table.cross_por_quantity,sor_table.lot_quantity
     FROM $so_table AS so_table
     LEFT JOIN $sor_table AS sor_table ON so_table.id = sor_table.so_ref_id 
     WHERE so_table.ac_ref_id = '$cont' AND so_table.item_ref_id = '$item' AND so_table.variety_ref_id = '$vari' AND so_table.origin_ref_id = '$orig' AND so_table.seller_as_company_ref_id = '$comp' AND so_table.branch_ref_id = '$bran'
     AND COALESCE(so_table.quantity_close, '') != 'true' AND so_table.status != 'deleted'
     ORDER BY so_table.id desc
  ");
  //print_r($res);
  if($res['status']){
    $arr = array();
    foreach($res['data'] as $value){
      $arr[$value['so_id']]['id'] = $value['so_id'];
      $arr[$value['so_id']]['so_number'] = $value['so_number'];
      $arr[$value['so_id']]['quantity'] = @$arr[$value['so_id']]['quantity'] ? $arr[$value['so_id']]['quantity'] : $value['quantity'];
      $arr[$value['so_id']]['quantity'] = $arr[$value['so_id']]['quantity'] - (float) $value['cross_por_quantity'];
      $arr[$value['so_id']]['quantity'] = $arr[$value['so_id']]['quantity'] - (float) $value['lot_quantity'];
      //$arr[$value['so_id']]['quantity'] =  ($value['cross_por_quantity'] ? (@$arr[$value['so_id']]['quantity'] - $value['cross_por_quantity']) : (@$arr[$value['so_id']]['quantity'] + $value['quantity']));
      //$arr[$value['so_id']]['quantity'] = $arr[$value['so_id']]['quantity'] - $value['lot_quantity'];
    }//End foreach
     $arr = array_values($arr);
     $res['data'] = $arr;

    #Just for edit POR
     if($soId AND $sorId){
      $data = dbQuery("
        SELECT 
        so_table.id AS so_id,so_table.so_number,sor_table.cross_por_quantity
        FROM $sor_table AS sor_table 
        LEFT JOIN $so_table AS so_table ON sor_table.so_ref_id = so_table.id 
        WHERE sor_table.id = '$sorId' AND so_ref_id = '$soId'
      ");
      $data = $data['data'][0];
      foreach($res['data'] as $k => $vl){
        if($vl['id'] == $data['so_id']){
          $vl['quantity'] = $vl['quantity'] + $data['cross_por_quantity'];
          $res['data'][$k] = $vl;
        }//End if condition
      }//End foreach
    }//End if condition

    //Removing 0 quantity values from array
    foreach($res['data'] as $k => $v){if($v['quantity'] == 0){unset($res['data'][$k]);}}
    $res['data'] = array_values($res['data']);
  }//End if condition
  return $res;
}//End function

function getRemainingPOListCross($cont,$item,$vari,$orig,$comp,$bran,$poId = false,$porId = false){
  global $po_table;
  global $por_table;
  $res = dbQuery("
    SELECT 
    po_table.id AS po_id,po_table.po_number,po_table.quantity,
    por_table.cross_sor_quantity,por_table.lot_quantity
    FROM $po_table AS po_table
    LEFT JOIN $por_table AS por_table ON po_table.id = por_table.po_ref_id 
    WHERE po_table.item_ref_id LIKE '$item%' AND po_table.variety_ref_id LIKE '$vari%' AND po_table.origin_ref_id LIKE '$orig%' AND po_table.buyer_as_company_ref_id = '$comp' AND po_table.branch_ref_id = '$bran'
    AND COALESCE(quantity_close, '') != 'true' AND po_table.status != 'deleted'
    ORDER BY po_table.id desc
  ");
  //print_r($res);
    if($res['status']){
      $arr = array();
      foreach($res['data'] as $value){
        $arr[$value['po_id']]['id'] = $value['po_id'];
        $arr[$value['po_id']]['po_number'] = $value['po_number'];
        $arr[$value['po_id']]['quantity'] = @$arr[$value['po_id']]['quantity'] ? $arr[$value['po_id']]['quantity'] : $value['quantity'];
        $arr[$value['po_id']]['quantity'] = $arr[$value['po_id']]['quantity'] - (float) $value['cross_sor_quantity'];
        $arr[$value['po_id']]['quantity'] = $arr[$value['po_id']]['quantity'] - (float) $value['lot_quantity'];
        //$arr[$value['po_id']]['quantity'] =  ($value['cross_sor_quantity'] ? (@$arr[$value['po_id']]['quantity'] - $value['cross_sor_quantity']) : (@$arr[$value['po_id']]['quantity'] + $value['quantity']));
        //$arr[$value['po_id']]['quantity'] = $arr[$value['po_id']]['quantity'] - $value['lot_quantity'];
      }//End foreach
      $arr = array_values($arr);
      $res['data'] = $arr;
      #Just for edit POR
      //print_r($res);
     if($poId AND $porId){
      $data = dbQuery("
        SELECT 
        po_table.id AS po_id,po_table.po_number,por_table.cross_sor_quantity
        FROM $por_table AS por_table 
        LEFT JOIN $po_table AS po_table ON por_table.po_ref_id = po_table.id 
        WHERE por_table.id = '$porId' AND po_ref_id = '$poId'
      ");
      //print_r($data);
      $data = $data['data'][0];
      foreach($res['data'] as $k => $vl){
        if($vl['id'] == $data['po_id']){
          $vl['quantity'] = $vl['quantity'] + $data['cross_sor_quantity'];
          $res['data'][$k] = $vl;
        }//End if condition
      }//End foreach
    }//End if condition

    //Removing 0 quantity values from array
    foreach($res['data'] as $k => $v){if($v['quantity'] == 0){unset($res['data'][$k]);}}
    $res['data'] = array_values($res['data']);
  }//End if condition
  //print_r($res);
  return $res;
}//End function

function saveFile($filename,$filecontent,$folderPath){
  if(strlen($filename)>0){
    if(!file_exists($folderPath)) {makedirs($folderPath);}
      $file = @fopen($folderPath . DIRECTORY_SEPARATOR . $filename,"w");
      if($file != false){
        fwrite($file,$filecontent);
        fclose($file);
        return array('status' => true, 'fileName' => $filename);
      }//End if condition
      return array('status' => false, 'errorMsg' => 'File could not created');
  }//End if condition
  return array('status' => false, 'errorMsg' => 'Please provide file name');
}//End function

function years_current(){
  $date = date('Y');
  $till = '2020';
  $arr = array();
  $i = 1;
  while($till <= $date){
    $year = (string) $date;
    $arr[] = array('value' => $year, 'label' => $year, 'key' => $i);            
    $date--;
    $i++;
  }//End while loop
  return $arr;
}//End function

function makeGJNarration($variableArray,$setNarration,$count = false){
  // print_r($variableArray);
  // print_r($setNarration);
  // die();
  $keys = array();
  $values = array();
  if($count){
    $countableValuesK = array('broker_name','broker_type','broker_rate');
    $countableValuesV = array('broker_name_'.$count,'broker_type_'.$count,'broker_rate_'.$count);
    $setNarration = str_replace($countableValuesK,$countableValuesV,$setNarration);
  }//End if condition

  #Add missing variables into $variableArray variables with empty value
  #The variables which is not available in $variableArray but exists in $setNarration
  preg_match_all('#\{\{(.*?)\}\}#', $setNarration, $missingVars);
  $missingVars = $missingVars[1];
  foreach($missingVars as $v){if (!array_key_exists($v, $variableArray)) {$variableArray[$v] = '';}}
  
  #Get conditional variables in $matches variable
  preg_match_all('#\%\[(.*?)\]\%#', $setNarration, $matches);
  $matches = $matches[1];
  foreach($variableArray as $k => $v){
    if(is_array($v)){continue;}
    // if($k == 'no_of_bags' AND !$v){$v = '0';}
    //Check condition that variable is available or not
    //Variable in Narration must set like this %[Term {{term_days}}-Days || tern not found]%
    foreach($matches as $vl){
      if (strpos($vl, '{{'.$k.'}}') !== false) {
        $e = explode('||',$vl);
        $e = $v ? @$e[0] : @$e[1];
        $setNarration = str_replace(array($vl,'%[',']%'),array($e,'',''),$setNarration);
      }//End if condition
    }//End foreach
    #Remove variables from narration if values does not exists
    // if(!$v){$setNarration = str_replace(array(',{{'.$k.'}}', ', {{'.$k.'}}'), array('', ''), $setNarration);}//End if condition   
    if(!$v){$setNarration = str_replace(array('{{'.$k.'}}'), array(''), $setNarration);}//End if condition   
    $keys[] = '{{'.$k.'}}';
    $values[] = $v;
  }//End foreach
  $setNarration = str_replace($keys,$values,$setNarration);//Convert all variables into values
  $setNarration = str_replace(array(', ,',',,',' ,'), array(', ',',',','), $setNarration);//Remove extra space with comma, if this available
  $setNarration = trim(preg_replace('/\s\s+/', ' ', str_replace("\n", " ", $setNarration)));//Remove all extra spaces
  return $setNarration;
}//End function

function getJointCategoryNameByIds($ids){
  if($ids AND $ids != ''){
    $res = array();
    $ids = explode(',',$ids);
    $catListArr = $_SESSION['catList'];
    foreach($catListArr as $vl){
      foreach($ids as $v){
        if($vl['value'] === $v){
          $res[] = $vl['label'];
        }//End if condition
      }//End foreach
    }//End foreach
    return implode(', ',$res);
  }else{
    return '-';
  }//End if condition
}//End function

function setCommaSeparatedValueQnique($value1 = '',$value2 = ''){
  $value = $value1 ? $value1.($value2 ? ','.$value2 : '') : $value2;
  return implode(',', array_keys(array_flip(explode(',', $value))));
}//End function

function getCatIdByAccountId($acId){
  global $coa_table;
  $dt = dbQuery("SELECT ac_category_ref_id FROM $coa_table WHERE id = '$acId'");
  return @$dt['data'][0]['ac_category_ref_id'];
}//End function

function addDefaultDecimal($value,$comma = false){
  $floatDt = $_SESSION['dst']['general']['floatDigit'];
  if($floatDt['floatDecimalFixed']){
      if(!$value){$value = 0;}
    $value =  @number_format($value, $floatDt['floatDecimalPoint'],'.',$comma ? ',' : '');
  }else{
    if (strpos($value, '.') !== false) {
      $value =  number_format($value,$floatDt['floatDecimalPoint'],'.',$comma ? ',' : '');
    }else{
      if($comma){$value = @number_format($value,0,'.',',');}
    }//End if condition
  }//End if condition  
  return $value;
}//End function

function numberFloatDecimal($num,$decimalValue = 2){
  return number_format((float) $num, $decimalValue, '.', '');
}//End function

function simpleNumberFormat($num,$decimalValue = 2,$comma = false){
  if(is_float($num)){
    // $point = explode('.',$num)[1];
    return number_format($num,$decimalValue,'.',($comma ? ',' : ''));
  }else{
    return number_format($num,0,'.',($comma ? ',' : ''));
  }//End if condition
}//End function

function gjDecimal($data,$comma = false){
  if(!$data){return false;}
  $debitTotal = 0;
  $creditTotal = 0;
  foreach($data as $k => $v){
    if($v['debit']){
      $v['debit_decimal'] = addDefaultDecimal($v['debit'],$comma);
      $debitTotal = $debitTotal + $v['debit'];
    }//End if condition
    if($v['credit']){
      $v['credit_decimal'] = addDefaultDecimal($v['credit'],$comma);
      $creditTotal = $creditTotal + $v['credit'];
    }//End if condition
    $data[$k] = $v;
  }//End foreach
  
  $total = array('debit' => addDefaultDecimal($debitTotal,$comma), 'credit' => addDefaultDecimal($creditTotal,$comma));
  return array('data' => $data, 'total' => $total);
}//End function

function getCompanyWithBranches($companyId = false,$col = 'id AS value,company_name AS label,branches_ref_ids'){
  global  $companies_table, $branches_table;
  $query = "SELECT $col FROM $companies_table";
  if($companyId){$query .= " WHERE id = '$companyId'";}
  $dt = dbQuery($query);
  $branchesIdsArr = array();
  foreach($dt['data'] as $k => $v){
    if($v['branches_ref_ids']){
      $v['branches_ref_ids'] = explode(',',$v['branches_ref_ids']);
      $branchesIdsArr = array_merge($branchesIdsArr,$v['branches_ref_ids']);
    }//End if condition
    $dt['data'][$k] = $v;
  }//End foreach
  $branches = dbQuery("SELECT id AS value, branch AS label FROM $branches_table WHERE id IN(".implode(',',$branchesIdsArr).")",array('indexAsId' => 'value'));
  foreach($dt['data'] as $k => $v){
    if($v['branches_ref_ids']){
      $branchesData = array();
      foreach($v['branches_ref_ids'] as $vl){$branchesData[] = $branches['data'][$vl];}//foreach
      $v['branches'] = $branchesData;
      $dt['data'][$k] = $v;
    }//End if condition
  }//End foreach
  return $dt;
}//End function

function getCompanyListWithBranches($usedCompanyInLotQuantityTable = false){
  global  $companies_table, $branches_table, $lot_quantity_table;
  if($usedCompanyInLotQuantityTable){
    $dt = dbQuery("
      SELECT 
        lt.company_ref_id AS id,lt.branch_ref_id AS branches_ref_ids,
        co.company_name
        FROM $lot_quantity_table AS lt
        INNER JOIN $companies_table AS co ON lt.company_ref_id = co.id
        GROUP BY lt.company_ref_id, lt.branch_ref_id
      ");
  }else{
    $dt = dbQuery("SELECT id,company_name,branches_ref_ids FROM $companies_table");
  }//End if condition

  $branchesIdsArr = array();
  foreach($dt['data'] as $k => $v){
    if(@$v['branches_ref_ids']){
      $v['branches_ref_ids'] = explode(',',$v['branches_ref_ids']);
      $branchesIdsArr = array_merge($branchesIdsArr,$v['branches_ref_ids']);
    }//End if condition
    $dt['data'][$k] = $v;
  }//End foreach
  $branches = (sizeof($branchesIdsArr) > 0) ? dbQuery("SELECT id,branch FROM $branches_table WHERE id IN(".implode(',',$branchesIdsArr).")",array('indexAsId' => 'id'))['data'] : array();
  $list = array();
  foreach($dt['data'] as $k => $v){
    if($v['branches_ref_ids']){
      // $branchesData = array();
      foreach($v['branches_ref_ids'] as $vl){
        $list[] = array('value' => $v['id'] . '=>' . $vl, 'label' => $v['company_name'] . ' - ' . $branches[$vl]['branch']);
      }//foreach
    } else {
      $list[] = array('value' => $v['id'], 'label' => $v['company_name']);
    }//End if condition
  }//End foreach
  return $list;
}//End function

function getPOSOCompaniesAndBranchesByPOSOIds($stringIds,$keyword){
  global $po_table,$so_table,$companies_table,$branches_table;
  if($keyword === 'po'){
    $tableName = $po_table;
    $companyColName = 'buyer_as_company_ref_id';
  }else{
    $tableName = $so_table;
    $companyColName = 'seller_as_company_ref_id'; 
  }//End if condition
    $data = dbQuery("SELECT id,$companyColName,branch_ref_id FROM $tableName WHERE id IN ($stringIds)",array('indexAsId' => true))['data'];
    $companyIds = array();
    $branchIds = array();
    foreach(explode(',',$stringIds) as $v){
      $companyIds[] = $data[$v][$companyColName];
      $branchIds[] = $data[$v]['branch_ref_id'] ? $data[$v]['branch_ref_id'] : '0';
    }//End foreach
    return array(implode(',',$companyIds),implode(',',$branchIds));
}//End function

function getIMCompaniesAndBranchesByIMIds($stringIds){
  global $im_table;
    $data = dbQuery("SELECT id,company_ref_id,branch_ref_id FROM $im_table WHERE id IN ($stringIds)",array('indexAsId' => true))['data'];
    $companyIds = array();
    $branchIds = array();
    foreach(explode(',',$stringIds) as $v){
      $companyIds[] = $data[$v]['company_ref_id'];
      $branchIds[] = $data[$v]['branch_ref_id'] ? $data[$v]['branch_ref_id'] : '0';
    }//End foreach
    return array(implode(',',$companyIds),implode(',',$branchIds));
}//End function

function getLOTCompaniesAndBranchesByLOTIds($stringIds){
  global $lot_quantity_table;
    $data = dbQuery("SELECT lot_ref_id,company_ref_id,branch_ref_id FROM $lot_quantity_table WHERE lot_ref_id IN ($stringIds)",array('indexAsId' => 'lot_ref_id'))['data'];
    $companyIds = array();
    $branchIds = array();
    foreach(explode(',',$stringIds) as $v){
      $companyIds[] = $data[$v]['company_ref_id'];
      $branchIds[] = $data[$v]['branch_ref_id'] ? $data[$v]['branch_ref_id'] : '0';
    }//End foreach
    return array(implode(',',$companyIds),implode(',',$branchIds));
}//End function

function getUserCompanyWithBranches($companyIds,$branchesIds){
  global  $companies_table, $branches_table;
  $comList = dbQuery("SELECT id,company_name,branches_ref_ids FROM $companies_table WHERE id IN(".$companyIds.")")['data'];
  $brnList = @dbQuery("SELECT id,branch FROM $branches_table WHERE id IN(".$branchesIds.")")['data'];
  // print_rp($comList);
  // print_rp($brnList);
  $i = 0;
  $companyList = array();
  $branchList = array();
  $hasUserBranch = '';
  $hasUserCompanyWithoutBranch = '';
  foreach($comList as $key => $vl){
    if($brnList AND $vl['branches_ref_ids']){
      foreach($brnList as $v){
        if(array_search($v['id'],explode(',',$vl['branches_ref_ids'])) !== FALSE){
          $companyList[$i]['company_name'] = $vl['company_name'].' - ('.$v['branch'].')';
          $companyList[$i]['id'] = $vl['id'].'=>'.$v['id'];
          $companyList[$i]['branchId'] = $v['id'];
          
          //? Creating Branch Prefix
          $branch = explode(' ',$v['branch']);
          $branchPrefix = substr($branch[0],0,1).(@$branch[1] ? substr($branch[1],0,1) : 'B').formRefNumberFormat($v['id'],2);
          $companyList[$i]['branchPrefix'] = $branchPrefix;
          $hasUserBranch = true;

          //@ Set Branch List separately
          $branchList[] = array(
            'label' => $v['branch'],
            'value' => $v['id'],
            'branchPrefix' => $branchPrefix
          );
          $i++;
        }//End if condition
      }//End foreach
    }else{
      $companyList[$i]['company_name'] = $vl['company_name'];
      $companyList[$i]['id'] = $vl['id'].'=>';
      $companyList[$i]['branchId'] = '';
      $companyList[$i]['branchPrefix'] = '';
      $hasUserCompanyWithoutBranch = true;
      $i++;
    }//End if condition
  }//End foreach
  $res = array('companyList' => $companyList, 'branchList' => $branchList, 'hasUserBranch' => $hasUserBranch, 'hasUserCompanyWithoutBranch' => $hasUserCompanyWithoutBranch);
  // print_rp($res);
  return $res;
}//End function

function recentUser($dashboard = false , $limit = 5){
  global $users_table,$users_role_table,$users_status_table,$session_user_id,$domainPath,$companies_table,$branches_table;
  $query ="
    SELECT 
    $users_table.*,
    $users_role_table.id AS role_id, $users_role_table.role AS role_name, $users_status_table.status AS status_name
    FROM $users_table   
    INNER JOIN $users_role_table  
    ON $users_table.role = $users_role_table.id
    INNER JOIN $users_status_table  
    ON $users_table.status = $users_status_table.id
    WHERE $users_table.id != '$session_user_id'
    ORDER BY $users_table.id DESC
    LIMIT $limit
  ";
  $pdo_res = executePDO($query);
  $arr = array();
  $companyIds = array();
  $branchIds = array();
  $i = 1;
  while($row = $pdo_res['data']->fetch()){
    $row['profileImage'] = $row['profileImage'] ? $domainPath.'/files/uploads/user_profiles/'.$row['profileImage'].'?k='.rand() : '';
    $row['name_slug'] = name_slug($row['first_name'].' '.@$row['last_name']);
    $row['dateTime'] = dateFormat($row['inserted_date'],$row['inserted_time']);
    $row['key'] = $i;
    $arr[] = $row;
    if($row['company_ref_ids']){$companyIds[] = $row['company_ref_ids'];}
    if($row['branch_ref_ids']){$branchIds[] = $row['branch_ref_ids'];}
    $i++;
  }//End while loop
  $arr = array_reverse($arr);

  //Get Companies and Branches name
  $companyData = @dbQuery("SELECT id,company_name FROM $companies_table WHERE id IN(".implode(',',$companyIds).")",array('indexAsId' => true))['data'];
  $branchData = @dbQuery("SELECT id,branch FROM $branches_table WHERE id IN(".implode(',',$branchIds).")",array('indexAsId' => true))['data'];
  foreach ($arr as $k => $value) {
    if($value['company_ref_ids']){
      $value['company_ref_ids'] = explode(',',$value['company_ref_ids']);
      $c = array();
      foreach($value['company_ref_ids'] as $v){$c[] = $companyData[$v]['company_name'];}//End Foreach
      $value['company_ref_ids'] = $c;
      $arr[$k] = $value;
    }//End if condition
    if($value['branch_ref_ids']){
      $value['branch_ref_ids'] = explode(',',$value['branch_ref_ids']);
      $b = array();
      foreach($value['branch_ref_ids'] as $v){$b[] = $branchData[$v]['branch'];}//End Foreach
      $value['branch_ref_ids'] = $b;
      $arr[$k] = $value;
    }//End if condition
  }//End foreach

  if($dashboard){
    return array_reverse($arr);
  }else{
    return json_encode(array('status' => true, 'data' => $arr));
  }//End if condition
}//End function

function getPODetails($poRefId){
  global $po_table,$coa_table,$companies_table,$branches_table,$list_item_table,$list_variety_table,$list_origin_table,$users_table;
  $poRes = dbQuery("
    SELECT
    po_table.*,
    po_table.purchase_price AS purchase_price,
    po_table.purchase_price AS rate,
    po_table.remarks AS remarks,
    po_table.remarks AS po_remarks,
    po_table.quantity as quantity, po_table.quantity as total_qty,
    coa_table1.ac_name,
    coa_table1.ac_name AS account_title,
    IFNULL(coa_table2.ac_name,'') AS seller,
    IFNULL(com_table.company_name,'') AS company_name,
    IFNULL(com_table.company_phone,'') AS company_phone,
    IFNULL(com_table.company_mobile,'') AS company_mobile,
    IFNULL(com_table.company_email,'') AS company_email,
    IFNULL(com_table.company_address,'') AS company_address,
    IFNULL(com_table.company_logo,'') AS company_logo,
    IFNULL(bra_table.branch,'') AS branch,
    item_table.item_name AS item,
    IFNULL(variety_table.variety_title,'') AS variety,
    IFNULL(origin_table.origin,'') AS origin,

    user_table1.first_name AS inserted_by_first_name,
    user_table1.last_name AS inserted_by_last_name,

    IFNULL(user_table2.first_name,'') AS updated_by_first_name,
    IFNULL(user_table2.last_name,'') AS updated_by_last_name

    FROM $po_table AS po_table
    LEFT JOIN $coa_table AS coa_table1 ON po_table.ac_ref_id = coa_table1.id
    LEFT JOIN $coa_table AS coa_table2 ON po_table.seller_ref_id = coa_table2.id
    LEFT JOIN $companies_table AS com_table ON po_table.buyer_as_company_ref_id = com_table.id
    LEFT JOIN $branches_table AS bra_table ON po_table.branch_ref_id = bra_table.id
    LEFT JOIN $list_item_table AS item_table ON po_table.item_ref_id = item_table.id
    LEFT JOIN $list_variety_table AS variety_table ON po_table.variety_ref_id = variety_table.id
    LEFT JOIN $list_origin_table AS origin_table ON po_table.origin_ref_id = origin_table.id

    LEFT JOIN $users_table AS user_table1 ON po_table.inserted_by = user_table1.id
    LEFT JOIN $users_table AS user_table2 ON po_table.updated_by = user_table2.id 

    WHERE po_table.id = '$poRefId'
  ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));

  $data = $poRes['data'][0];
  $data['brokery_details_json'] = @getBrokerNameAndTypeMultiFieldJSON($data['brokery_details_json']);
  $data['on_account_details_json'] = getOnAccountNameAndTypeMultiFieldJSON($data['on_account_details_json']);
  $data['delivery_details_json'] = getDeliveryMethidNameMultiFieldJSON($data['delivery_details_json']);

  $data['term_type'] = getDropdownNameById($data['term_ref_id']);
  $data['packing'] = gePackingById($data['packing_ref_id']);

  $data['term_days'] = $data['term_days'] ? @$data['term_days'] : '0';

  $poRes['data'] = $data;
  return $poRes;
}//End function

function getPORDetails($porRefId, $poRefId = false){
  global $por_table,$po_table,$so_table,$list_godown_table,$list_loader_table,$list_transporter_table,$users_table;
  $query = "
    SELECT
    por_table.*,
    po_table.po_number,
    po_table.purchase_price,
    godown_table.godown_name,
    loader_table.loader_name,
    transporter_table.transporter_name,
    user_table1.first_name AS inserted_by_first_name,
    user_table1.last_name AS inserted_by_last_name,
    IFNULL(user_table2.first_name,'') AS updated_by_first_name,
    IFNULL(user_table2.last_name,'') AS updated_by_last_name,
    IFNULL(so_table.so_number,'') AS so_number
    FROM $por_table AS por_table
    LEFT JOIN $po_table AS po_table ON por_table.po_ref_id = po_table.id
    LEFT JOIN $so_table AS so_table ON por_table.cross_so_ref_id = so_table.id
    LEFT JOIN $list_godown_table AS godown_table ON por_table.godown_ref_id = godown_table.id
    LEFT JOIN $list_loader_table AS loader_table ON por_table.loader_ref_id = loader_table.id
    LEFT JOIN $list_transporter_table AS transporter_table ON por_table.transporter_ref_id = transporter_table.id
    LEFT JOIN $users_table AS user_table1 ON por_table.inserted_by = user_table1.id
    LEFT JOIN $users_table AS user_table2 ON por_table.updated_by = user_table2.id";

  if($poRefId){
    $query .= " WHERE por_table.po_ref_id = '$poRefId'";
  }else{
    $query .= " WHERE por_table.id = '$porRefId'";
  }//End if condition
  // echo $query;
  $res = dbQuery($query,array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
  // print_rp($res);
  $resData = array();
  foreach ($res['data'] as $v) {
    $data = $v;
    $data['lot_details_json'] = getLotNumberMultiFieldJSON($data['lot_details_json']);
    $data['amount_simple'] = (($data['cross_sor_quantity'] ? $data['cross_sor_quantity'] : array_sum(explode(',',$data['lot_quantity']))) * $data['purchase_price']);
    $data['amount'] = addDefaultDecimal($data['amount_simple'],true);
  
    if($data['totalBrokery'] AND $data['sukri']){
      $data['totalBrokery'] = ($data['totalBrokery'] - $data['sukri']);  
    }//End if condition
  
    $data['totalBrokery'] = $data['totalBrokery'] ? addDefaultDecimal($data['totalBrokery'],true) : '-';
    $data['sukri'] = $data['sukri'] ? addDefaultDecimal($data['sukri'],true) : '-';
    $resData[] = $data;
  }//End foreach

  $res['data'] = $porRefId ? $resData[0] : $resData;
  return $res;
}//End function

function getSODetails($soRefId){
  global $so_table,$coa_table,$companies_table,$branches_table,$list_item_table,$list_variety_table,$list_origin_table,$users_table;
  $soRes = dbQuery("
    SELECT
    so_table.*,so_table.selling_price AS selling_price,so_table.selling_price AS rate,
    so_table.quantity as quantity, so_table.quantity as total_qty,
    so_table.remarks AS remarks,
    so_table.remarks AS so_remarks,
    coa_table1.ac_name AS ac_name,
    coa_table1.ac_name AS account_title,
    
    IFNULL(com_table.company_name,'') AS company_name,
    IFNULL(com_table.company_phone,'') AS company_phone,
    IFNULL(com_table.company_mobile,'') AS company_mobile,
    IFNULL(com_table.company_email,'') AS company_email,
    IFNULL(com_table.company_address,'') AS company_address,
    IFNULL(com_table.company_logo,'') AS company_logo,

    IFNULL(bra_table.branch,'') AS branch,
    IFNULL(coa_table2.ac_name,'') AS buyer,
    item_table.item_name AS item,
    IFNULL(variety_table.variety_title,'') AS variety,
    IFNULL(origin_table.origin,'') AS origin,

    user_table1.first_name AS inserted_by_first_name,
    user_table1.last_name AS inserted_by_last_name,

    IFNULL(user_table2.first_name,'') AS updated_by_first_name,
    IFNULL(user_table2.last_name,'') AS updated_by_last_name

    FROM $so_table AS so_table
    LEFT JOIN $coa_table AS coa_table1 ON so_table.ac_ref_id = coa_table1.id
    LEFT JOIN $coa_table AS coa_table2 ON so_table.buyer_ref_id = coa_table2.id
    LEFT JOIN $companies_table AS com_table ON so_table.seller_as_company_ref_id = com_table.id
    LEFT JOIN $branches_table AS bra_table ON so_table.branch_ref_id = bra_table.id
    LEFT JOIN $list_item_table AS item_table ON so_table.item_ref_id = item_table.id
    LEFT JOIN $list_variety_table AS variety_table ON so_table.variety_ref_id = variety_table.id
    LEFT JOIN $list_origin_table AS origin_table ON so_table.origin_ref_id = origin_table.id

    LEFT JOIN $users_table AS user_table1 ON so_table.inserted_by = user_table1.id
    LEFT JOIN $users_table AS user_table2 ON so_table.updated_by = user_table2.id 

    WHERE so_table.id = '$soRefId'
  ",array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
  // print_r($soRes);
  $data = $soRes['data'][0];
  $data['brokery_details_json'] = getBrokerNameAndTypeMultiFieldJSON($data['brokery_details_json']);
  $data['on_acc_buyer_reduce_json'] = getOnAccountReduceNameAndTypeFromJSON($data['on_acc_buyer_reduce_json']);
  $data['delivery_details_json'] = getDeliveryMethidNameMultiFieldJSON($data['delivery_details_json']);


  $data['term_type'] = getDropdownNameById($data['term_ref_id']);
  $data['packing'] = gePackingById($data['packing_ref_id']);
  
  $data['term_days'] = $data['term_days'] ? @$data['term_days'] : '0';
  $soRes['data'] = $data;
  return $soRes;
}//End function

function getSORDetails($sorRefId,$soRefId = false){
  global $sor_table,$so_table,$po_table,$list_godown_table,$list_loader_table,$list_transporter_table,$users_table;
  $query = "
    SELECT
    sor_table. *,

    so_table.so_number,
    so_table.selling_price,
    godown_table.godown_name,
    loader_table.loader_name,
    transporter_table.transporter_name,
    user_table1.first_name AS inserted_by_first_name,
    user_table1.last_name AS inserted_by_last_name,
    IFNULL(user_table2.first_name,'') AS updated_by_first_name,
    IFNULL(user_table2.last_name,'') AS updated_by_last_name,
    IFNULL(po_table.po_number,'') AS po_number

    FROM $sor_table AS sor_table
    LEFT JOIN $so_table AS so_table ON sor_table.so_ref_id = so_table.id
    LEFT JOIN $po_table AS po_table ON sor_table.cross_po_ref_id = po_table.id
    LEFT JOIN $list_godown_table AS godown_table ON sor_table.godown_ref_id = godown_table.id
    LEFT JOIN $list_loader_table AS loader_table ON sor_table.loader_ref_id = loader_table.id
    LEFT JOIN $list_transporter_table AS transporter_table ON sor_table.transporter_ref_id = transporter_table.id
    LEFT JOIN $users_table AS user_table1 ON sor_table.inserted_by = user_table1.id
    LEFT JOIN $users_table AS user_table2 ON sor_table.updated_by = user_table2.id";
    
  if($soRefId){
    $query .= " WHERE sor_table.so_ref_id = '$soRefId'";
  }else{
    $query .= " WHERE sor_table.id = '$sorRefId'";
  }//End if condition

  $res = dbQuery($query,array('dateFormat' => array('inserted_date,updated_date','M jS Y')));
  $resData = array();
  // $data = $res['data'][0];
  foreach ($res['data'] as $v) {
    $data = $v;
    $data['lot_details_json'] = getLotNumberMultiFieldJSON($data['lot_details_json']);
    $data['amount_simple'] = (($data['cross_por_quantity'] ? $data['cross_por_quantity'] : array_sum(explode(',',$data['lot_quantity']))) * $data['selling_price']);
    $data['amount'] = addDefaultDecimal($data['amount_simple'],true);
   
    if($data['totalBrokery'] AND $data['sukri']){
      $data['totalBrokery'] = ($data['totalBrokery'] - $data['sukri']);  
    }//End if condition
    
    $data['totalBrokery'] = $data['totalBrokery'] ? addDefaultDecimal($data['totalBrokery'],true) : '-';
    $data['sukri'] = $data['sukri'] ? addDefaultDecimal($data['sukri'],true) : '-';
    $resData[] = $data;
  }//End foreach
  $res['data'] = $sorRefId ? $resData[0] : $resData;
  return $res;  
}//End function

function totalPOQtyReceived($poId,$porId = false){
  global $por_table;
  $query = "SELECT lot_quantity,cross_sor_quantity FROM $por_table WHERE po_ref_id = '$poId'";
  if($porId){$query .= " AND id != '$porId'";}
  $res = dbQuery($query)['data'];
  $totalReceivedQty = array();
  foreach($res as $v){$totalReceivedQty[] = $v['lot_quantity'] ? array_sum(explode(',',$v['lot_quantity'])) : $v['cross_sor_quantity'];}//End foreach
  return $totalReceivedQty = array_sum($totalReceivedQty);
}//End if condition

function totalSOQtyDelivered($soId,$sorId = false){
  // echo $soId.' - '.$sorId;
  global $sor_table;
  $query = "SELECT lot_quantity,cross_por_quantity FROM $sor_table WHERE so_ref_id = '$soId'";
  if($sorId){$query .= " AND id != '$sorId'";}
  $res = dbQuery($query)['data'];
  $totalDeliveredQty = array();
  foreach($res as $v){$totalDeliveredQty[] = $v['lot_quantity'] ? array_sum(explode(',',$v['lot_quantity'])) : $v['cross_por_quantity'];}//End foreach
  return $totalDeliveredQty = array_sum($totalDeliveredQty);
}//End if condition

function getCOANameByIds($ids){
  global $coa_table;
  $res = dbQuery("SELECT id,ac_name FROM $coa_table WHERE id IN ($ids)",array('indexAsId' => true))['data'];
  $nameArr = array();
  foreach(explode(',',$ids) as $v){$nameArr[] = $res[$v]['ac_name'];}
  return $nameArr;
}//End function

function getExpensesAcByGroup($groupId,$groupEXPAcRefIds){
  global $coa_table;
  $query = "SELECT id AS value,ac_name AS label FROM $coa_table WHERE";
  if(!$groupEXPAcRefIds){
   $query .=  " exp_cat_dropdown_ref_id = '$groupId'";
  }else{
    $query .=  " id IN ($groupEXPAcRefIds)";
  }//End if condition
  
  $res = dbQuery($query,array('reverse' => true));
  #Set array length as count array
  $lengthArr = array();
  $groupAcRefIds = array();
  foreach($res['data'] as $k => $v){
    $lengthArr[] = ($k+1);
    $groupAcRefIds[] = $v['value'];
  }//End foreach
  $res['accountsCountInArr'] = $lengthArr;
  $res['groupAcRefIds'] = implode(',',$groupAcRefIds);
  return $res;
}//End function

function getExpenseListByFormTransType($formTransType,$groupStatus = false){
  global $ex_table,$po_table,$im_table,$lot_list_table,$list_godown_table,$coa_table;
  $query = "
    SELECT
    ex_table.id,
    ex_table.tr_code,
    ex_table.ex_date,
    ex_table.form_transaction_type,
    ex_table.group_status,
    coa_pt_table.ac_name AS paid_to,
    po_table.po_number,
    im_table.im_number,
    CONCAT('LOT-',lot_table.lot_number,'-',gd_table.godown_abbr) AS lot_number,
    coa_pf_table.ac_name AS paid_from,
    ex_table.amount
    
    FROM $ex_table AS ex_table
    LEFT JOIN $po_table AS po_table ON ex_table.ref_number_po = po_table.id
    LEFT JOIN $im_table AS im_table ON ex_table.ref_number_im = im_table.id
    LEFT JOIN $lot_list_table AS lot_table ON ex_table.ref_number_lot = lot_table.id
    LEFT JOIN $list_godown_table AS gd_table ON lot_table.godown_ref_id = gd_table.id
    LEFT JOIN $coa_table AS coa_pt_table ON ex_table.paid_to_ref_id = coa_pt_table.id
    LEFT JOIN $coa_table AS coa_pf_table ON ex_table.paid_from_ref_id = coa_pf_table.id
    WHERE 
  ";

  if($formTransType !== 'all'){
    $query .= "form_transaction_type = '$formTransType' AND ".setTransactionYearForLog(false,'ex_table.ex_date');
  }else{
    $query .= setTransactionYearForLog(false,'ex_table.ex_date'); 
  }//End if condition

  if($groupStatus){
    $query .= " AND group_status = '$groupStatus'";
  }//End if condition
  // echo $query;
  $pdo_res = executePDO($query);
  // print_rp($pdo_res);
  $arr = array();
  $i = 1;
  $formTypeCountArr = array('singleCount' => 0, 'multiCount' => 0, 'groupCount' => 0, 'groupCompleteCount' => 0, 'groupPartialCount' => 0);
  while($row = $pdo_res['data']->fetch()){
  $row['key'] = $i;
  $row['paid_to'] = $row['paid_to'] ? $row['paid_to'] : '(Multi Accounts)';
  $row['amount_decimal'] = addDefaultDecimal($row['amount'],true);
  $row['ref_no'] = '-';
  if($row['po_number']){$row['ref_no'] = $row['po_number'];}
  if($row['im_number']){$row['ref_no'] = $row['im_number'];}
  if($row['lot_number']){$row['ref_no'] = $row['lot_number'];}
  unset($row['po_number'],$row['im_number'],$row['lot_number']);

  #Set Count
  if($row['form_transaction_type'] === 'single'){$formTypeCountArr['singleCount']++;}//End if condition
  if($row['form_transaction_type'] === 'multi'){$formTypeCountArr['multiCount']++;}//End if condition
  if($row['form_transaction_type'] === 'group'){$formTypeCountArr['groupCount']++;}//End if condition
  if($row['group_status'] === 'complete'){$formTypeCountArr['groupCompleteCount']++;}//End if condition
  if($row['group_status'] === 'partial'){$formTypeCountArr['groupPartialCount']++;}//End if condition
  $row['form_transaction_type'] = ucfirst($row['form_transaction_type']);
  $arr[] = $row;
  $i++;
  }//End while loop

  //Detect if data has more then one type or not
  $statusArr = array(
    ($formTypeCountArr['singleCount'] > 0 ? 'true' : 'false'),
    ($formTypeCountArr['multiCount'] > 0 ? 'true' : 'false'),
    ($formTypeCountArr['groupCount'] > 0 ? 'true' : 'false')
  );
  $count = array();
  foreach($statusArr as $element){$count[$element] = (@$count[$element] || 0) + 1;}//End foreach
  $allowTabs = (@$count['true'] > 1) ? true : false;


  return array('status' => true, 'data' => array_reverse($arr), 'formTypeCountArr' => $formTypeCountArr, 'allowTabs' => $allowTabs);
}//End function


function setTransactionYearForLog($whereLabel = false,$dateCol,$skipColArr = false){
  $whereCol = array();
  // print_rp($_SESSION['settings']['ust']);

  //@ If Current year in ON then set current year otherwise set given years
  if($_SESSION['settings']['ust']['general']['currentTransactionYear']){
    $years = array(date('Y'));
  }else{
    $years = explode(',', $_SESSION['settings']['ust']['general']['selectedTransactionYear']);
  }//End if condition

  foreach ($years as $v) {$whereCol[] = "($dateCol LIKE '%$v%')";}//End foreach
  $whereCol = '('.implode(' OR ',$whereCol).')';

  if($skipColArr){
    $statusWhereCol = array();
    $colVal = explode(',',$skipColArr[1]);
    foreach ($colVal as $k => $v) {
      $statusWhereCol[] = "($skipColArr[0] = '$v' AND DATE_FORMAT(STR_TO_DATE($dateCol,'%d-%m-%Y'),'%Y') <= '".max($years)."')";
    }//End foreach
    $statusWhereCol = '('.implode(' OR ',$statusWhereCol).')';
    $whereCol = $whereCol.' OR '.$statusWhereCol;
  }//End if condition

  return ($whereLabel ? 'WHERE ' :'').$whereCol;
}//End function



?>