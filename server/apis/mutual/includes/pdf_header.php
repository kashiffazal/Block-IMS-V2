   <?php
   $pdfHeader = "
   <table border='0' width='100%' style='font-size:12px'>
      <tr>
         <td width='20%'>" . $pdfHeaderLeft . "</td>
         <td width='80%' style='text-align:right'>" . $pdfHeaderRight . "</td>
      </tr>
   </table>
   ".(@$avoidHeaderHr ? '' : "<hr style='margin:5px 0px;border: 0.5pt solid #ccc'/>");
?>