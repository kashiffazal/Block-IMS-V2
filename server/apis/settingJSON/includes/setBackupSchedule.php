<?php

include './mutual/cronjob_api_functions.php';

$bkd = $data['general']['backup'];//Backup Data
$jobIds = $_SESSION['dst']['general']['backup']['cronJobId'] ? json_decode($_SESSION['dst']['general']['backup']['cronJobId'],true) : [];
if($data['general']['backup']['scheduleBackup']){

  $url = $domainPath.'/apis/index.php/dataBackup/post/export/se/ig/dap/y/server/true';
  
  if($bkd['backupFor'] === 'oncePerDay'){
    $time1 = array('time' => $bkd['backupTime']);
  }//End if condition

  if($bkd['backupFor'] === 'twicePerDay'){
    $time1 = array('time' => $bkd['firstBackupTime']);
    $time2 = array('time' => $bkd['secondBackupTime']);
  }//End if condition

  if($bkd['backupFor'] === 'oncePerWeek'){
    $time1 = array('wdays' => [($bkd['weekDay'] +1 )],'time' => $bkd['weekDayTime']);
  }//End if condition

  if($bkd['backupFor'] === 'twicePerWeek'){
    $time1 = array('time' => $bkd['firstBackupTime'], 'wdays' => [($bkd['firstBackupDay'] +1 )]);
    $time2 = array('time' => $bkd['secondBackupTime'], 'wdays' => [($bkd['secondBackupDay'] +1 )]);
  }//End if condition

  if($bkd['backupFor'] === 'oncePerMonth'){
    $time1 = array('time' => $bkd['backupTime'], 'mdays' => [($bkd['backupDay'] +1)]);
  }//End if condition

  $cronJob = createCronJob($url, $time1, $title = 'Schedule Backup',@$jobIds[0]);
  if($cronJob['status']){
    // print_rp($cronJob);
    $jobId = [$cronJob['data']['jobId']]; 
    //@ If first job is saved then go on second job
    if(@$time2){
      $cronJob = createCronJob($url, $time2, $title = 'Schedule Backup',@$jobIds[1]);
      //@ If second job is saved then update second job id
      //@ otherwise delete first job and send error to user
      if($cronJob['status']){
        $jobId[] = $cronJob['data']['jobId']; 
      }else{
        deleteCronJob($jobId[0]);//? Delete the first job
        echo json_encode(array('status' => false, 'errorMsg' => 'Second Schedule - '.$cronJob['errorMsg']));
        die();
      }//End if condition
    }//End if condition
  
  }else{
    echo json_encode(array('status' => false, 'errorMsg' => 'First Schedule - '.$cronJob['errorMsg'])); 
    die();
  }//End if condition
  
  $data['general']['backup']['cronJobId'] = @$jobId ? json_encode($jobId) : '';

  
  
  // print_rp($cronJob);
  // print_rp($data['general']['backup']['backupDay']);
  // die();
  // if($cronJob['status']){$data['general']['backup']['backupDay'] = $cronJob['data']['jobId']; }//End if condition

}else{

  //@ If there is schedule backup is off and there ids then delete them
  if(@$jobIds[0]){deleteCronJob($jobIds[0]);}
  if(@$jobIds[1]){deleteCronJob($jobIds[1]);}
  $data['general']['backup']['cronJobId'] = null;

}//End if condition

?>