<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
$data = json_decode($_POST['data'],true);
unset($_POST['data']);
// print_r($_POST);
// print_r($data);
// die();
$_POST['gj_ref_no'] = checkFormRefNumberChange($data['gj_ref_no'], $data['gj_ref_no_prifix'],@$data['user_br_ref_id'], @$data['gj_ref_no_edit_year']);
#Checking duplicate data in DB
checkExistsDataInDB($gj_log_table, array(array('gj_ref_no', trim($data['gj_ref_no']))), $data['gj_ref_no'] . ' already exists.','Info',@$_POST['id']);

#Set Company and Branch
if(@$_POST['company_ref_id']){
    $c = explode('=>',$_POST['company_ref_id']);
    $_POST['company_ref_id'] = $c[0];
    $_POST['branch_ref_id'] = @$c[1];
    $_POST['is_default_company'] = '';
}else{
    $_POST['company_ref_id'] = $_SESSION['defaultCompany']['id'];
    $_POST['branch_ref_id'] = @$_SESSION['defaultCompany']['default_branch_ref_id'];
    $_POST['is_default_company'] = 'true';
}//End if condition

// die();
$postArr = array(
    'voucher_no' => $_POST['id'] ? $_POST['voucher_no'] : getNewVoucherNumber(),
    'gj_ref_no' => $_POST['gj_ref_no'],
    'gj_date' => date('Y-m-d', strtotime($_POST['gj_date'])),
    'amount' => str_replace(",", "", $_POST['amount']),
    'company_ref_id' => $_POST['company_ref_id'],
    'branch_ref_id' => $_POST['branch_ref_id'],
    'is_default_company' => $_POST['is_default_company'],
    'entry_name' => $_POST['entry_name'],
    'type' => 'GJ',
    'id' => $_POST['id'],
);
#Set essential variables
$id = $_POST['id'];
$rowNames = explode(",", $_POST['rowNames']);
$deletedRowIds = explode(",", $_POST['deletedRowIds']);

// if (@$_POST['gj_ref_no_edit']) {
//     $postArr['gj_ref_no'] = 'GJ-' . str_pad($_POST['gj_ref_no_edit'], 4, 0, STR_PAD_LEFT) . '-' . $_POST['gj_ref_no_edit_year'];
// } else {
//     $postArr['gj_ref_no'] = $_POST['id'] ? $_POST['gj_ref_no'] : getNewGJNumber();
// } //End if condition

unset($_POST['id']);
unset($_POST['voucher_no']);
unset($_POST['gj_ref_no']);
unset($_POST['gj_date']);
unset($_POST['amount']);
unset($_POST['entry_name']);
unset($_POST['gj_ref_no_edit']);
unset($_POST['gj_ref_no_edit_year']);
unset($_POST['rowNames']);
unset($_POST['deletedRowIds']);
// print_r($postArr);die();
// print_r($_POST);die();

//Insert main entry ref data
$res = dbQuery('post', $postArr, $gj_log_table);

#Temp Narration Function
function makeNarrationGJ($post, $key)
{
    #Set Narration
    $nrData = $_SESSION['dst']['form']['gj']['gjNarration'];
    $trData = array('debit' => $post['debit_name'], 'credit' => $post['credit_name'], 'description' => $post['description' . $key]);
    if ($post['debit' . $key]) {
        $narration = makeGJNarration($trData, $nrData['debit']);
    } //End if condition
    if ($post['credit' . $key]) {
        $narration = makeGJNarration($trData, $nrData['credit']);
    } //End if condition
    return $narration;
} //End function

if ($res['status']) {
    $totalRow = array_chunk($_POST, 5); //All rows has 5 fields
    if ($id) {

        #Update Data
        foreach ($totalRow as $key => $value) {
            $key = @$rowNames[$key];
            if (@$_POST['account_title' . $key]) {
                $rowUpdateId = $_POST['id' . $key];
                $narration = makeNarrationGJ($_POST, $key);
                if ($rowUpdateId) {
                    $query = "UPDATE $gj_entries_table SET gj_date = '".$postArr['gj_date']."', gj_ref_no = '".$postArr['gj_ref_no']."', account_ref_id = '" . $_POST['account_title' . $key] . "', company_ref_id = '".$postArr['company_ref_id']."', branch_ref_id = '".$postArr['branch_ref_id']."', is_default_company = '".$postArr['is_default_company']."', debit = '" . $_POST['debit' . $key] . "', credit = '" . $_POST['credit' . $key] . "', description = '" . $narration . "', remarks = '" . $_POST['description' . $key] . "' WHERE id = '" . $rowUpdateId . "'";
                } else {
                    $query = "INSERT INTO $gj_entries_table(gj_log_ref_id,gj_date,gj_ref_no,account_ref_id,company_ref_id,branch_ref_id,is_default_company,debit,credit,description)VALUES('" . $id . "','".$postArr['gj_date']."','".$postArr['gj_ref_no']."','" . $_POST['account_title' . $key] . "','".$postArr['company_ref_id']."','".$postArr['branch_ref_id']."','" . $_POST['debit' . $key] . "','" . $_POST['credit' . $key] . "','" . $narration . "')";
                } //End if condition
                $res = dbQuery($query);
            } //End if condition
        } //End foreach

        #Delete entry(s) from db if id(s) is available
        if (sizeof($deletedRowIds) > 0) {
            $where = array();
            foreach ($deletedRowIds as $value) {$where[] = "id = '$value'";} //End foreach
            $res = dbQuery("DELETE FROM $gj_entries_table WHERE " . implode(' OR ', $where));
        } //End if condition

    } else {
        #Insert Data
        $queryValues = array();
        foreach ($totalRow as $key => $value) {
            $key = $rowNames[$key];
            if (@$_POST['account_title' . $key]) {
                $narration = makeNarrationGJ($_POST, $key);
                $queryValues[] = "('" . $res['id'] . "','".$postArr['gj_date']."','".$postArr['gj_ref_no']."','" . $_POST['account_title' . $key] . "','".$postArr['company_ref_id']."','".$postArr['branch_ref_id']."','".$postArr['is_default_company']."','" . $_POST['debit' . $key] . "','" . $_POST['credit' . $key] . "','" . $narration . "','" . $_POST['description' . $key] . "')";
            } //End if condition
        } //End foreach
        //Insert debit(s) and credit(s)
        $res = dbQuery("INSERT INTO $gj_entries_table(gj_log_ref_id,gj_date,gj_ref_no,account_ref_id,company_ref_id,branch_ref_id,is_default_company,debit,credit,description,remarks)VALUES" . implode(",", $queryValues) . "");
    } //End if condition
} //End if condition

$res['data'] = array('voucher_no' => getNewVoucherNumber(), 'gj_ref_no' => getNewGJNumber(@$data['user_br_ref_id']));
$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
if (@$id) {
    $res['update'] = true;
    $res['successMsg'] = "Entry has been updated successfully";
} else {
    $res['update'] = false;
    $res['successMsg'] = "Entry has been added successfully";
} //End if condition

echo json_encode($res);
