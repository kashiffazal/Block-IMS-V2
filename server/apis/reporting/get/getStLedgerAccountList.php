<?php



  //@ Getting all variables from $_GET query like object 
  if(@$_GET['query']){
    $_GET['query'] = str_replace(array('{','}'), array('',''), $_GET['query']);
    $_GET['query'] = explode(',', $_GET['query']);
    $query = array();
    foreach ($_GET['query'] as $v) {
      $v = explode(':', $v);
      $query[$v[0]] = $v[1];
    }//End foreach

    //? Remove godown id from lot_ref_id
    if(@$query['lot_ref_id']){$query['lot_ref_id'] = explode('=>', $query['lot_ref_id'])[0];}

  }//End if condition
  //@=================================================//


  // print_rp($query);
  // print_rp($_GET);
  // die();
  //@ Getting Company List on every initial list
  $companyList = array();
  if(@$value){$companyList = getCompanyListWithBranches(true);}

  //@ Setting Company and Branch Variable after explode
  
  $companyRefId = @$query['company_ref_id'] ? explode('=>',$query['company_ref_id']) : array('','');
  // print_rp($companyRefId);
  $query['company_ref_id'] = $companyRefId[0];
  $query['branch_ref_id'] = @$companyRefId[1];


  //@ Creating a function to get Purchase/Contract Account to reuse
  function getContractList($companyRefId = false, $branchRefId = false){
    global $lot_quantity_table,$coa_table;
    $whereCon = '';
    if($companyRefId){$whereCon = " WHERE lq.company_ref_id = '".$companyRefId."' AND lq.branch_ref_id = '".@$branchRefId."' ";}//End if condition

    $query = "
      SELECT 
        lq.ac_ref_id AS value, coa.ac_name AS label 
        FROM $lot_quantity_table AS lq 
        INNER JOIN $coa_table AS coa ON lq.ac_ref_id = coa.id
        $whereCon 
        GROUP BY lq.ac_ref_id
      ";
    // echo $query;
    $data = dbQuery($query)['data'];
    array_unshift($data,...[
      array('value' => 'all=>all', 'label' => 'All Purchase Accounts', 'key' => -3),
      array('value' => 'all=>44', 'label' => 'All Local Purchase Accounts', 'key' => -2),
      array('value' => 'all=>45', 'label' => 'All Import Purchase Accounts', 'key' => -1)
    ]);

    return $data;

  }//End function



  //@ Getting Purchase account, item, variety, origin ect from lot_quantity table (those accounts who have stock history) 
  if(@$value === 'contracts'){
    
    $data = getContractList();

  }else if(@$value === 'item'){
  
    $data = dbQuery("SELECT lq.item_ref_id AS value, it.item_name AS label FROM $lot_quantity_table AS lq INNER JOIN $list_item_table AS it ON lq.item_ref_id = it.id GROUP BY lq.item_ref_id")['data'];
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Items', 'key' => -1)]);
  
  }else if(@$value === 'variety'){

    $data = dbQuery("
      SELECT CONCAT(lq.variety_ref_id,'=>',lq.item_ref_id) AS value, CONCAT(vt.variety_title,' (',it.item_abbr,')') AS label 
      FROM $lot_quantity_table AS lq 
      INNER JOIN $list_variety_table AS vt ON lq.variety_ref_id = vt.id
      INNER JOIN $list_item_table AS it ON vt.item_ref_id = it.id 
      GROUP BY CONCAT(lq.variety_ref_id,'=>',lq.item_ref_id)
    ")['data'];
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Varieties', 'key' => -1)]);
  
  }else if(@$value === 'origin'){

    $data = dbQuery("
      SELECT lq.origin_ref_id AS value, ori.origin AS label 
      FROM $lot_quantity_table AS lq 
      INNER JOIN $list_origin_table AS ori ON lq.origin_ref_id = ori.id 
      GROUP BY lq.origin_ref_id
    ")['data'];
    // print_rp($data);
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Origins', 'key' => -1)]);
  
  }else if(@$value === 'godown'){

    $data = dbQuery("
      SELECT lq.godown_ref_id AS value, gd.godown_name AS label 
      FROM $lot_quantity_table AS lq 
      INNER JOIN $list_godown_table AS gd ON lq.godown_ref_id = gd.id 
      GROUP BY lq.godown_ref_id
    ")['data'];
    // print_rp($data);
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Godowns', 'key' => -1)]);

  }else if(@$value === 'lot'){
  
    $data = dbQuery("
      SELECT CONCAT(lq.lot_ref_id,'=>',lq.godown_ref_id) AS value, CONCAT(lt.lot_number,' (',gd.godown_abbr,')') AS label 
      FROM $lot_quantity_table AS lq 
      INNER JOIN $lot_list_table AS lt ON lq.lot_ref_id = lt.id
      INNER JOIN $list_godown_table AS gd ON lt.godown_ref_id = gd.id 
      GROUP BY CONCAT(lq.lot_ref_id,'=>',lq.godown_ref_id)
    ")['data'];
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Lots', 'key' => -1)]);
    
  }else if(@$value === 'onAccounts'){

    $data = dbQuery("SELECT ac.on_account_ref_id AS value, coa.ac_name AS label FROM $po_so_on_account_table AS ac INNER JOIN $coa_table AS coa ON ac.on_account_ref_id = coa.id GROUP BY ac.on_account_ref_id")['data'];
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All On Accounts', 'key' => -1)]);

  }else if($_GET['label'] === 'contracts'){

    $data = getContractList($query['company_ref_id'],$query['branch_ref_id']);
  
  }else if($_GET['label'] === 'item'){

    $table = @$query['on_account_ref_id'] ? $po_so_on_account_table : $lot_quantity_table;
    //@ Getting Item List
    $sqlQuery = "
      SELECT lq.item_ref_id AS value, it.item_name AS label 
      FROM $table AS lq 
      INNER JOIN $list_item_table AS it ON lq.item_ref_id = it.id
    ";
    $whereCon = array();
    if(@$query['ac_ref_id']){$whereCon[] = "lq.ac_ref_id = '".$query['ac_ref_id']."'";}//End if condition
    if(@$query['variety_ref_id']){
      $vRefId = explode('=>',$query['variety_ref_id']);
      $whereCon[] = "lq.variety_ref_id = '".$vRefId[0]."'";
    }//End if condition
    if(@$query['origin_ref_id']){$whereCon[] = "lq.origin_ref_id = '".$query['origin_ref_id']."'";}//End if condition
    if(@$query['godown_ref_id']){$whereCon[] = "lq.godown_ref_id = '".$query['godown_ref_id']."'";}//End if condition
    if(@$query['lot_ref_id']){$whereCon[] = "lq.lot_ref_id = '".$query['lot_ref_id']."'";}//End if condition
    if(@$query['on_account_ref_id']){$whereCon[] = "lq.on_account_ref_id = '".$query['on_account_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.item_ref_id";
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'item' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Items', 'key' => -1)]);

  }else if($_GET['label'] === 'purchase_ac'){
    //@ Getting Purchase List
    $sqlQuery = "
      SELECT lq.ac_ref_id AS value, coa.ac_name AS label
      FROM $lot_quantity_table AS lq 
      INNER JOIN $coa_table AS coa ON lq.ac_ref_id = coa.id
    ";
    $whereCon = array();
    if(@$query['item_ref_id']){$whereCon[] = "lq.item_ref_id = '".$query['item_ref_id']."'";}
    else if(@$query['variety_ref_id']){
      $vRefId = explode('=>',$query['variety_ref_id']);
      $whereCon[] = "lq.item_ref_id = '".$vRefId[1]."' AND lq.variety_ref_id = '".$vRefId[0]."'";
    }//End if condition
    if(@$query['origin_ref_id']){$whereCon[] = "lq.origin_ref_id = '".$query['origin_ref_id']."'";}//End if condition
    if(@$query['godown_ref_id']){$whereCon[] = "lq.godown_ref_id = '".$query['godown_ref_id']."'";}//End if condition
    if(@$query['lot_ref_id']){$whereCon[] = "lq.lot_ref_id = '".$query['lot_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.ac_ref_id";
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'purchase_ac' && sizeof($data) > 1) && 
    array_unshift($data,...[
      array('value' => 'all=>all', 'label' => 'All Purchase Accounts', 'key' => -3),
      array('value' => 'all=>44', 'label' => 'All Local Purchase Accounts', 'key' => -2),
      array('value' => 'all=>45', 'label' => 'All Import Purchase Accounts', 'key' => -1)
    ]);

  }else if($_GET['label'] === 'on_acc_purchase'){
    //@ Getting Purchase List
    $sqlQuery = "
      SELECT ac.ac_ref_id AS value, coa.ac_name AS label
      FROM $po_so_on_account_table AS ac 
      INNER JOIN $coa_table AS coa ON ac.ac_ref_id = coa.id 
    ";
    $whereCon = array();
    if(@$query['on_account_ref_id']){$whereCon[] = "ac.on_account_ref_id = '".$query['on_account_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "ac.company_ref_id = '".$query['company_ref_id']."' AND ac.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY ac.ac_ref_id";
    $data = dbQuery($sqlQuery)['data'];
  
  }else if($_GET['label'] === 'variety'){
    $table = @$query['on_account_ref_id'] ? $po_so_on_account_table : $lot_quantity_table;
    //@ Getting Variety List
    $sqlQuery = "SELECT";
    if( $_GET['entry'] === 'variety' ){
      $sqlQuery .= " CONCAT(lq.variety_ref_id,'=>',lq.item_ref_id) AS value, CONCAT(vr.variety_title,' - ',it.item_abbr) AS label"; 
    }else{
      $sqlQuery .= " lq.variety_ref_id AS value, vr.variety_title AS label";
    }//End if condition
    $sqlQuery .= " FROM $table AS lq 
      INNER JOIN $list_variety_table AS vr ON lq.variety_ref_id = vr.id
      INNER JOIN $list_item_table AS it ON lq.item_ref_id = it.id
    ";

    $whereCon = array();
    if(@$query['item_ref_id']){$whereCon[] = "lq.item_ref_id = '".@$query['item_ref_id']."'";}//End if condition
    if(@$query['ac_ref_id']){$whereCon[] = "lq.ac_ref_id = '".@$query['ac_ref_id']."'";}//End if condition
    if(@$query['origin_ref_id']){$whereCon[] = "lq.origin_ref_id = '".@$query['origin_ref_id']."'";}//End if condition
    if(@$query['godown_ref_id']){$whereCon[] = "lq.godown_ref_id = '".@$query['godown_ref_id']."'";}//End if condition
    if(@$query['lot_ref_id']){$whereCon[] = "lq.lot_ref_id = '".@$query['lot_ref_id']."'";}//End if condition
    if(@$query['on_account_ref_id']){$whereCon[] = "lq.on_account_ref_id = '".$query['on_account_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.variety_ref_id";
    $data = dbQuery($sqlQuery)['data'];
  
    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'variety' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Varieties', 'key' => -1)]);

  }else if($_GET['label'] === 'origin'){
    $table = @$query['on_account_ref_id'] ? $po_so_on_account_table : $lot_quantity_table;
    //@ Getting Origin List
    $sqlQuery = "
      SELECT lq.origin_ref_id AS value, ori.origin AS label 
      FROM $table AS lq 
      INNER JOIN $list_origin_table AS ori ON lq.origin_ref_id = ori.id
    ";
    $whereCon = array();
    if(@$query['item_ref_id']){$whereCon[] = "lq.item_ref_id = '".@$query['item_ref_id']."'";}//End if condition
    if(@$query['variety_ref_id']){
      $vRefId = explode('=>',$query['variety_ref_id']);
      $whereCon[] = "lq.variety_ref_id = '".$vRefId[0]."'";
    }//End if condition
    if(@$query['ac_ref_id']){$whereCon[] = "lq.ac_ref_id = '".@$query['ac_ref_id']."'";}//End if condition
    if(@$query['godown_ref_id']){$whereCon[] = "lq.godown_ref_id = '".@$query['godown_ref_id']."'";}//End if condition
    if(@$query['lot_ref_id']){$whereCon[] = "lq.lot_ref_id = '".@$query['lot_ref_id']."'";}//End if condition
    if(@$query['on_account_ref_id']){$whereCon[] = "lq.on_account_ref_id = '".$query['on_account_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.origin_ref_id";
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'origin' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Origins', 'key' => -1)]);

  }else if($_GET['label'] === 'godown'){
   
    $table = @$query['on_account_ref_id'] ? $po_so_on_account_table : $lot_quantity_table;
    //@ Getting Godown List
    $sqlQuery = "
      SELECT lq.godown_ref_id AS value, gd.godown_name AS label 
      FROM $table AS lq 
      INNER JOIN $list_godown_table AS gd ON lq.godown_ref_id = gd.id
    ";
    $whereCon = array();
    if(@$query['item_ref_id']){$whereCon[] = "lq.item_ref_id = '".@$query['item_ref_id']."'";}//End if condition
    if(@$query['variety_ref_id']){
      $vRefId = explode('=>',$query['variety_ref_id']);
      $whereCon[] = "lq.variety_ref_id = '".$vRefId[0]."'";
    }//End if condition
    if(@$query['ac_ref_id']){$whereCon[] = "lq.ac_ref_id = '".@$query['ac_ref_id']."'";}//End if condition
    if(@$query['lot_ref_id']){$whereCon[] = "lq.lot_ref_id = '".@$query['lot_ref_id']."'";}//End if condition
    if(@$query['on_account_ref_id']){$whereCon[] = "lq.on_account_ref_id = '".$query['on_account_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition

    if(@$query['origin_ref_id']){$whereCon[] = "lq.origin_ref_id = '".@$query['origin_ref_id']."'";}//End if condition   
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.godown_ref_id";
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'godown' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Godowns', 'key' => -1)]);

  }else if($_GET['label'] === 'lot'){
    //@ Getting Lot List
    $sqlQuery = "
      SELECT lq.lot_ref_id AS value, lt.lot_number AS label 
      FROM $lot_quantity_table AS lq 
      INNER JOIN $lot_list_table AS lt ON lq.lot_ref_id = lt.id
    ";
    $whereCon = array();
    if(@$query['item_ref_id']){$whereCon[] = "lq.item_ref_id = '".@$query['item_ref_id']."'";}//End if condition
    if(@$query['variety_ref_id']){
      $vRefId = explode('=>',$query['variety_ref_id']);
      $whereCon[] = "lq.variety_ref_id = '".$vRefId[0]."'";
    }//End if condition
    if(@$query['ac_ref_id']){$whereCon[] = "lq.ac_ref_id = '".@$query['ac_ref_id']."'";}//End if condition
    if(@$query['origin_ref_id']){$whereCon[] = "lq.origin_ref_id = '".@$query['origin_ref_id']."'";}//End if condition
    if(@$query['godown_ref_id']){$whereCon[] = "lq.godown_ref_id = '".@$query['godown_ref_id']."'";}//End if condition
    if(@$query['company_ref_id']){$whereCon[] = "lq.company_ref_id = '".$query['company_ref_id']."' AND lq.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY lq.lot_ref_id";
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'lot' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All Lots', 'key' => -1)]);

  }else if($_GET['label'] === 'onAccounts'){
    //@ Getting On Account List
    $sqlQuery = "
      SELECT ac.on_account_ref_id AS value, coa.ac_name AS label 
      FROM $po_so_on_account_table AS ac 
      INNER JOIN $coa_table AS coa ON ac.on_account_ref_id = coa.id
    ";
    $whereCon = array();
    if(@$query['company_ref_id']){$whereCon[] = "ac.company_ref_id = '".$query['company_ref_id']."' AND ac.branch_ref_id = '".$query['branch_ref_id']."'";}//End if condition
    $sqlQuery .= (sizeof($whereCon) > 0  ? ' WHERE '.implode(' AND ',$whereCon) : '')." GROUP BY ac.on_account_ref_id";  
    $data = dbQuery($sqlQuery)['data'];

    //@ Add all option if there are more the 1 value
    ($_GET['entry'] === 'onAccounts' && sizeof($data) > 1) && 
    array_unshift($data,...[array('value' => 'all=>all', 'label' => 'All On Accounts', 'key' => -1)]);

  }//End if condition

  $res = array('status' => true, 'data' => $data, 'companyList' => $companyList);
  // print_rp($res);
  echo json_encode($res);
?>