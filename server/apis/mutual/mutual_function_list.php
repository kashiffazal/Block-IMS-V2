<?php
  function amountInWords(float $amount){
    $amount_after_decimal = round($amount - ($num = floor($amount)), 2) * 100;
    // Check if there is any number after decimal
    $amt_hundred = null;
    $count_length = strlen($num);
    $x = 0;
    $string = array();
    $change_words = array(0 => '', 1 => 'One', 2 => 'Two',
      3 => 'Three', 4 => 'Four', 5 => 'Five', 6 => 'Six',
      7 => 'Seven', 8 => 'Eight', 9 => 'Nine',
      10 => 'Ten', 11 => 'Eleven', 12 => 'Twelve',
      13 => 'Thirteen', 14 => 'Fourteen', 15 => 'Fifteen',
      16 => 'Sixteen', 17 => 'Seventeen', 18 => 'Eighteen',
      19 => 'Nineteen', 20 => 'Twenty', 30 => 'Thirty',
      40 => 'Forty', 50 => 'Fifty', 60 => 'Sixty',
      70 => 'Seventy', 80 => 'Eighty', 90 => 'Ninety');
    $here_digits = array('', 'Hundred','Thousand','Lakh', 'Crore');
    while( $x < $count_length ) {
      $get_divider = ($x == 2) ? 10 : 100;
      $amount = floor($num % $get_divider);
      $num = floor($num / $get_divider);
      $x += $get_divider == 10 ? 1 : 2;
      if ($amount) {
        $add_plural = (($counter = count($string)) && $amount > 9) ? 's' : null;
        $amt_hundred = ($counter == 1 && $string[0]) ? ' and ' : null;
        $string [] = ($amount < 21) ? $change_words[$amount].' '. $here_digits[$counter]. $add_plural.' 
        '.$amt_hundred:$change_words[floor($amount / 10) * 10].' '.$change_words[$amount % 10]. ' 
        '.$here_digits[$counter].$add_plural.' '.$amt_hundred;
        }else{ $string[] = null;}
    }//End while

    //@ Local Currency
    // $rupeesLabel = 'Rupees ';
    // $paisaLabel = ' Paisa';
    // $pointLabel = 'And ';
    //@ General Currency
    $rupeesLabel = '';
    $paisaLabel = '';
    $pointLabel = 'Point ';

    $implode_to_Rupees = implode('', array_reverse($string));
    $get_paise = ($amount_after_decimal > 0) ? $pointLabel . ($change_words[$amount_after_decimal / 10] . " 
    " . $change_words[$amount_after_decimal % 10]) . $paisaLabel : '';
    return ($implode_to_Rupees ? $implode_to_Rupees . $rupeesLabel : '') . $get_paise." Only.";
  }//End function

  function createOrUpdateInvoicePO($poRefId, $provisionalInvoice = false){
    global $po_so_amount_table,$server_date,$server_time,$productLink,$productName,$companyWebSiteName,$companyWebSiteLink,$companyName,$domainPath,$publicFolderPath;
    
    $poData = getPODetails($poRefId)['data'];
    //@ If it's not provisional then get SOR data from db otherwise set SOR data from SO  
    if(!$provisionalInvoice){
      $porData = getPORDetails(false,$poRefId)['data'];//@ Actual data for invoice
    }else{
      $porData = [[
        'cross_sor_quantity' => $poData['quantity'],
        'por_date' => $poData['po_date'],
        'truck_number' => '-',
        'godown_name' => '-',
        'no_of_bags' => '-',
        'amount_simple' => ($poData['rate'] * $poData['quantity']),
        'amount' => addDefaultDecimal($poData['rate'] * $poData['quantity'],true),
      ]];
    }//End if condition
    
    //@ Getting Payment
    $payment = dbQuery("SELECT amount_out FROM $po_so_amount_table WHERE po_ref_id = '$poRefId'")['data'];
    if(sizeof($payment) > 0){
      $payment = multidimensional_array_sum_by_key($payment,'amount_out');//Payment
    }else{$payment = 0;}//End foreach
    // print_rp($payment);die();

    //# Set Some variable for short
    $poData['broker_name'] = array();
    if($poData['brokery_details_json']){foreach ($poData['brokery_details_json']['broker_name'] as $v){$poData['broker_name'][] = $v;}}//End if condition
    $poData['broker_name'] = implode(' , ',$poData['broker_name']);
    foreach ($porData as $k => $v) {
      $porData[$k]['quantity'] = $v['cross_sor_quantity'] ? $v['cross_sor_quantity'] : array_sum(explode(',',$v['lot_quantity']));  
    }//End foreach

    // <span style="font-size:14px">(Original)</span>
    // $avoidHeaderHr = true;
    $avoidFooterHr = true;
    $pdfHeaderLeft = '<img src="../files/uploads/companies_logo/'.$poData['company_logo'].'" width="'.$_SESSION['dst']['reporting']['companyLogoWidth']['forInvoice'].'px">';
    $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">Purchase Invoice</h3><strong>Invoice # </strong>'.$poData['po_number'];
    $label = $provisionalInvoice ? 'PROVISIONAL' : '';
    include './mutual/includes/pdf_header_inv.php';//$pdfHeader;
    include './mutual/includes/pdf_footer_inv.php';//$pdfFooter;
    $tableBorderColor = '#999';
    $tableMarginGap = '12px';
    // <style>'.$publicFolderPath.'/lib/line-awesome-1.3.0/css/line-awesome.min.css</style>
    $html = '<html>
      <head>
        <title>Purchase Invoice # '.$poData['po_number'].'</title>
        <style>
          .list_table{
            width:100%;
            border-left:1px solid '.$tableBorderColor.';
            margin-bottom:'.$tableMarginGap.';
          }
          .list_table th{
            padding:6px 6px;
            border-top:1px solid '.$tableBorderColor.';
            text-align:left;
            border-bottom: 1px solid '.$tableBorderColor.';
            border-right:1px solid '.$tableBorderColor.';
          }
          .list_table td{
            padding:5px 6px;
            border-bottom: 1px solid '.$tableBorderColor.';
            border-right:1px solid '.$tableBorderColor.';
          }
          .list_table .total-border{
            border-collapse: collapse;
            border-bottom:3px double '.$tableBorderColor.';
            border-left:unset;
          }
        </style>
      </head>
      <body style="font-family: \'Roboto\', sans-serif;font-size:12px">
      '.$pdfHeader.'
        <div class="main-content">
          <table width="100%" cellspacing="0" style="margin-top:'.$tableMarginGap.';margin-bottom:'.$tableMarginGap.'">
            <tr>
              <th width="12%" align="left">Seller:</th><td width="32%">'.$poData['seller'].'</td>
              <th width="12%" align="left">PO Number:</th><td width="32%">'.$poData['po_number'].'</td>
            </tr>
            <tr>
              <th align="left">Broker:</th><td>'.($poData['broker_name'] ? $poData['broker_name'] : '-').'</td>
              <th align="left">PO Date:</th><td>'.$poData['po_date'].'</td>
            </tr>
            <tr>
              <th align="left">Term:</th>
              <td>'.$poData['term_type'];
                if($poData['term_type'] === 'Advance'){ $html .= ' | '.$poData['term_date'];}
                if($poData['term_type'] === 'Soda'){ $html .= ' | '.$poData['term_days'].' Days';}
                if($poData['term_type'] === 'Delivery'){ $html .= ' | '.$poData['term_days'].' Days';}
                if($poData['term_type'] === 'Date'){ $html .= ' | '.$poData['term_date'];}
                $html .='
              </td>
              <th align="left">PO Quantity:</th><td>'.$poData['quantity'].'</td>  
            </tr>
            <tr>
              <th align="left">Due Date:</th><td>'.$poData['term_date'].'</td>  
              <th align="left">Item:</th><td><strong>'.$poData['item'].' | '.$poData['variety'].' | '.$poData['origin'].'</strong></td>
            </tr>
            <tr>
              <th align="left">Remarks:</th>
              <td colspan="3">'.($poData['remarks'] ? $poData['remarks'] : '-').'</td>
            </tr>
          </table>

          <table class="list_table" cellspacing="0">
            <tr>
              <th width="12%" align="left">'.($provisionalInvoice ? 'Date' : 'Rec Date').'</th>
              <th width="12%" align="center">Truck No</th>
              <th width="34%" align="left">Godown</th>
              <th width="8%" align="center">Bag</th>
              <th width="12%" align="center">Quantity</th>
              <th width="8%" align="center">Rate</th>
              <th width="14%" align="right">Amount</th>
            </tr>';
            $totalAmount = array();
            $totalQuantity = array();
            $totalBags = array();
            $dataLength = sizeof($porData);
            foreach ($porData as $k => $v) {
              $html .= '
              <tr>
                <td align="left">'.$v['por_date'].'</td>
                <td align="center">'.$v['truck_number'].'</td>
                <td align="left">'.$v['godown_name'].'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.($v['no_of_bags'] ? $v['no_of_bags'] : '-').'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$v['quantity'].'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$poData['rate'].'</td>
                <td align="right" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$v['amount'].'</td>
              </tr>';
              $totalAmount[] = $v['amount_simple'];
              $totalQuantity[] = $v['quantity'];
              $totalBags[] = $v['no_of_bags'];
            }//End foreach
            $totalAmount = array_sum($totalAmount);
            $totalNet = ($totalAmount - $payment);
            $totalQuantity = array_sum($totalQuantity);
            $totalBags = array_sum($totalBags);
          $html .= '
            <tr>
              <th align="left" colspan="3" style="border-top:unset">Total</th>
              <td align="center" class="total-border"><strong>'.$totalBags.'</strong></td>
              <td align="center" class="total-border"><strong>'.$totalQuantity.'</strong></td>
              <td align="center" class="total-border"></td>
              <td align="right" class="total-border"><strong>'.addDefaultDecimal($totalAmount,true).'</strong></td>
            </tr>
            <tr>
              <td colspan="5" style="border-right:unset"><br/></td>
              <td style="border-right:unset"></td>
              <td style="border-right:1px solid '.$tableBorderColor.'"></td>
            </tr>
            <tr>
              <td align="left" colspan="4" rowspan="3">
              '.($totalNet > 0 ? '
                <strong>Amount In Word:</strong><br/>'.amountInWords($totalNet)
                : 
                '<strong>Note:</strong><br/>
                Paid more than due amount'
              ).'
              </td>
              <td align="left" colspan="2"><strong>Grand Total</strong></td>
              <td align="right">'.addDefaultDecimal($totalAmount,true).'</td>
            </tr>
            <tr>
              <td align="left" colspan="2" class="total-border"><i class="fa fa-heart"></i> <strong>Advance</strong></td>
              <td align="right" class="total-border">'.addDefaultDecimal($payment,true).'</td>
            </tr>
            <tr>
              <td align="left" colspan="2" class="total-border"><strong>Bal. Amount</strong></td>
              <td align="right" class="total-border"><strong>'.addDefaultDecimal($totalNet,true).'</strong></td>
            </tr>
        </table>     
        </div>
      '.$pdfFooter.'
      </body>
    </html>';
    // echo $html;die();
    ini_set("pcre.backtrack_limit", "50000000");
    require_once '../plugins/mpdf-8.0.5.0/vendor/autoload.php';
    $res = createPDF(
      '../files/invoices/po/',
      $poData['po_number'],//File Name
      $html,//HTML
      false,
      false,
      'P',
      array( 
        'margin_left' => 10,
        'margin_right' => 10,
        'margin_top' => 8,
        'margin_bottom' => 8,
      )
    );
    $res['filePath'] = $domainPath . "/files/invoices/po/".$res['fileName'].'?pd='.rand();
    // print_rp($res);
    return $res;
  }//End function

  function createOrUpdateInvoiceSO($soRefId, $provisionalInvoice = false){
    global $po_so_amount_table,$server_date,$server_time,$productLink,$productName,$companyWebSiteName,$companyWebSiteLink,$companyName,$domainPath,$publicFolderPath;
    
    $soData = getSODetails($soRefId)['data'];
    //@ If it's not provisional then get SOR data from db otherwise set SOR data from SO  
    if(!$provisionalInvoice){
      $sorData = getSORDetails(false,$soRefId)['data'];//@ Actual data for invoice
    }else{
      $sorData = [[
        'cross_por_quantity' => $soData['quantity'],
        'sor_date' => $soData['so_date'],
        'truck_number' => '-',
        'godown_name' => '-',
        'no_of_bags' => $soData['bags'],
        'amount_simple' => ($soData['rate'] * $soData['quantity']),
        'amount' => addDefaultDecimal($soData['rate'] * $soData['quantity'],true),
      ]];
    }//End if condition
    // print_rp($sorData);



    //@ Getting Receipt
    $receive = dbQuery("SELECT amount_in FROM $po_so_amount_table WHERE so_ref_id = '$soRefId'")['data'];
    if(sizeof($receive) > 0){
      $receive = multidimensional_array_sum_by_key($receive,'amount_in');//Payment
    }else{$receive = 0;}//End foreach
    // print_rp($receive);die();
    
    //# Set Some variable for short
    $soData['broker_name'] = array();
    if($soData['brokery_details_json']){foreach ($soData['brokery_details_json']['broker_name'] as $v){$soData['broker_name'][] = $v;}}//End if condition
    $soData['broker_name'] = implode(' , ',$soData['broker_name']);
    foreach ($sorData as $k => $v) {
      $sorData[$k]['quantity'] = $v['cross_por_quantity'] ? $v['cross_por_quantity'] : array_sum(explode(',',$v['lot_quantity']));
    }//End foreach

    // <span style="font-size:14px">(Original)</span>
    // $avoidHeaderHr = true;
    $avoidFooterHr = true;
    $pdfHeaderLeft = '<img src="../files/uploads/companies_logo/'.$soData['company_logo'].'" width="'.$_SESSION['dst']['reporting']['companyLogoWidth']['forInvoice'].'px">';
    $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">Sale Invoice</h3><strong>Invoice # </strong>'.$soData['so_number'];
    $tableBorderColor = '#999';
    $tableMarginGap = '12px';
    // <style>'.$publicFolderPath.'/lib/line-awesome-1.3.0/css/line-awesome.min.css</style>
    $htmlHeader = '<html>
      <head>
        <title>Sale Invoice # '.$soData['so_number'].'</title>
        <style>
          .list_table{
            width:100%;
            border-left:1px solid '.$tableBorderColor.';
            margin-bottom:'.$tableMarginGap.';
          }
          .list_table th{
            padding:6px 6px;
            border-top:1px solid '.$tableBorderColor.';
            text-align:left;
            border-bottom: 1px solid '.$tableBorderColor.';
            border-right:1px solid '.$tableBorderColor.';
          }
          .list_table td{
            padding:5px 6px;
            border-bottom: 1px solid '.$tableBorderColor.';
            border-right:1px solid '.$tableBorderColor.';
          }
          .list_table .total-border{
            border-collapse: collapse;
            border-bottom:3px double '.$tableBorderColor.';
            border-left:unset;
          }
        </style>
      </head>';
    //@ Internal function for Body
    $setBody = function ($label) use(
      $provisionalInvoice,
      $pdfHeaderLeft,$pdfHeaderRight,$avoidFooterHr,$tableBorderColor,$tableMarginGap,$soData,$sorData,$receive,
      $server_date,$server_time,$productLink,$productName,$companyWebSiteName,$companyWebSiteLink,$companyName){
      include './mutual/includes/pdf_header_inv.php';//$pdfHeader;
      include './mutual/includes/pdf_footer_inv.php';//$pdfFooter;
      $body = '
      '.$pdfHeader.'
        <div class="main-content">
          <table width="100%" cellspacing="0" style="margin-top:'.$tableMarginGap.';margin-bottom:'.$tableMarginGap.'">
            <tr>
              <th width="12%" align="left">Buyer:</th><td width="38%">'.$soData['buyer'].'</td>
              <th width="12%" align="left">SO Number:</th><td width="38%">'.$soData['so_number'].'</td>
            </tr>
            <tr>
              <th align="left">Broker:</th><td>'.($soData['broker_name'] ? $soData['broker_name'] : '-').'</td>
              <th align="left">SO Date:</th><td>'.$soData['so_date'].'</td>
            </tr>
            <tr>
              <th align="left">Term:</th>
              <td>'.$soData['term_type'];
                if($soData['term_type'] === 'Advance'){ $body .= ' | '.$soData['term_date'];}
                if($soData['term_type'] === 'Soda'){ $body .= ' | '.$soData['term_days'].' Days';}
                if($soData['term_type'] === 'Delivery'){ $body .= ' | '.$soData['term_days'].' Days';}
                if($soData['term_type'] === 'Date'){ $body .= ' | '.$soData['term_date'];}
                $body .='
              </td>
              <th align="left">SO Quantity:</th><td>'.$soData['quantity'].'</td>
            </tr>
            <tr>
              <th align="left">Due Date:</th><td>'.$soData['term_date'].'</td>
              <th align="left">Item:</th><td><strong>'.$soData['item'].' | '.$soData['variety'].' | '.$soData['origin'].'</strong></td>
            </tr>
            <tr>
              <th align="left" valign="top">Remarks:</th>
              <td>'.($soData['remarks'] ? $soData['remarks'] : '-').'</td>
            </tr>
          </table>

          <table class="list_table" cellspacing="0">
            <tr>
              <th width="12%" align="left">'.($provisionalInvoice ? 'Date' : 'Del. Date').'</th>
              <th width="12%" align="center">Truck No</th>
              <th width="34%" align="left">Godown</th>
              <th width="8%" align="center">Bag</th>
              <th width="12%" align="center">Quantity</th>
              <th width="8%" align="center">Rate</th>              
              <th width="14%" align="right">Amount</th>
            </tr>';
            $totalAmount = array();
            $totalQuantity = array();
            $dataLength = sizeof($sorData);
            $totalBags = array();
            foreach ($sorData as $k => $v) {
              $body .= '
              <tr>
                <td align="left">'.$v['sor_date'].'</td>
                <td align="center">'.$v['truck_number'].'</td>
                <td align="left">'.$v['godown_name'].'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$v['no_of_bags'].'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$v['quantity'].'</td>
                <td align="center" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$soData['rate'].'</td>
                <td align="right" class="'.(($k+1) === $dataLength ? 'total-border' : '').'">'.$v['amount'].'</td>
              </tr>';
              $totalAmount[] = $v['amount_simple'];
              $totalQuantity[] = $v['quantity'];
              $totalBags[] = $v['no_of_bags'];
            }//End foreach

            $totalAmount = array_sum($totalAmount);
            $totalNet = ($totalAmount - $receive);
            $totalQuantity = array_sum($totalQuantity);
            $totalBags = array_sum($totalBags);
          $body .= '
            <tr>
              <th align="left" colspan="3" style="border-top:unset">Total</th>
              <td align="center" class="total-border"><strong>'.$totalBags.'</strong></td>
              <td align="center" class="total-border"><strong>'.$totalQuantity.'</strong></td>
              <td align="center" class="total-border"></td>
              <td align="right" class="total-border"><strong>'.addDefaultDecimal($totalAmount,true).'</strong></td>
            </tr>
            <tr>
              <td colspan="5" style="border-right:unset"><br/></td>
              <td style="border-right:unset"></td>
              <td style="border-right:1px solid '.$tableBorderColor.'"></td>
            </tr>
            <tr>
              <td align="left" colspan="4" rowspan="3" >
                '.($totalNet > 0 ? '
                  <strong>Amount In Word:</strong><br/>'.amountInWords($totalNet)
                  : 
                  '<strong>Note:</strong><br/>
                  Received more than due amount'
                ).'
              </td>
              <td align="left" colspan="2"><strong>Grand Total</strong></td>
              <td align="right">'.addDefaultDecimal($totalAmount,true).'</td>
            </tr>
            <tr>
              <td align="left" colspan="2" class="total-border"><i class="fa fa-heart"></i> <strong>Advance</strong></td>
              <td align="right" class="total-border">'.addDefaultDecimal($receive,true).'</td>
            </tr>
            <tr>
              <td align="left" colspan="2" class="total-border"><strong>Bal. Amount</strong></td>
              <td align="right" class="total-border"><strong>'.addDefaultDecimal($totalNet,true).'</strong></td>
            </tr>
        </table>     
        </div>
      '.$pdfFooter;

      return $body;
    };//End function
    $htmlFooter = '</html>';

    //@ Create Original, Copy and Provisional 
    //@ If it's Provisional then make single copy as Provisional
    //@ Otherwise make two copies as Original and Copy
    if($provisionalInvoice){
      $html = $htmlHeader.'<body style="font-family: \'Roboto\', sans-serif;font-size:12px">'.$setBody('PROVISIONAL').'</body>'.$htmlFooter;
    }else{
      $html = 
      $htmlHeader.
        '<body style="font-family: \'Roboto\', sans-serif;font-size:12px">'
          .$setBody('ORIGINAL').
          (sizeof($sorData) > 4 ? '<pagebreak>' : '<div style="border-bottom:1px dashed '.$tableBorderColor.';margin-top:70px;margin-bottom:70px;"/>')
          .$setBody('COPY').
        '</body>'.
      $htmlFooter;
    }//End if condition

    ini_set("pcre.backtrack_limit", "50000000");
    require_once '../plugins/mpdf-8.0.5.0/vendor/autoload.php';
    $res = createPDF(
      '../files/invoices/so/',
      $soData['so_number'],//File Name
      $html,//HTML
      false,
      false,
      'P',
      array( 
        'margin_left' => 10,
        'margin_right' => 10,
        'margin_top' => 8,
        'margin_bottom' => 8,
      )
    );
    $res['filePath'] = $domainPath . "/files/invoices/so/".$res['fileName'].'?pd='.rand();
    // print_rp($res);
    return $res;
  }//End function

?>
