<?php

require '../plugins/guzzlehttp/vendor/autoload.php'; // Path to autoload.php for GuzzleHTTP


use GuzzleHttp\Client;
use GuzzleHttp\Exception\RequestException;

function createCronJob($url, $time = array(), $title = '',$jobId = '') {
	global $cronJobOrgApiKey;

	//@ Separate hour and minute from time
	if(@$time['time']){
		$time['time'] = convertTo24HourFormat($time['time']);
		$time['hours'] = [explode(':',$time['time'])[0]];
		$time['minutes'] = [explode(':',$time['time'])[1]];
	}//End if condition
	
	//Setting Date Time Variables for Cron Job API
	//? [-1] means every 
	$time['hours'] = $time['hours'] ? $time['hours'] : [-1];
	$time['minutes'] = $time['minutes'] ? $time['minutes'] : [-1];
	$time['mdays'] = @$time['mdays'] ? $time['mdays'] : [-1];
	$time['months'] = @$time['months'] ? $time['months'] : [-1];
	$time['wdays'] = @$time['wdays'] ? $time['wdays'] : [-1];

	$time['expiresAt'] = @$time['expiresAt'] ? $time['expiresAt'] : 0;
	$time['timezone'] = @$time['timezone'] ? $time['timezone'] : 'Asia/Karachi';

	$endpoint = 'https://api.cron-job.org/jobs'.($jobId ? '/'.$jobId : '');
	$client = new GuzzleHttp\Client();

	$postArray = [
		'url' => $url,
		'title' => $title,
		'enabled' => true,
		'saveResponses' => true,
		'schedule' => [
			'timezone' => $time['timezone'],
			'expiresAt' => $time['expiresAt'],
			'hours' => $time['hours'],
			'mdays' => $time['mdays'],
			'minutes' => $time['minutes'],
			'months' => $time['months'],
			'wdays' => $time['wdays'],
		]
	];

	// print_rp($postArray);

	try {
		$headerAndJson = [
			'headers' => ['Content-Type' => 'application/json','Authorization' => 'Bearer ' . $cronJobOrgApiKey],
			'json' => ['job' => $postArray],
		];
		$response = $jobId ? $client->patch($endpoint, $headerAndJson) : $client->put($endpoint, $headerAndJson);
		return [
			'status' => true, 
			'data' => $jobId ? array('jobId' => $jobId) : json_decode($response->getBody()->getContents(), true)
		];
	} catch (RequestException $e) {
		return array('status' => false, 'errorMsg' => $e->getMessage());
	}
}//End function

function deleteCronJob($jobId) {
	global $cronJobOrgApiKey;

	$endpoint = 'https://api.cron-job.org/jobs/' . $jobId;
	$client = new Client();

	try {
			$response = $client->delete($endpoint, ['headers' => ['Content-Type' => 'application/json','Authorization' => 'Bearer ' . $cronJobOrgApiKey]]);
			return ['status' => true, 'data' => json_decode($response->getBody()->getContents(), true)];
	} catch (RequestException $e) {
			return ['status' => false, 'errorMsg' => $e->getMessage()];
	}
}//End function


?>
