<?php
if (sizeof($_FILES) > 0) {
    $uploadPath = '../files/uploads/items/';
    foreach ($item as $key => $v) {
        $file = @$_FILES['item_img'.($key+1)];
        if($file){
            $setFileName = explode('.', $file['name']);
            $setFileName = $item[$key] . '-' . $model[$key] . '-' . $variety[$key] . '-' . $brand[$key] . '.' . $setFileName[1];
            $fileUpRes = fileUpload($file, $uploadPath, '', false, $setFileName);
            $fileNames[] = $fileUpRes['fileName'];
        }//End if condition
    } //End foreach
} //End if condition
