<?php
#Get quantity in variable to set status in PO table
$lotQtyIds = $supVar['lotQtyIds'] ? $supVar['lotQtyIds'] : '';
if ($supVar['paid_qty'] < $supVar['payable_qty']) {$status = 'partial';}
if ($supVar['paid_qty'] >= $supVar['payable_qty']) {$status = 'delivered';}
#Set variable
#- $lotQtyIds
#-$status