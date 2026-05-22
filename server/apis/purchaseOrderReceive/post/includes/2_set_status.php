<?php
#Get quantity in variable to set status in PO table
$lotQtyIds = $supVar['lotQtyIds'] ? $supVar['lotQtyIds'] : '';
if ($supVar['received_qty'] < $supVar['receivable_qty']) {$status = 'partial';}
if ($supVar['received_qty'] >= $supVar['receivable_qty']) {$status = 'received';}
#Set variable
#- $lotQtyIds
#-$status