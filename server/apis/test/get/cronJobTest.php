<?php

  include "./mutual/cronjob_api_functions.php";


  // Example usage:
  $url = 'https://example.com'; // Replace with your actual URL

  $result = createCronJob($url, 'Backup Database');
  echo 'Response: ' . $result;

  // $command = '/usr/local/bin/php /home/horizonitbims/blockims.innotechcloud.com/server/apis/test/get/index.php';

  // //@ cPanel Details
  // // $cpanelUser = "horizonitbims";
  // // $cpanelPass = 'kdff034F%$fgG45';
  // // $cpanelHost = "https://server199.web-hosting.com";

  // $minute = '0';
  // $hour = '0';
  // $day = '*';
  // $month = '*';
  // $weekday = '*';

  // // Call the function to create the CronJob
  // $result = createCronJob($cpanelUser, $cpanelPass, $cpanelHost, $command, $minute, $hour, $day, $month, $weekday);
  // echo $result;



  
?>