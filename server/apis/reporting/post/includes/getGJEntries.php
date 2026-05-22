<?php

   //print_r($_POST);
   $res = getGJEntries(strtolower($_POST['entries_from']),@$_POST['from_date'],@$_POST['to_date']);
   if($res['status']){
      $sizeof = sizeof($res['data']);
      include './reporting/post/includes/partial_includes/table_header.php';//$htmlHeader;
      include './reporting/post/includes/partial_includes/table_footer.php';//$htmlFooter;

      $html = '<table class="list_table" width="100%" cellspacing="0">
         <tr>
            <th width="8%" align="left">Date</th>
            <th width="9%" align="left">Voucher No</th>
            <th width="12%" align="left">Ref No</th>
            <th width="25%" align="left">Narration</th>
            <th width="26%" align="left">Account Name</th>
            <th width="10%" align="right">Debit</th>
            <th width="10%" align="right">Credit</th>
         </tr>
      ';
      foreach ($res['data'] as $k => $v) {
         $v['gj_ref_no'] = $v['gj_cross_ref_no'] ? $v['gj_cross_ref_no'] : $v['gj_ref_no'];
         $html .= '<tr>';
         $html .= '<td>' . (@$res['data'][$k-1]['voucher_no'] ===  $v['voucher_no'] ? '' : date('d-m-Y',strtotime($v['gj_date']))) . '</td>';
         $html .= '<td>' . (@$res['data'][$k-1]['voucher_no'] ===  $v['voucher_no'] ? '' : $v['voucher_no']) . '</td>';
         $html .= '<td>' . (@$res['data'][$k-1]['voucher_no'] ===  $v['voucher_no'] ? '' : $v['gj_ref_no']) . '</td>';
         $html .= '<td>' . $v['description'] . '</td>';
         $html .= '<td>' . $v['ac_name'] . '</td>';
         $html .= '<td align="right">' . addDefaultDecimal($v['debit'],true) . '</td>';
         $html .= '<td align="right">' . addDefaultDecimal($v['credit'],true). '</td>';
         $html .= '</tr>';

         if($sizeof !== ($k+1)){
            $html .=  (@$res['data'][$k+1]['voucher_no'] ===  $v['voucher_no'] ? '' : '<tr><td class="gj_row_separator" colspan="7"></td></tr>');
         }
      } //End foreach
      
      $html .= '</table>';

      $html = $htmlHeader.$html.$htmlFooter;

      
      #Creating PDF
      $pdfHeaderLeft = '<img src="'.$_SESSION['defaultCompany']['company_logo'].'" width="110px">';
      $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">General Journal</h3><div style="font-size:12px"><strong>Entries Form:</strong> '.str_replace('_',' ',$_POST['entries_from']).((@$_POST['from_date'] OR @$_POST['to_date']) ? ' | ' : ' ').(@$_POST['from_date'] ? '<strong>From </strong>'.$_POST['from_date'] : '').(@$_POST['to_date'] ? '<strong> To </strong>'.$_POST['to_date'] : '').'</div>';
      $fileName = 'general_journal_report_' . $session_user_id;
      saveFile($fileName.'.html',$html,$folderPath);//Save html file for export
      ini_set("pcre.backtrack_limit", "50000000");
      require_once '../plugins/mpdf-8.0.5.0/vendor/autoload.php';
      include './mutual/includes/pdf_header.php';//$pdfHeader;
      include './mutual/includes/pdf_footer.php';//$pdfFooter;
      $res = createPDF(
         $folderPath,
         $fileName, //File Name
         $html,
         $pdfHeader,
         $pdfFooter,
         'L'
      );
      $res['resType'] = 'pdf';
      $res['filePath'] = $domainPath.'/report_files/'.$session_user_id.'/'.$fileName.'.pdf?k='.randCode();
   }//End if condition

   echo json_encode($res);

?>