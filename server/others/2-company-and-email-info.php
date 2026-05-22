<?php

  $companyName = "Innotech Cloud";
  $companyAddress = "";
	$companyWebSiteName = "innotechcloud.com";
  $companyWebSiteLink = "https://$companyWebSiteName/";
  
	$productName = "Block IMS";
	$productLink = "https://$companyWebSiteName/blockims/";
	#Email sender
	$emailSenderArr = array('email' => 'inquiry@innotechcloud.com','name' => $productName);
	$emailBCCArr = array('email' => 'kashiffazal99@gmail.com','name' => $productName);
	$SMTPCred = array(
		'host' => 'innotechcloud.com',
		'username' => 'inquiry@innotechcloud.com',
		'password' => 'Xqzh8)G_vq,A',
		'port' => '465',
		'SMTPSecure' => 'ssl'
	);

?>