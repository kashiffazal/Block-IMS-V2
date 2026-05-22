<?php
  
  // include "../apis/mutual/mutual_function_list.php";//$newUserEmailContent
  // $res = createOrUpdateInvoicePO('62');
  // print_rp($res);

  // include "../apis/usersManagement/post/email_templates/addNewUserTemplate.php";//$newUserEmailContent
  // $receiver = array('name' =>  'Kashif Fazal', 'email' => 'kashiffazalfullstack@gmail.com');
  // $res = emailPHPMailer($emailSenderArr,array($receiver),$newUserEmailContent,$SMTPCred,false,array(),$emailBCCArr);
  // print_rp($res);

  // $data = file_get_contents('../apis/test/get/bi_gj.json'); //data read from json file
  // $data = json_decode($data,true);
  // $gjData = array();
  // foreach ($data as $k => $v) {if(strpos($v['gj_ref_no'], 'GJ-') !== false){
  //   $entries = dbQuery("SELECT * FROM $gj_entries_table WHERE gj_log_ref_id = '".$v['id']."'")['data'];
    
  //   $mt = array();
  //   $tAc = array();
  //   $tDr = array();
  //   $tCr = array();
  //   // $tDe = array();
  //   foreach ($entries as $ke => $en) {
  //     $mt['account_title'][$ke+1] = $en['account_ref_id'];
  //     $mt['debit'][$ke+1] = $en['debit'];
  //     $mt['credit'][$ke+1] = $en['credit'];
  //     $mt['description'][$ke+1] = $en['description'];
  //     $tAc[$ke+1] = $en['account_ref_id'];
  //     $tDr[$ke+1] = $en['debit'];
  //     $tCr[$ke+1] = $en['credit'];
  //     // $tDe[$key+1] = $en['description'];
  //   }//End foreach
  //   $mt = json_encode($mt);
  //   $tAc = implode(',',$tAc);
  //   $tDr = implode(',',$tDr);
  //   $tCr = implode(',',$tCr);

  //   $dt = array('gj_log_id' => $v['id']);
  //   $dt['newEntry'] = array(
  //     'gj_log_ref_id' => $v['id'],
  //     'tr_code' => $v['gj_ref_no'],
  //     'gj_date' => date('d-m-Y', strtotime($v['gj_date'])),
  //     'company_ref_id' => $v['company_ref_id'],
  //     'branch_ref_id' => $v['branch_ref_id'],
  //     'is_default_company' => $v['is_default_company'],
  //     'entry_name' => $v['entry_name'],
  //     'multi_gj_row_json' => $mt,
  //     'multi_account_title' => $tAc,
  //     'multi_debit' => $tDr,
  //     'multi_credit' => $tCr,
  //     'inserted_date' => $v['inserted_date'],
  //     'inserted_time' => $v['inserted_time'],
  //     'inserted_by' => $v['inserted_by'],
  //     'updated_date' => $v['updated_date'],
  //     'updated_time' => $v['updated_time'],
  //     'updated_by' => $v['updated_by']
  //   );
  //   // $gjData[] = $v;
  //   $gjData[] = $dt;
  // }}//End function
  // print_rp($gjData);
  // file_put_contents('../apis/test/get/new.json', json_encode($gjData));


    
// $data = file_get_contents('../apis/test/get/new.json'); //data read from json file
// $data = json_decode($data,true);
// // print_rp($data);

// foreach ($data as $k => $v) {
//   $col = array();
//   $val = array();
//   foreach ($v['newEntry'] as $key => $e) {
//     $col[] = $key;
//     $val[] = "'".$e."'";
//   }//End foreach
// echo sizeof($col).' - '.sizeof($val);
//   /* $res = dbQuery("INSERT INTO $gj_table (".implode(',',$col).") VALUES (".implode(',',$val).")");*/
//   $gj_ref_id = $res['id'];
//   print_rp($res);
//   /*$res = dbQuery("UPDATE $gj_log_table SET gj_ref_id = '$gj_ref_id' WHERE id = '".$v['gj_log_id']."'");*/
//   print_rp($res);
//   echo '<hr/>';
// }//End foreach


//@Updating all godown_ref_id in On Account Table
  // $order = array('por_ref_id','sor_ref_id');
  // $table = array($por_table,$sor_table);

  // foreach ($table as $ky => $tb) {

  //   $entries = dbQuery("SELECT id,$order[$ky] FROM $po_so_on_account_table WHERE (COALESCE(godown_ref_id,'') = '' AND COALESCE($order[$ky],'') != '')")['data'];
  //   //print_rp($entries);
  //   foreach ($entries as $key => $value) {
  //     $dt = dbQuery("SELECT godown_ref_id FROM $tb WHERE id = '".$value[$order[$ky]]."'")['data'][0];
  //     $k = dbQuery("UPDATE $po_so_on_account_table SET godown_ref_id = '".$dt['godown_ref_id']."' WHERE id = '".$value['id']."'");
  //     print_rp($k);
  //   }//End foreach
    
  // }//End foreach



  // print_rp($entries);
  // print_rp(getCompanyListWithBranches(true));



  // $data = dbQuery("SELECT * FROM `bi_po_so_amount` WHERE re_ref_id != '' AND COALESCE(so_ref_id, '') = ''");
  // print_rp($data);
  // -- agar re_ref_id hay or so_ref_id ni hay
  // -- to re kay table may so ke id check karay gay agar hoge to 'bi_po_so_amount' update karay gay
  // -- warna chor dagay



// File path to be updated
$filePath = './test/random_content.txt';

// Generate random content
$randomContent = "Random Content: " . bin2hex(random_bytes(16)) . " - " . date('Y-m-d H:i:s') . PHP_EOL;

// Update the file with the random content
file_put_contents($filePath, $randomContent, FILE_APPEND);

echo "File updated successfully.";





?>