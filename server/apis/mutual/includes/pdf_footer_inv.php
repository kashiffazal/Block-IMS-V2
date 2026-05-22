<?php
$pdfFooter = "
   ".(@$avoidFooterHr ? '' : "<hr class='footer-hr' style='margin:5px 0px;border: 0.5pt solid #ccc'/>")."
   <table border='0' width='100%' style='font-size:12'>
      <tr>
         <td width='40%'>" . dateFormat($server_date,$server_time) . "</td>
         <td width='60%' style='text-align:right'>
            <a style='color:#1b30ba;text-decoration:none' target='_blank' href='".$productLink."'>".$productName."</a> | 
            Developed by <a style='color:#1b30ba;text-decoration:none' target='_blank' href='".$companyWebSiteLink."'>".$companyName."</a> | 
            <a style='color:#1b30ba;text-decoration:none' target='_blank' href='".$companyWebSiteLink."'>".$companyWebSiteName."</a>
         </td>
      </tr>
   </table>
   ";
?>