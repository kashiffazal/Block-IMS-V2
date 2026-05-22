<?php

  //@ Create a temp function to run update status query
  function runQueryUpdateStatus(){
    global $so_table,$newStatus;
    $post = array('id' => $_GET['id'], 'status' => $newStatus, 'oldStatus' => $_GET['status']);
    return dbQuery('post', $post, $so_table);
  }//End function

  //@ If Current status is deleted then set oldStatus as newStatus
  if($_GET['status'] == 'deleted'){
    $newStatus = $_GET['oldStatus'];
  }else{
    $newStatus = $_GET['newStatus'];
  }//End if condition
  
  //@ If newStatus is delivered means it's closing SO then check if any brokery is remaining or not
  if($_GET['newStatus'] === 'delivered'){
    // echo $_GET['oldStatus'];
    $res = makeRemainingBrokeryEntry($_GET['id'],'so');
    // print_rp($res);die();
    if($res['status']){
      $res = runQueryUpdateStatus();
    }else{
      $res['errorTitle']  = 'Remaining Brokery Entry';
      echo json_encode($res);die();
    }//End if condition
  }else{
   $res = runQueryUpdateStatus();
  }//End if condition
  // die();
  //$newStatus = 'deleted';
  $res['successNotify'] = true;
  $res['successNotifyType'] = 'notify';
  $res['successMsg'] = 'SO has been '.$newStatus;
  $res['status'] = $newStatus;
  $res['oldStatus'] = $_GET['status'];
  // $res['gjRes'] = @$gjRes;
  echo json_encode($res);