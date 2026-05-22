<?php
    $trData = array_merge($data,$supVar);
    $nrData = $_SESSION['dst']['form']['ex']['gjNarration'];
    //echo $gj_log_id;
    //print_r($trData);
    //print_r($nrData);die();

    #GET item name by ref_number for Narration
    if($refNumber){
        if($data['ref_number_po']){$table = $po_table;$whereId = 'id';$valId = $data['ref_number_po'];}
        if($data['ref_number_im']){$table = $im_table;$whereId = 'id';$valId = $data['ref_number_im'];}
        if($data['ref_number_lot']){$table = $lot_quantity_table;$whereId = 'lot_ref_id';$valId = $data['ref_number_lot'];}
        $itemName = dbQuery("
            SELECT 
            m_table.item_ref_id, it_table.item_name  
            FROM $table as m_table
            INNER JOIN $list_item_table AS it_table ON m_table.item_ref_id = it_table.id
            WHERE m_table.$whereId = '$valId'
        ")['data'][0]['item_name'];
        $trData['item'] = $itemName;
        // print_rp($itemName);die();
    }//End if condition


    #Get category id to make relevant narration
    $catId = getCatIdByAccountId($data['paid_from_ref_id']);
    if(!$catId){//Cash has no category
        $debitNR = $nrData['debit_cash'];
        $creditNR = $nrData['credit_cash'];
    }//End if condition
    if($catId){
        $debitNR = $nrData['debit_bank'];
        $creditNR = $nrData['credit_bank'];
    }//End if condition
    // if(!@$trData['ref_number']){
    //     @$trData['ref_number'] = '';
    //     @$trData['item'] = '';
    // }//End if condition

    $gjArr = array(
        'id' => $gj_log_id,
        'gj_date' => date('Y-m-d', strtotime($data['ex_date'])),
        'gj_ref_no' => $data['tr_code'],
        // 'ex_ref_id' => @$exid,
        'company_ref_id' => $data['company_ref_id'],
        'branch_ref_id' => $data['branch_ref_id'],
        'is_default_company' => $data['is_default_company'],
        'debit' => array(array(@$data['paid_to_ref_id'],$data['amount'],makeGJNarration($trData,$debitNR))),
        'credit' => array(array($data['paid_from_ref_id'],$data['amount'],makeGJNarration($trData,$creditNR))),
        'type' => 'EX'
    );//End array

    #If multiple Paid To is available
    if(@$paidToMultiRefId){
        #Set multiple paid to name in narration
        $paidToMultiName = getCOANameByIds($data['paid_to_multi_ref_id']);
        #Set Debit as paid to
        $gjArr['debit'] = array();
        foreach($paidToMultiRefId as $k => $debit){
            $trData['paid_to'] = $paidToMultiName[$k];//Change paid to value in every loop
            $gjArr['debit'][] = array($debit,$paidToMultiAmount[$k],makeGJNarration($trData,$debitNR));
        }//End foreach
        $trData['paid_to'] = implode(', ',$paidToMultiName);//Set paid to value as combined in credit narration
        $gjArr['credit'][0][2] = makeGJNarration($trData,$creditNR);
    }//End if condition

    /*
    Debit Credit Format : array(account title,amount,desc)
    array(
        'id' => 
        'po_ref_id' => 8
        'por_ref_id' => 
        'debit' => array(array(3,284650,'This is demo desc debit'))
        'credit' => array(
                array(10,500,'This is sukri desc'),
                array(11,900,'This is brokery desc'),
                array(10,500,'This is brokery desc'),
                array(11,750,'This is brokery desc'),
                array(10,2000,'This is brokery desc'),
                array(7,280000,'This is demo desc credit')
            )
    );
    */
    // print_rp($data);
    // print_r($gjArr);die();
    $res = makeGJEntries($gjArr);
    $gjId = $res['id'];
    $gjDescId = $res['ids']['debit_ids'][0];
    $gjAllDebit = implode(',',$res['ids']['debit_ids']);
    $gjAllCredit = implode(',',$res['ids']['credit_ids']);

?>