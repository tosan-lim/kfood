<?php
// External-cron entry point for the safe ECOUNT -> Website sync.
// Schedule this URL daily at 00:05 Asia/Kolkata using an external scheduler.
header('Content-Type: application/json; charset=utf-8');
$config = __DIR__ . '/cron_config.php';
if(!is_file($config)) { http_response_code(500); echo json_encode(['success'=>false,'error'=>'cron_config.php is missing']); exit; }
require_once $config;

$provided = (string)($_GET['token'] ?? $_SERVER['HTTP_X_CRON_TOKEN'] ?? '');
$expected = defined('CRON_SYNC_TOKEN') ? (string)CRON_SYNC_TOKEN : '';
if(!$expected || strlen($expected)<24 || !hash_equals($expected,$provided)) {
  http_response_code(401); echo json_encode(['success'=>false,'error'=>'Unauthorized']); exit;
}
foreach(['CRON_API_URL','ECOUNT_COMPANY_CODE','ECOUNT_USER_ID','ECOUNT_API_KEY','ECOUNT_ZONE'] as $constant) {
  if(!defined($constant) || constant($constant)==='') { http_response_code(500); echo json_encode(['success'=>false,'error'=>$constant.' is not configured']); exit; }
}

$body = [
  'company_code'=>ECOUNT_COMPANY_CODE, 'user_id'=>ECOUNT_USER_ID,
  'api_key'=>ECOUNT_API_KEY, 'zone'=>ECOUNT_ZONE,
  'environment'=>defined('ECOUNT_ENVIRONMENT')?ECOUNT_ENVIRONMENT:'live'
];
$actions = ['ecount_sync_products','ecount_sync_stock','ecount_sync_customers','ecount_sync_prices','ecount_sync_sales'];
$results=[]; $allOk=true;
foreach($actions as $action) {
  $ch=curl_init(CRON_API_URL.'?action='.rawurlencode($action));
  curl_setopt_array($ch,[CURLOPT_RETURNTRANSFER=>true,CURLOPT_TIMEOUT=>90,CURLOPT_POST=>true,
    CURLOPT_POSTFIELDS=>json_encode($body),CURLOPT_HTTPHEADER=>[
      'Content-Type: application/json','X-Cron-Token: '.$expected]]);
  $raw=curl_exec($ch); $err=curl_error($ch); $http=curl_getinfo($ch,CURLINFO_HTTP_CODE); curl_close($ch);
  $decoded=json_decode($raw?:'',true);
  $ok=!$err && $http>=200 && $http<300 && is_array($decoded) && !empty($decoded['success']);
  $results[$action]=$ok?($decoded):['success'=>false,'http_code'=>$http,'error'=>$err?:'Sync action failed','response'=>substr((string)$raw,0,500)];
  if(!$ok)$allOk=false;
}
echo json_encode(['success'=>$allOk,'ran_at'=>date('c'),'results'=>$results],JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES);
