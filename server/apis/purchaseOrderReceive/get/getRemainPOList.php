<?php
$res = dbQuery("SELECT id,po_number FROM $po_table WHERE status != 'received' AND status != 'deleted' ORDER BY id desc");
echo json_encode($res);