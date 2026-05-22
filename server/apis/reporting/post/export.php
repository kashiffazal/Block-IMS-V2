<?php
   if(!isset($_POST) OR !(sizeof($_POST) > 0)){die();}
   // print_r($_POST);
   $exportType = $_POST['type'];
   $fileName = $_POST['fileName'];
   $pdfHeaderLeft = '<img src="'.$_SESSION['defaultCompany']['company_logo'].'" width="'.$_SESSION['dst']['reporting']['companyLogoWidth']['forReports'].'px">';

   $fileName = explode('.',$fileName);
   $filePath = '../report_files/'.$session_user_id.'/';

   if(@$_POST['sortedCol']){
      $data = json_decode(file_get_contents($filePath.$fileName[0].'.json'),true);
      $sortData = json_decode($_POST['sortedCol'],true); 
      include './reporting/post/includes/partial_includes/table_header.php';//$htmlHeader;
      include './reporting/post/includes/partial_includes/table_footer.php';//$htmlFooter;
      include './reporting/reportingFunctions.php';
      $data['data'] = sort_multidimensional_array_by_key($data['data'],$sortData['column'],($sortData['order'] === 'Descend'));
      $html = createHTMLTableForListData($data['column'],$data['data']);
      $fileContent = $htmlHeader.$html.$htmlFooter;
   }else{
      $fileContent = file_get_contents($filePath.$fileName[0].'.html');
   }//End if condition

   if($exportType === 'excel'){
      $res = saveFile($fileName[0].'.xls',$fileContent,$filePath);
   }//End if condition

   if($exportType === 'csv'){
      $res = htmlTableToCSV($fileContent,$fileName[0],$filePath);
   }//End if condition

   if($exportType === 'pdf'){
      if($_POST['pdfOtherData']){
         $pdfOtherData = json_decode($_POST['pdfOtherData'],true);
         $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">'.$pdfOtherData['label'].'</h3><div style="font-size:12px">Preset Name: '.$pdfOtherData['desc'].' | Total Record : '.$pdfOtherData['totalRecord'].($pdfOtherData['fromToDate'] ? ' | '.$pdfOtherData['fromToDate'] : '').' ('.$pdfOtherData['otherDetails'].')</div>';
         include './mutual/includes/pdf_header.php';//$pdfFooter;
      }//End if condition

      if($_POST['otherData']){
         $otherData = json_decode($_POST['otherData'],true);
         // print_r($otherData);
         if($otherData['resType'] === 'ledger'){
            $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">'.$otherData['data']['ac_name'].' <span style="font-size:14px">('.$otherData['data']['sub_label'].' - Ledger)</span></h3>
            <div style="font-size:12px">
               '.($otherData['data']['from_date'] ? '<strong>From </strong>'.$otherData['data']['from_date'] : '').($otherData['data']['to_date'] ? '<strong> To </strong>'.$otherData['data']['to_date'] : '').'
               | <strong>AC Type:</strong> '.$otherData['data']['ac_type'].' | <strong>Current Mode:</strong> '.$otherData['data']['current_mod'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger'){
            $otherData['data'] = $otherData['data']['header'];
            
            $pdfHeaderRight = '
               <strong style="font-size:14px">'.$otherData['data']['stock_for'].'</strong> <span style="font-size:10px">('.($otherData['data']['sub_label'] === 'OnAccounts' ? 'On Accounts' : $otherData['data']['sub_label']).')</span>
                  <div style="font-size:12px">
            ';

            if($otherData['data']['sub_label'] === 'OnAccounts'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].'<br/>'
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Contracts'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].'<br/>'
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | '
                  .'<strong>Lot:</strong> '.$otherData['data']['lot_number'].' | 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Item'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].' | '
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | '
                  .'<strong>Lot:</strong> '.$otherData['data']['lot_number'].'<br/> 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Variety'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].' | '
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | '
                  .'<strong>Lot:</strong> '.$otherData['data']['lot_number'].'<br/> 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Origin'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | '
                  .'<strong>Lot:</strong> '.$otherData['data']['lot_number'].'<br/> 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Godown'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].' | '
                  .'<strong>Lot:</strong> '.$otherData['data']['lot_number'].'<br/> 
            ';   
            }//End if condition

            if($otherData['data']['sub_label'] === 'Lot'){
               $pdfHeaderRight .= 
                  '<strong>Company:</strong> '.$otherData['data']['company_name'].' | '
                  .'<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].'<br/>'
                  .'<strong>Item:</strong> '.$otherData['data']['item'].' | '
                  .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
                  .'<strong>Origin:</strong> '.$otherData['data']['origin'].' | '
                  .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].'<br/> 
            ';   
            }//End if condition
            $pdfHeaderRight .= ($otherData['data']['from_date'] ? '<strong>From:</strong> '.$otherData['data']['from_date'] : '').($otherData['data']['to_date'] ? ' <strong>To</strong> '.$otherData['data']['to_date'] : '');
            $pdfHeaderRight .= '<div>';
            // $pdfHeaderRight = '<strong style="font-size:14px">'.$otherData['data']['stock_for'].'</strong> <span style="font-size:10px">('.($otherData['data']['sub_label'] === 'OnAccounts' ? 'On Accounts' : $otherData['data']['sub_label']).')</span>
            // <div style="font-size:12px">'
            //    .($otherData['data']['sub_label'] === 'OnAccounts' ? '<strong>Purchase Account:</strong> '.$otherData['data']['ac_name'].'<br/>' : '')
            //    .'<strong>Company:</strong> '.$otherData['data']['company_name'].' <br/> '
            //    .($otherData['data']['sub_label'] !== 'item' ? '<strong>Item:</strong> '.$otherData['data']['item'].' | ' : '')
            //    .(($otherData['data']['sub_label'] !== 'Contracts' AND $otherData['data']['sub_label'] !== 'OnAccounts') ? '<strong>Purchase Ac:</strong> '.$otherData['data']['ac_name'].' | ' : '')
            //    .'<strong>Variety:</strong> '.$otherData['data']['variety'].' | '
            //    .'<strong>Origin:</strong> '.$otherData['data']['origin'].'<br/>'
            //    .'<strong>Godown:</strong> '.$otherData['data']['godown_name'].' | '
            //    .($otherData['data']['lot_number'] ? '<strong>Lot:</strong> '.$otherData['data']['lot_number'].' | ' : '').'
            //    '.($otherData['data']['from_date'] ? '<strong>From:</strong> '.$otherData['data']['from_date'] : '').($otherData['data']['to_date'] ? ' <strong>To</strong> '.$otherData['data']['to_date'] : '').'
            // </div>';

            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_purchase'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong><br/>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_item'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_variety'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_origin'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_godown'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_lot'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'stock_ledger_all_on_account'){
            $otherData['data'] = $otherData['data']['header'];
            $pdfHeaderRight = '<strong style="font-size:14px">Stock Balance of </strong>'.$otherData['data']['stock_balance_of'].'
            <div style="font-size:12px">
               <strong>Till Date</strong> '.$otherData['data']['to_date'].'
            </div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

         if($otherData['resType'] === 'trial_balance'){
            $pdfHeaderRight = '<h3 style="font-size:18px;font-weight:700">'.$otherData['data']['label'].'</h3>
            <div style="font-size:12px">'.($otherData['data']['to_date'] ? 'Till '.$otherData['data']['to_date'] : '').'</div>';
            include './mutual/includes/pdf_header.php';//$pdfFooter;
         }//End if condition

      }//End if condition

      ini_set("pcre.backtrack_limit", "50000000");
      require_once '../plugins/mpdf-8.0.5.0/vendor/autoload.php';
      include './mutual/includes/pdf_footer.php';//$pdfFooter;
      $res = createPDF(
         $filePath,
         $fileName[0], //File Name
         $fileContent,//HTML
         $pdfHeader,
         $pdfFooter,
         $_POST['orientation']
      );
   }//End if condition

   $res['filePath'] = $domainPath . "/report_files/" . $session_user_id . "/" . $res['fileName'].'?us='.rand();
   echo json_encode($res);

?>