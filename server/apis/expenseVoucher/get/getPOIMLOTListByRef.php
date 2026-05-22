<?php
  $refType = $_GET['refType'];
  $res = array('status' => true);
  if($refType === '41'){//PO List
    $res['data']['po_number_list'] = getAllPOIMList('po')['data'];
  }//End if condition
  if($refType === '42'){//IM List
    $res['data']['im_number_list'] = getAllPOIMList('im')['data'];
  }//End if condition
  if($refType === '43'){//IM List
    $res['data']['lot_number_list'] = getAllLOTList()['data'];
  }//End if condition
  // print_rp($res);
  echo json_encode($res);
?>