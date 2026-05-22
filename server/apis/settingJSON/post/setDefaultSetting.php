<?php
if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
$dt = $_POST;
// print_r($dt);
// die();
$data = $_SESSION['dst'];
if (isset($dt['defaultCurrentStep']) and $dt['defaultCurrentStep'] == '0') {
    $data['general']['floatDigit']['floatDecimalPoint'] = $dt['floatDecimalPoint'];
    $data['general']['floatDigit']['floatDecimalFixed'] = (bool) $dt['floatDecimalFixed'];

    //@ Backup Settings
    $data['general']['backup']['scheduleBackup'] = (bool) $dt['scheduleBackup'];
    $data['general']['backup']['backupFor'] = @$dt['backupFor'];
    $data['general']['backup']['backupTime'] = @$dt['backupTime'] ? date('h:i A',strtotime($dt['backupTime'])) : '';
    $data['general']['backup']['firstBackupTime'] = @$dt['firstBackupTime'] ? date('h:i A',strtotime($dt['firstBackupTime'])) : '';
    $data['general']['backup']['secondBackupTime'] = @$dt['secondBackupTime'] ? date('h:i A',strtotime($dt['secondBackupTime'])) : '';
    $data['general']['backup']['weekDay'] = @$dt['weekDay'];
    $data['general']['backup']['weekDayTime'] = @$dt['weekDayTime'] ? date('h:i A',strtotime($dt['weekDayTime'])) : '';
    $data['general']['backup']['firstBackupDay'] = @$dt['firstBackupDay'];
    $data['general']['backup']['secondBackupDay'] = @$dt['secondBackupDay'];
    $data['general']['backup']['backupDay'] = @$dt['backupDay'];
    
    $data['general']['branchPrefixInTrCodeIM'] = (bool) $dt['branchPrefixInTrCodeIM'];
    $data['general']['branchPrefixInTrCodePO'] = (bool) $dt['branchPrefixInTrCodePO'];
    $data['general']['branchPrefixInTrCodeSO'] = (bool) $dt['branchPrefixInTrCodeSO'];
    $data['general']['branchPrefixInTrCodeGJ'] = (bool) $dt['branchPrefixInTrCodeGJ'];
    $data['general']['branchPrefixInTrCodePY'] = (bool) $dt['branchPrefixInTrCodePY'];
    $data['general']['branchPrefixInTrCodeRE'] = (bool) $dt['branchPrefixInTrCodeRE'];
    $data['general']['branchPrefixInTrCodeEX'] = (bool) $dt['branchPrefixInTrCodeEX'];
    $data['general']['branchPrefixInTrCodeCH'] = (bool) $dt['branchPrefixInTrCodeCH'];
} //End if condition
if ($dt['defaultCurrentStep'] == '1') {
    $data['coa']['showDefaultAc'] = (bool) $dt['showDefaultAc'];
    $data['coa']['showSubGroupFieldInListCreation'] = (bool) $dt['showSubGroupFieldInListCreation'];
} //End if condition
if ($dt['defaultCurrentStep'] == '2') {
    
    $data['form']['po']['allowPartialBrokery'] = (bool) $dt['allowPartialBrokeryPO'];
    $data['form']['po']['allowSukri'] = (bool) $dt['allowSukriPO'];
    $data['form']['po']['sukriType'] = @$dt['sukriTypePO'] ? $dt['sukriTypePO'] : '1';
    $data['form']['po']['sukriPercentage'] = @$dt['sukriPercentagePO'] ? $dt['sukriPercentagePO'] : '0';
    $data['form']['po']['sukriFixed'] = @$dt['sukriFixedPO'] ? $dt['sukriFixedPO'] : '0';

    $data['form']['so']['allowPartialBrokery'] = (bool) $dt['allowPartialBrokerySO'];
    $data['form']['so']['allowSukri'] = (bool) $dt['allowSukriSO'];
    $data['form']['so']['sukriType'] = @$dt['sukriTypeSO'] ? $dt['sukriTypeSO'] : '1';
    $data['form']['so']['sukriPercentage'] = @$dt['sukriPercentageSO'] ? $dt['sukriPercentageSO'] : '0';
    $data['form']['so']['sukriFixed'] = @$dt['sukriFixedSO'] ? $dt['sukriFixedSO'] : '0';
    
    $data['form']['py']['singleRemarksRequired'] = (bool) $dt['singleRemarksRequiredPY'];
    $data['form']['py']['allowPaymentByRef'] = (bool) $dt['allowPaymentByRef'];
    if($dt['allowPaymentByRef']) {$data['form']['py']['allowPaymentByRefOnTerm'] = (bool) $dt['allowPaymentByRefOnTerm'];}
    $data['form']['py']['allowPOAmount'] = (bool) $dt['allowPOAmount'];
    if($dt['allowPOAmount']) {$data['form']['py']['allowPOAmountOnReceivingOrSoda'] = $dt['allowPOAmountOnReceivingOrSoda'];}
    
    $data['form']['re']['allowReceiptByRef'] = (bool) $dt['allowReceiptByRef'];
    if($dt['allowReceiptByRef']){$data['form']['re']['allowReceiptByRefOnTerm'] = (bool) $dt['allowReceiptByRefOnTerm'];}
    $data['form']['re']['allowSOAmount'] = (bool) $dt['allowSOAmount'];
    if($dt['allowSOAmount']){$data['form']['re']['allowSOAmountOnDeliveryOrSoda'] = $dt['allowSOAmountOnDeliveryOrSoda'];}
    
    $data['form']['ex']['allowMultiRemarksWithExpSelect'] = (bool) $dt['allowMultiRemarksWithExpSelect'];
    $data['form']['ex']['singleRemarksRequired'] = (bool) $dt['singleRemarksRequiredEX'];
    $data['form']['ex']['allowExpenseByPOIMLOTRef'] = (bool) $dt['allowExpenseByPOIMLOTRef'];
    $data['form']['ex']['formTransactionType'] = @$dt['formTransactionType'] ? $dt['formTransactionType'] : 'single';

    $data['form']['ch']['allowCheckNumber'] = (bool) $dt['allowCheckNumber'];
    $data['form']['ch']['allowCheckBank'] = (bool) $dt['allowCheckBank'];
    $data['form']['ch']['allowMultiChequeOnSO'] = (bool) $dt['allowMultiChequeOnSO'];
} //End if condition
if ($dt['defaultCurrentStep'] == '4') {
    $data['reporting']['debitCreditOrInOut'] = $dt['debitCreditOrInOut'];
    //@How to show Negative value?
    $tb = array('negativeWithMinus','negativeToBracket','negativeToPositive');
    foreach($tb as $vl){$data['reporting']['negativeValues'][$vl] = false;}//End foreach
    $data['reporting']['negativeValues'][$dt['negativeValues']] = true;
    //@Trailer Balance
    $data['reporting']['trailBalance']['showAccountType'] = $dt['showAccountType'];
    $data['reporting']['trailBalance']['showDebitCreditLabelCol'] = $dt['showDebitCreditLabelCol'];
    //@TB Cols
    $ac = array('debitCreditCol','debitCreditAndBalanceCol','balanceCol');
    foreach($ac as $vl){$data['reporting']['trailBalance']['amountCol'][$vl] = false;}//End foreach
    $data['reporting']['trailBalance']['amountCol'][$dt['amountCol']] = true;
    //@Company Logo
    $data['reporting']['companyLogoWidth']['forInvoice'] = $dt['forInvoice'];
    $data['reporting']['companyLogoWidth']['forReports'] = $dt['forReports'];
} //End if condition
// print_r($data);

//@ If Backup Schedule is ON then set it via cPanel API before update data in DB
include './settingJSON/includes/setBackupSchedule.php';
$_SESSION['dst'] = $data;
setSessionForSettings($_SESSION['dst']);

$res = dbQuery("UPDATE $setting_table SET default_json_data = '".json_encode($data)."', updated_date = '$server_date', updated_time = '$server_time' WHERE COALESCE(user_ref_id, '') = ''");

$res['successNotify'] = true;
$res['successNotifyType'] = 'notify';
$res['successMsg'] = 'Default settings has been updated successfully';
$res['data'] = $data;
// print_r($res);
echo json_encode($res);
