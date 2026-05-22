<?php
$res = dbQuery("SELECT id,so_number FROM $so_table WHERE status != 'delivered' AND status != 'deleted' ORDER BY id desc");
echo json_encode($res);