<?php
  // $json = json_decode(file_get_contents('./settingJSON/defaultAppSettings.json'),true);
  $json = dbQuery("SELECT default_json_data FROM $setting_table WHERE COALESCE(user_ref_id, '') = ''");
  $json = json_decode($json['data'][0]['default_json_data'],true);

  $json = $json['form'][$_GET['formName']]['gjNarration'];
  $res = array('status' => true, 'data' => $json);
  
  if($_GET['formName'] === 'po'){
    $res['data']['vars'] = array('account_title','seller','item','variety','origin','no_of_bags','total_qty','received_qty','broker_name','broker_type','broker_rate','rate','term_days','term_date','packing','po_remarks','por_remarks');
    $res['data']['vars_vals'] = array('Local Purchase / Beans','Marzuk','Yellow Pease','A+','Canada','450','48000','24000','Nabil Broker','Per kg','2.5','157','4','11-05-2022','25','This is dummy PO remarks','This is dummy POR remarks');
  }//End if condition

  if($_GET['formName'] === 'so'){
    $res['data']['vars'] = array('account_title','buyer','item','variety','origin','no_of_bags','total_qty','paid_qty','broker_name','broker_type','broker_rate','rate','term_days','term_date','packing','so_remarks','sor_remarks');
    $res['data']['vars_vals'] = array('Local Purchase / Beans','Khalid Traders','Yellow Pease','A+','Canada','450','48000','24000','Nabil Broker','Per kg','2.5','157','4','11-05-2022','25','This is dummy SO remarks','This is dummy SOR remarks');
  }//End if condition

  if($_GET['formName'] === 'py'){
    $res['data']['vars'] = array('paid_to','paid_from','ref_number','item','remarks');
    $res['data']['vars_vals'] = array('Marzuk','Meezan Bank','PO-0001-2022','Lentils','This is dummy remarks');
  }//End if condition

  if($_GET['formName'] === 're'){
    $res['data']['vars'] = array('received_in','received_from','ref_number_so_im','ref_number_so_im_with_amount','so_item','ref_number_po_im','ref_number_po_im_with_amount','po_item','remarks');
    $res['data']['vars_vals'] = array('Meezan Bank','Khalid Traders','SO-0008-2021,SO-0010-2021','SO-0008-2021 1200,SO-0010-2021 1500','Lentils','PO-0004-2021','PO-0004-2021 2700','Kabuli Check Peas','This is dummy remarks');
  }//End if condition
  
  if($_GET['formName'] === 'ex'){
    $res['data']['vars'] = array('paid_to','paid_from','ref_number','item','remarks');
    $res['data']['vars_vals'] = array('Marzuk','Meezan Bank','PO-0001-2022','Lentils','This is dummy remarks');
  }//End if condition

  if($_GET['formName'] === 'ch'){
    $res['data']['vars'] = array('received_in','received_from','ref_number_so_im','ref_number_so_im_with_amount','so_item','ref_number_po_im','ref_number_po_im_with_amount','po_item','remarks');
    $res['data']['vars_vals'] = array('Meezan Bank','Khalid Traders','SO-0008-2021,SO-0010-2021','SO-0008-2021 1200,SO-0010-2021 1500','Lentils','PO-0004-2021','PO-0004-2021 2700','Kabuli Check Peas','This is dummy remarks');
  }//End if condition

  if($_GET['formName'] === 'gj'){
    $res['data']['vars'] = array('ac_title_debit','ac_title_credit','ac_title_with_amount_debit','ac_title_with_amount_credit','debit','credit','description');
    $res['data']['vars_vals'] = array('Godown Rent','Cash','Godown Rent 2000','Cash 2000','2000','2000','This is dummy remarks');
  }//End if condition


  echo json_encode($res);
?>