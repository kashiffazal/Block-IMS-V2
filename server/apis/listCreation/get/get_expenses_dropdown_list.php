<?php

   $res = array('status' => true);
   // $res['data'] = getDropdownByListName('exp_cat_list');
   $res['data'] = dbQuery("SELECT id,name FROM $ex_cat_table ORDER BY id DESC")['data'];
   // print_rp($p);   
   // $res['data'] = @$res['data']['exp_cat_list'] ? array_reverse($res['data']['exp_cat_list']) : array();
   // foreach($res['data'] as $k => $v){
   //    $res['data'][$k]['id'] = $v['value'];
   //    $res['data'][$k]['name'] = $v['label'];
   //    unset($res['data'][$k]['value']);
   //    unset($res['data'][$k]['label']);
   //    unset($res['data'][$k]['list_name']);
   // }//End foreach
   echo json_encode($res);

?>