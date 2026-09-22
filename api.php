<?php
/**
 * K-Food DB API v7 + ecount 연동 (수정판)
 * kecindia.in/kfooddb/api.php
 * 
 * 주요 수정사항:
 * 1. ecount 로그인 USER_ID → 발급ID(BRICSINDIA)로 수정
 * 2. Zone별 서버 URL 자동 선택
 * 3. 에러 메시지 한국어화
 * 4. 테이블 자동 생성 추가
 * 5. API 응답 파싱 안정화
 */

header("Content-Type: application/json; charset=utf-8");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
// Same-origin by default; only reflect an Origin that matches this host.
$requestOrigin = $_SERVER["HTTP_ORIGIN"] ?? "";
if($requestOrigin && parse_url($requestOrigin, PHP_URL_HOST)===($_SERVER["HTTP_HOST"] ?? "")) {
  header("Access-Control-Allow-Origin: ".$requestOrigin);
  header("Vary: Origin");
}
if($_SERVER["REQUEST_METHOD"]==="OPTIONS"){http_response_code(200);exit;}
session_set_cookie_params([
  "httponly" => true,
  "secure"   => (!empty($_SERVER["HTTPS"]) && $_SERVER["HTTPS"] !== "off"),
  "samesite" => "Lax"
]);
session_start();

// ── DB 설정 ────────────────────────────────────────────────────
define("DB_HOST", "localhost");
define("DB_NAME", "kechoi");
define("DB_USER", "kechoi");
define("DB_PASS", "neeti@132");
define("TBL",     "kfood_products");
define("TBL_SET", "kfood_settings");
define("TBL_CUST","kfood_customers");
define("TBL_SALE","kfood_sales");
// Optional server-side cron configuration. Keep this file outside the public
// web root when possible; the cron endpoint still requires the token below.
$cronConfig = __DIR__ . "/cron_config.php";
if(is_file($cronConfig)) require_once $cronConfig;

// ── ecount 설정 ────────────────────────────────────────────────
// Zone별 서버 URL
function ecountBaseUrl($zone="", $test=false) {
  $zone = strtoupper(trim($zone));
  if(!preg_match('/^[A-Z0-9]+$/', $zone)) return "";
  $prefix = $test ? "sboapi" : "oapi";
  return "https://".$prefix.$zone.".ecount.com/OAPI/V2";
}

// ── DB 연결 ────────────────────────────────────────────────────
function getDB() {
  static $pdo = null;
  if($pdo) return $pdo;
  try {
    $pdo = new PDO(
      "mysql:host=".DB_HOST.";dbname=".DB_NAME.";charset=utf8mb4",
      DB_USER, DB_PASS,
      [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
       PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]
    );
    // 필요한 테이블 자동 생성
    initTables($pdo);
  } catch(PDOException $e) {
    http_response_code(500);
    die(json_encode(["success"=>false,"error"=>"DB 연결 오류: ".$e->getMessage()]));
  }
  return $pdo;
}

// ── 테이블 자동 생성 ───────────────────────────────────────────
function initTables($pdo) {
  // 상품 테이블
  $pdo->exec("CREATE TABLE IF NOT EXISTS ".TBL." (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    code         VARCHAR(50),
    supplier     VARCHAR(100),
    manufacturer VARCHAR(100),
    description  VARCHAR(500),
    spec         VARCHAR(200),
    india_hs     VARCHAR(50),
    units        VARCHAR(50),
    stock        VARCHAR(100) DEFAULT '',
    cost_price   DECIMAL(12,2) DEFAULT 0,
    price_a      DECIMAL(12,2) DEFAULT 0,
    price_b      DECIMAL(12,2) DEFAULT 0,
    price_c      DECIMAL(12,2) DEFAULT 0,
    price_d      DECIMAL(12,2) DEFAULT 0,
    price_e      DECIMAL(12,2) DEFAULT 0,
    price_f      DECIMAL(12,2) DEFAULT 0,
    gst_pct      DECIMAL(6,4)  DEFAULT 0.05,
    status       VARCHAR(20)   DEFAULT 'active',
    image_url    TEXT,
    custom_data  JSON,
    sync_status  VARCHAR(30) DEFAULT 'pending_push',
    ecount_deleted TINYINT(1) DEFAULT 0,
    ecount_last_seen DATETIME NULL,
    sync_error   TEXT,
    _deleted     TINYINT(1)    DEFAULT 0,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
  // Sync metadata for existing installations.
  $pdo->exec("ALTER TABLE ".TBL." ADD COLUMN IF NOT EXISTS sync_status VARCHAR(30) DEFAULT 'pending_push'");
  $pdo->exec("ALTER TABLE ".TBL." ADD COLUMN IF NOT EXISTS ecount_deleted TINYINT(1) DEFAULT 0");
  $pdo->exec("ALTER TABLE ".TBL." ADD COLUMN IF NOT EXISTS ecount_last_seen DATETIME NULL");
  $pdo->exec("ALTER TABLE ".TBL." ADD COLUMN IF NOT EXISTS sync_error TEXT");

  // 설정 테이블
  $pdo->exec("CREATE TABLE IF NOT EXISTS ".TBL_SET." (
    setting_key   VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500)
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
  // Custom column definitions can be longer than the legacy setting limit.
  $pdo->exec("ALTER TABLE ".TBL_SET." MODIFY setting_value TEXT");

  // 기본 PIN 삽입
  $pins = [
    "pin_PM"=>"1111","pin_MANAGER"=>"2222","pin_SECTION_CHIEF"=>"3333",
    "pin_GRADE_A"=>"4444","pin_GRADE_B"=>"5555","pin_GRADE_C"=>"6666",
    "pin_GRADE_D"=>"7777","pin_GRADE_E"=>"8888","pin_GRADE_F"=>"9999"
  ];
  foreach($pins as $k=>$v) {
    $pdo->prepare("INSERT IGNORE INTO ".TBL_SET." VALUES(:k,:v)")
        ->execute([":k"=>$k,":v"=>$v]);
  }

  // 고객 테이블
  $pdo->exec("CREATE TABLE IF NOT EXISTS ".TBL_CUST." (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    cust_cd    VARCHAR(50) UNIQUE,
    cust_nm    VARCHAR(200),
    category   VARCHAR(100),
    contact    VARCHAR(200),
    email      VARCHAR(200),
    phone      VARCHAR(100),
    address    TEXT,
    grade      VARCHAR(20) DEFAULT 'GRADE_C',
    price_tier VARCHAR(5)  DEFAULT 'c',
    memo       TEXT,
    ecount_data JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");

  // 매출 테이블
  $pdo->exec("CREATE TABLE IF NOT EXISTS ".TBL_SALE." (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    sale_dt     DATE,
    cust_cd     VARCHAR(50),
    cust_nm     VARCHAR(200),
    prod_cd     VARCHAR(50),
    prod_nm     VARCHAR(200),
    qty         DECIMAL(12,2) DEFAULT 0,
    unit_price  DECIMAL(12,2) DEFAULT 0,
    supply_amt  DECIMAL(14,2) DEFAULT 0,
    tax_amt     DECIMAL(14,2) DEFAULT 0,
    total_amt   DECIMAL(14,2) DEFAULT 0,
    ecount_data JSON,
    synced_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_date (sale_dt),
    INDEX idx_cust (cust_cd),
    INDEX idx_prod (prod_cd)
  ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4");
}

// ── ecount API 호출 공통 함수 ──────────────────────────────────
function ecountRows(&$result) {
  $isRows = function($value) {
    return is_array($value) && (empty($value) || array_keys($value)===range(0,count($value)-1));
  };
  if(isset($result["Data"]["Datas"]) && $isRows($result["Data"]["Datas"])) return $result["Data"]["Datas"];
  if(isset($result["Data"]["Result"]) && $isRows($result["Data"]["Result"])) return $result["Data"]["Result"];
  // Some ECOUNT endpoints wrap the repeated rows in an endpoint-specific
  // property such as ProductList, CustList, SaleList, or ResultList.
  $walk = function($value, $depth=0) use (&$walk) {
    if($depth>4 || !is_array($value)) return null;
    foreach($value as $key=>$child) {
      if(is_array($child) && $child && array_keys($child)===range(0,count($child)-1)) {
        $first = $child[0] ?? null;
        if(is_array($first) && $first) return $child;
      }
      $found = $walk($child, $depth+1);
      if($found!==null) return $found;
    }
    return null;
  };
  $nested = $walk($result["Data"] ?? []);
  if($nested!==null) return $nested;
  $message = $result["Message"] ?? $result["Data"]["Message"] ?? $result["Error"]["Message"] ?? $result["error"] ?? "";
  if(!$message) $message = "ECOUNT response: ".json_encode($result, JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES);
  $result["Message"] = substr($message, 0, 1000);
  return null;
}

// ECOUNT field names are uppercase, but keep the integration tolerant of
// lowercase/camel-case variants returned by different API environments.
function ecountValue($row, $keys, $default="") {
  foreach($keys as $key) {
    if(array_key_exists($key, $row) && $row[$key] !== null && $row[$key] !== "") return $row[$key];
    foreach($row as $actual=>$value) {
      if(strtoupper((string)$actual)===strtoupper($key) && $value !== null && $value !== "") return $value;
    }
  }
  return $default;
}

function ecountSafeMessage($message) {
  $message = (string)$message;
  return preg_replace('/([?&]SESSION_ID=)[^&\\s"<>]*/i', '$1[redacted]', $message);
}

function ecountCall($zone, $endpoint, $data=[], $test=null) {
  if($test===null) $test = $GLOBALS["ECOUNT_TEST_MODE"] ?? true;
  $base = ecountBaseUrl($zone, $test);
  if(!$base) return ["success"=>false,"error"=>"Invalid ECOUNT Zone"];
  $url  = $base . $endpoint;
  // ECOUNT V2 expects SESSION_ID in the query string, not in the JSON body.
  if(isset($data["SESSION_ID"])) {
    $url .= "?SESSION_ID=" . rawurlencode($data["SESSION_ID"]);
    unset($data["SESSION_ID"]);
  }
  $json = json_encode($data);
  $ch   = curl_init();
  curl_setopt_array($ch, [
    CURLOPT_URL            => $url,
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_TIMEOUT        => 30,
    CURLOPT_POST           => true,
    CURLOPT_POSTFIELDS     => $json,
    CURLOPT_HTTPAUTH       => CURLAUTH_BASIC,
    CURLOPT_HTTPHEADER     => [
      "Content-Type: application/json",
      "Content-Length: ".strlen($json)
    ],
  ]);
  $resp = curl_exec($ch);
  $err  = curl_error($ch);
  $http = curl_getinfo($ch, CURLINFO_HTTP_CODE);
  curl_close($ch);
  if($err) return ["success"=>false,"error"=>"네트워크 오류: ".$err];
  $decoded = json_decode($resp, true);
  if(!$decoded) return ["success"=>false,"error"=>"응답 파싱 실패","raw"=>substr($resp,0,300)];
  $decoded["_http_code"] = $http;
  return $decoded;
}

// Some ECOUNT tenants expose report lookup routes under slightly different
// module names. Try documented/legacy aliases only when the server returns a
// genuine 404; authentication and validation errors must not be hidden.
function ecountCallFirst($zone, $endpoints, $data=[], $test=null) {
  $last = null;
  foreach($endpoints as $endpoint) {
    $last = ecountCall($zone, $endpoint, $data, $test);
    if((int)($last["_http_code"] ?? 0) !== 404) {
      $last["_endpoint"] = $endpoint;
      return $last;
    }
  }
  if(is_array($last)) $last["_endpoint"] = end($endpoints);
  return $last ?: ["success"=>false,"error"=>"No ECOUNT endpoint response"];
}

// ── ecount 로그인 ──────────────────────────────────────────────
function ecountLogin($companyCode, $userId, $apiKey, $zone="", $test=null) {
  if($test===null) $test = $GLOBALS["ECOUNT_TEST_MODE"] ?? true;
  $result = ecountCall($zone, "/OAPILogin", [
    "COM_CODE"     => $companyCode,
    "USER_ID"      => $userId,
    "API_CERT_KEY" => $apiKey,
    "LAN_TYPE"     => "ko-KR",
    "ZONE"         => $zone
  ], $test);

  // 성공 응답 파싱 (ecount API v2 응답 구조)
  $session = $result["Data"]["Datas"]["SESSION_ID"]
          ?? $result["Data"]["Datas"]["SESSION_KEY"]
          ?? $result["Data"]["SESSION_ID"]
          ?? $result["Data"]["SESSION_KEY"]
          ?? null;
  if($session) {
    return ["success"=>true, "session"=>$session];
  }
  // 에러 메시지 추출
  $errMsg = $result["Message"] ?? $result["Data"]["Message"] ?? $result["Data"]["Datas"]["Message"]
          ?? $result["Error"]["Message"] ?? $result["error"] ?? "ECOUNT login failed";
  return ["success"=>false, "error"=>$errMsg, "http_code"=>$result["_http_code"] ?? null, "raw"=>$result];
}

// ── 입력값 처리 ────────────────────────────────────────────────
$action = $_GET["action"] ?? "";
$body   = json_decode(file_get_contents("php://input"), true) ?? [];
$GLOBALS["ECOUNT_TEST_MODE"] = (($body["environment"] ?? "test") !== "live");

// ecount 공통 파라미터
$co   = $body["company_code"] ?? "";  // 회사코드
$uid  = $body["user_id"] ?? "BRICSINDIA"; // 발급ID (기본값)
$ak   = $body["api_key"] ?? "";       // API 인증키
$zone = $body["zone"] ?? "";          // Zone returned by the Zone API

// Keep database-changing and ECOUNT-proxy actions behind the server-side PIN
// session. Read-only product/customer/sales reports remain readable after the
// normal website login, while direct unauthenticated POSTs are rejected.
$protectedActions = ["save_products","delete_product","save_custom_fields","import_customers_csv","import_prices_csv","import_sales_csv",
  "ecount_zone","ecount_test","ecount_sync_products","ecount_sync_stock","ecount_sync_customers","ecount_sync_prices","ecount_sync_sales","ecount_push_products","save_role_visibility","save_button_permissions"];
$cronToken = defined("CRON_SYNC_TOKEN") ? (string)CRON_SYNC_TOKEN : "";
$cronAuthorized = $cronToken !== "" && hash_equals($cronToken, (string)($_SERVER["HTTP_X_CRON_TOKEN"] ?? ""));
if(in_array($action,$protectedActions,true) && empty($_SESSION["kfood_role"]) && !$cronAuthorized) {
  http_response_code(401);
  echo json_encode(["success"=>false,"error"=>"Login required"]);
  exit;
}

switch($action) {

case "role_visibility":
  $pdo=getDB();
  $stmt=$pdo->prepare("SELECT setting_value FROM ".TBL_SET." WHERE setting_key='role_visibility'");
  $stmt->execute(); $raw=$stmt->fetchColumn();
  $saved=$raw?(json_decode($raw,true)?:[]):[];
  $all=["code","category","manufacturer","description","spec","supplier","india_hs","units","stock","gst_pct","cost_price","price_a","price_b","price_c","price_d","price_e","price_f","status"];
  $defaults=[
    "PM"=>$all,
    "MANAGER"=>array_values(array_diff($all,["cost_price"])),
    "STAFF"=>array_values(array_diff($all,["cost_price"])),
    "CUSTOMER"=>["code","category","description","spec","units","stock","price_f","status"]
  ];
  $cfStmt=$pdo->query("SELECT setting_value FROM ".TBL_SET." WHERE setting_key='custom_fields'");
  $customDefs=json_decode((string)$cfStmt->fetchColumn(),true)?:[];
  $customKeys=array_values(array_filter(array_map(function($f){return is_array($f)?(string)($f["key"]??""):"";},$customDefs)));
  foreach($defaults as $role=>$fields) $defaults[$role]=array_values(array_unique(array_merge($fields,$customKeys)));
  $out=[];
  foreach($defaults as $role=>$fields) {
    $chosen=(isset($saved[$role])&&is_array($saved[$role]))?$saved[$role]:$fields;
    $out[$role]=array_values(array_intersect($chosen,array_merge($all,$customKeys)));
  }
  echo json_encode(["success"=>true,"data"=>$out]); break;

case "button_permissions":
  $pdo=getDB(); $stmt=$pdo->prepare("SELECT setting_value FROM ".TBL_SET." WHERE setting_key='button_permissions'"); $stmt->execute();
  $raw=$stmt->fetchColumn(); $saved=$raw?(json_decode($raw,true)?:[]):[];
  $buttons=["add","price_change","shipping","catalog","export","import","ecount","supply_plan"];
  $defaults=["PM"=>$buttons,"MANAGER"=>["add","price_change","shipping","catalog"],"STAFF"=>[],"CUSTOMER"=>[]];
  $out=[]; foreach($defaults as $role=>$vals){$chosen=isset($saved[$role])&&is_array($saved[$role])?$saved[$role]:$vals;$out[$role]=array_values(array_intersect($chosen,$buttons));}
  echo json_encode(["success"=>true,"data"=>$out]); break;

case "save_button_permissions":
  if(($_SESSION["kfood_role"]??"")!=="PM"){http_response_code(403);echo json_encode(["success"=>false,"error"=>"Only PM can change button permissions."]);break;}
  $pdo=getDB(); $buttons=["add","price_change","shipping","catalog","export","import","ecount","supply_plan"]; $input=$body["permissions"]??[]; $clean=[];
  foreach(["PM","MANAGER","STAFF","CUSTOMER"] as $role){$vals=$input[$role]??[];$clean[$role]=array_values(array_intersect(is_array($vals)?$vals:[],$buttons));}
  $clean["PM"]=$buttons;
  $pdo->prepare("INSERT INTO ".TBL_SET." (setting_key,setting_value) VALUES ('button_permissions',:v) ON DUPLICATE KEY UPDATE setting_value=VALUES(setting_value)")->execute([":v"=>json_encode($clean)]);
  echo json_encode(["success"=>true,"data"=>$clean]); break;

case "save_role_visibility":
  if(($_SESSION["kfood_role"]??"")!=="PM") { http_response_code(403); echo json_encode(["success"=>false,"error"=>"Only PM can change field visibility."]); break; }
  $views=$body["views"]??[]; if(!is_array($views)){echo json_encode(["success"=>false,"error"=>"Invalid visibility settings"]);break;}
  $pdo=getDB();
  $allowed=["code","category","manufacturer","description","spec","supplier","india_hs","units","stock","gst_pct","cost_price","price_a","price_b","price_c","price_d","price_e","price_f","status"];
  $cfStmt=$pdo->query("SELECT setting_value FROM ".TBL_SET." WHERE setting_key='custom_fields'");
  $customDefs=json_decode((string)$cfStmt->fetchColumn(),true)?:[];
  foreach($customDefs as $f) if(is_array($f)&&!empty($f["key"])) $allowed[]=(string)$f["key"];
  $clean=[];
  foreach(["PM","MANAGER","STAFF","CUSTOMER"] as $role){$vals=$views[$role]??[];$clean[$role]=array_values(array_intersect(is_array($vals)?$vals:[],$allowed));}
  // PM must always retain full visibility and cannot hide the identity fields.
  $clean["PM"]=$allowed;
  $pdo->prepare("INSERT INTO ".TBL_SET." (setting_key,setting_value) VALUES ('role_visibility',:v) ON DUPLICATE KEY UPDATE setting_value=VALUES(setting_value)")
    ->execute([":v"=>json_encode($clean)]);
  echo json_encode(["success"=>true,"data"=>$clean]); break;

case "ecount_push_products":
  // This is deliberately PM-only on the server as well as in the UI.
  if(($_SESSION["kfood_role"] ?? "") !== "PM") {
    http_response_code(403);
    echo json_encode(["success"=>false,"error"=>"PM approval is required to push website data to ECOUNT."]);
    break;
  }
  if(!$co || !$ak) { echo json_encode(["success"=>false,"error"=>"Company code and API key are required."]); break; }
  $pdo = getDB();
  $login = ecountLogin($co,$uid,$ak,$zone);
  if(!$login["success"]) { echo json_encode(["success"=>false,"error"=>"ECOUNT login failed: ".$login["error"]]); break; }

  // Take a fresh ECOUNT snapshot immediately before writing. This is the
  // duplicate-safety check; no local item is sent if its code already exists.
  $existingResult = ecountCall($zone, "/InventoryBasic/GetBasicProductsList", [
    "SESSION_ID"=>$login["session"], "PROD_CD"=>"", "COMMA_FLAG"=>"N",
    "PROD_TYPE"=>"", "FROM_PROD_CD"=>"", "TO_PROD_CD"=>""
  ]);
  $existingItems = ecountRows($existingResult);
  if($existingItems===null) {
    echo json_encode(["success"=>false,"error"=>"Could not compare with ECOUNT. Nothing was pushed."]); break;
  }
  $ecountCodes=[];
  foreach($existingItems as $item) {
    $existingCode=trim((string)ecountValue($item,["PROD_CD","ITEM_CODE"]));
    if($existingCode!="") $ecountCodes[strtoupper($existingCode)]=true;
  }

  $local = $pdo->query("SELECT * FROM ".TBL." WHERE (_deleted IS NULL OR _deleted=0) AND (ecount_deleted IS NULL OR ecount_deleted=0) ORDER BY id ASC")->fetchAll();
  $candidates=[]; $skippedExisting=0;
  foreach($local as $p) {
    $code=trim((string)($p["code"]??""));
    if($code==="") continue;
    // Items already confirmed in ECOUNT are never rewritten by this action.
    if(isset($ecountCodes[strtoupper($code)]) || (($p["ecount_last_seen"]??null)!==null && ($p["sync_status"]??"")!=="pending_push")) {
      $skippedExisting++; continue;
    }
    $candidates[]=$p;
  }

  $added=0; $failed=0; $errors=[];
  foreach(array_chunk($candidates,100) as $batch) {
    $list=[];
    foreach($batch as $p) {
      $list[]=["BulkDatas"=>[
        "PROD_CD"=>$p["code"], "PROD_DES"=>$p["description"]??"",
        "SIZE_DES"=>$p["spec"]??"", "UNIT"=>$p["units"]??"",
        "OUT_PRICE1"=>$p["price_a"]??0, "OUT_PRICE2"=>$p["price_b"]??0,
        "OUT_PRICE3"=>$p["price_c"]??0, "OUT_PRICE4"=>$p["price_d"]??0,
        "OUT_PRICE5"=>$p["price_e"]??0, "OUT_PRICE6"=>$p["price_f"]??0
      ]];
    }
    // ECOUNT's item-master input endpoint. Existing codes are excluded above.
    $res=ecountCall($zone,"/InventoryBasic/SaveBasicProduct",["SESSION_ID"=>$login["session"],"ProductList"=>$list]);
    $data=$res["Data"]??[];
    $status=(string)($res["Status"]??"");
    $hasError=!empty($res["Error"]) || !empty($res["error"]) || ($status!=="" && $status!=="200");
    $successCount=(int)($data["SuccessCnt"]??$data["SUCCESS_CNT"]??0);
    $failCount=(int)($data["FailCnt"]??$data["FAIL_CNT"]??0);
    if($hasError || $failCount>0 || ($successCount===0 && count($batch)>0)) {
      $failed+=count($batch);
      $errors[]=ecountSafeMessage(substr((string)($res["Message"]??json_encode($res,JSON_UNESCAPED_UNICODE)),0,400));
      continue;
    }
    foreach($batch as $p) {
      $pdo->prepare("UPDATE ".TBL." SET sync_status='synced',ecount_deleted=0,ecount_last_seen=CURRENT_TIMESTAMP,sync_error=NULL,updated_at=CURRENT_TIMESTAMP WHERE id=:id")
          ->execute([":id"=>$p["id"]]);
      $added++;
    }
  }
  echo json_encode(["success"=>$failed===0,"message"=>$added?"New website products pushed to ECOUNT.":"No new products to push.","pushed"=>$added,"skipped_existing"=>$skippedExisting,"failed"=>$failed,"errors"=>$errors]);
  break;

case "custom_fields":
  $pdo = getDB();
  $stmt = $pdo->prepare("SELECT setting_value FROM ".TBL_SET." WHERE setting_key='custom_fields'");
  $stmt->execute();
  $value = $stmt->fetchColumn();
  $fields = $value ? (json_decode($value, true) ?: []) : [];
  echo json_encode(["success"=>true,"data"=>is_array($fields)?$fields:[]]);
  break;

case "save_custom_fields":
  $pdo = getDB();
  $fields = $body["fields"] ?? [];
  if(!is_array($fields)) { echo json_encode(["success"=>false,"error"=>"Invalid fields"]); break; }
  $clean = [];
  foreach($fields as $field) {
    if(!is_array($field)) continue;
    $key = preg_replace('/[^a-zA-Z0-9_]/', '_', trim((string)($field["key"] ?? "")));
    $label = trim((string)($field["label"] ?? ""));
    if(!$key || !$label || in_array($key,["id","code","category","description","spec","units","stock","gst_pct","cost_price","price_a","price_b","price_c","price_d","price_e","price_f","status"],true)) continue;
    $clean[] = ["key"=>substr($key,0,50),"label"=>substr($label,0,100),"type"=>in_array(($field["type"]??"text"),["number","date","text"],true)?$field["type"]:"text"];
  }
  $pdo->prepare("INSERT INTO ".TBL_SET." (setting_key,setting_value) VALUES ('custom_fields',:v) ON DUPLICATE KEY UPDATE setting_value=VALUES(setting_value)")
      ->execute([":v"=>json_encode($clean,JSON_UNESCAPED_UNICODE)]);
  echo json_encode(["success"=>true,"data"=>$clean]);
  break;

case "ecount_zone":
  if(!$co) { echo json_encode(["success"=>false,"error"=>"Company code is required"]); break; }
  $zoneJson = json_encode(["COM_CODE"=>$co]);
  $ch = curl_init("https://sboapi.ecount.com/OAPI/V2/Zone");
  curl_setopt_array($ch, [CURLOPT_RETURNTRANSFER=>true, CURLOPT_TIMEOUT=>30,
    CURLOPT_POST=>true, CURLOPT_POSTFIELDS=>$zoneJson,
    CURLOPT_HTTPHEADER=>["Accept: application/json","Content-Type: application/json"]]);
  $zoneRaw = curl_exec($ch); $zoneErr = curl_error($ch); $zoneHttp = curl_getinfo($ch, CURLINFO_HTTP_CODE); curl_close($ch);
  if($zoneErr) { echo json_encode(["success"=>false,"error"=>$zoneErr]); break; }
  $zoneResult = json_decode($zoneRaw, true) ?: [];
  $foundZone = $zoneResult["Data"]["ZONE"] ?? $zoneResult["Data"]["Zone"] ?? $zoneResult["ZONE"] ?? "";
  if($foundZone) echo json_encode(["success"=>true,"zone"=>strtoupper(trim($foundZone)),"message"=>"ECOUNT Zone found"]);
  else echo json_encode(["success"=>false,"error"=>$zoneResult["Message"] ?? "Zone not found","http_code"=>$zoneHttp]);
  break;

// ============================================================
// K-Food DB 기본 액션
// ============================================================

case "ping":
  echo json_encode(["success"=>true,"time"=>date("Y-m-d H:i:s"),"db"=>DB_NAME]);
  break;

case "products":
  $pdo  = getDB();
  $stmt = $pdo->query("SELECT * FROM ".TBL." WHERE (_deleted IS NULL OR _deleted=0) AND (ecount_deleted IS NULL OR ecount_deleted=0) ORDER BY code ASC, id ASC");
  $rows = $stmt->fetchAll();
  foreach($rows as &$r) {
    if(!empty($r["custom_data"])) {
      $extra = json_decode($r["custom_data"], true) ?? [];
      unset($r["custom_data"]);
      $r = array_merge($r, $extra);
    } else { unset($r["custom_data"]); }
  }
  echo json_encode(["success"=>true,"data"=>$rows]);
  break;

case "save_products":
  $pdo      = getDB();
  $products = $body["products"] ?? [];
  $count    = 0;
  $stdKeys  = ["id","code","category","manufacturer","description","spec","supplier","india_hs","units","stock",
               "cost_price","price_a","price_b","price_c","price_d","price_e","price_f",
               "gst_pct","status","image_url","_deleted","_pendingEdit","_pendingDelete"];
  foreach($products as $p) {
    $custom = [];
    foreach($p as $k=>$v) { if(!in_array($k,$stdKeys)) $custom[$k]=$v; }
    $customJson = empty($custom) ? null : json_encode($custom, JSON_UNESCAPED_UNICODE);
    $pdo->prepare("INSERT INTO ".TBL."
      (id,code,manufacturer,description,spec,supplier,india_hs,units,stock,
       cost_price,price_a,price_b,price_c,price_d,price_e,price_f,gst_pct,status,image_url,custom_data)
      VALUES(:id,:co,:mf,:de,:sp,:su,:hs,:un,:st,:cp,:pa,:pb,:pc,:pd,:pe,:pf,:gs,:st2,:img,:cust)
      ON DUPLICATE KEY UPDATE
        code=VALUES(code),manufacturer=VALUES(manufacturer),description=VALUES(description),
        spec=VALUES(spec),supplier=VALUES(supplier),india_hs=VALUES(india_hs),
        units=VALUES(units),stock=VALUES(stock),cost_price=VALUES(cost_price),
        price_a=VALUES(price_a),price_b=VALUES(price_b),price_c=VALUES(price_c),
        price_d=VALUES(price_d),price_e=VALUES(price_e),price_f=VALUES(price_f),
        gst_pct=VALUES(gst_pct),status=VALUES(status),image_url=VALUES(image_url),
        custom_data=VALUES(custom_data),updated_at=CURRENT_TIMESTAMP")
    ->execute([
      ":id"=>$p["id"]??null,      ":co"=>$p["code"]??"",
      ":mf"=>$p["manufacturer"]??"", ":de"=>$p["description"]??"",
      ":sp"=>$p["spec"]??"",      ":su"=>$p["supplier"]??"",
      ":hs"=>$p["india_hs"]??"",  ":un"=>$p["units"]??"",
      ":st"=>$p["stock"]??"",     ":cp"=>$p["cost_price"]??0,
      ":pa"=>$p["price_a"]??0,    ":pb"=>$p["price_b"]??0,
      ":pc"=>$p["price_c"]??0,    ":pd"=>$p["price_d"]??0,
      ":pe"=>$p["price_e"]??0,    ":pf"=>$p["price_f"]??0,
      ":gs"=>$p["gst_pct"]??0,    ":st2"=>$p["status"]??"active",
      ":img"=>$p["image_url"]??"",":cust"=>$customJson
    ]);
    $count++;
  }
  echo json_encode(["success"=>true,"saved"=>$count]);
  break;

case "delete_product":
  $pdo = getDB();
  $id  = $body["id"] ?? null;
  if(!$id) { echo json_encode(["success"=>false,"error"=>"ID 없음"]); break; }
  $pdo->prepare("UPDATE ".TBL." SET _deleted=1 WHERE id=:id")->execute([":id"=>$id]);
  echo json_encode(["success"=>true]);
  break;

case "verify_pin":
  $pdo  = getDB();
  $pin  = $body["pin"] ?? "";
  $stmt = $pdo->prepare("SELECT setting_key,setting_value FROM ".TBL_SET." WHERE setting_key LIKE 'pin_%'");
  $stmt->execute();
  foreach($stmt->fetchAll() as $row) {
    if($row["setting_value"]===$pin) {
      $role = str_replace("pin_","",$row["setting_key"]);
      session_regenerate_id(true);
      $_SESSION["kfood_role"] = $role;
      echo json_encode(["success"=>true,"role"=>$role]);
      exit;
    }
  }
  echo json_encode(["success"=>false,"error"=>"PIN이 올바르지 않습니다"]);
  break;

// ============================================================
// ecount 연동 액션
// ============================================================

// 연결 테스트
// CSV imports for ECOUNT reports that are not exposed as output APIs.
case "ecount_push_customers":
  echo json_encode(["success"=>false,"read_only"=>true,"error"=>"Read-only mode: this website cannot write customer data to ECOUNT."]); break;
  /* Deliberately unreachable legacy write implementation retained below. */
  $pdo=getDB(); $r=ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]){echo json_encode(["success"=>false,"error"=>"ECOUNT login failed: ".$r["error"]]);break;}
  $rows=$pdo->query("SELECT * FROM ".TBL_CUST." ORDER BY id ASC")->fetchAll(); $success=0; $failed=0; $errors=[];
  foreach(array_chunk($rows,100) as $batch){
    $list=[]; foreach($batch as $c){$list[]=["BulkDatas"=>[
      "BUSINESS_NO"=>$c["cust_cd"],"CUST_NAME"=>$c["cust_nm"],"BOSS_NAME"=>$c["contact"],
      "TEL"=>$c["phone"],"EMAIL"=>$c["email"],"ADDR"=>$c["address"],"REMARKS"=>$c["memo"]
    ]];}
    $res=ecountCall($zone,"/AccountBasic/SaveBasicCust",["SESSION_ID"=>$r["session"],"CustList"=>$list]);
    $data=$res["Data"]??[]; $success+=(int)($data["SuccessCnt"]??0); $failed+=(int)($data["FailCnt"]??0);
    if(($res["Status"]??"")!=="200" && empty($data["SuccessCnt"])) $errors[]=substr((string)($res["Message"]??json_encode($res)),0,300);
  }
  echo json_encode(["success"=>empty($errors),"message"=>"Customer registration sent to ECOUNT","total"=>count($rows),"success_count"=>$success,"failed_count"=>$failed,"errors"=>$errors]); break;

case "ecount_push_sales":
  echo json_encode(["success"=>false,"read_only"=>true,"error"=>"Read-only mode: this website cannot write sales data to ECOUNT."]); break;
  /* Deliberately unreachable legacy write implementation retained below. */
  $pdo=getDB(); $r=ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]){echo json_encode(["success"=>false,"error"=>"ECOUNT login failed: ".$r["error"]]);break;}
  $rows=$pdo->query("SELECT * FROM ".TBL_SALE." ORDER BY id ASC")->fetchAll(); $success=0; $failed=0; $errors=[];
  foreach(array_chunk($rows,100) as $batch){
    $list=[]; foreach($batch as $s){$list[]=["BulkDatas"=>[
      "IO_DATE"=>str_replace("-","",$s["sale_dt"]),"CUST"=>$s["cust_cd"],"CUST_DES"=>$s["cust_nm"],
      "PROD_CD"=>$s["prod_cd"],"PROD_DES"=>$s["prod_nm"],"QTY"=>$s["qty"],"PRICE"=>$s["unit_price"],
      "SUPPLY_AMT"=>$s["supply_amt"],"VAT_AMT"=>$s["tax_amt"]
    ]];}
    $res=ecountCall($zone,"/Sale/SaveSale",["SESSION_ID"=>$r["session"],"SaleList"=>$list]);
    $data=$res["Data"]??[]; $success+=(int)($data["SuccessCnt"]??0); $failed+=(int)($data["FailCnt"]??0);
    if(($res["Status"]??"")!=="200" && empty($data["SuccessCnt"])) $errors[]=substr((string)($res["Message"]??json_encode($res)),0,300);
  }
  echo json_encode(["success"=>empty($errors),"message"=>"Sales input sent to ECOUNT","total"=>count($rows),"success_count"=>$success,"failed_count"=>$failed,"errors"=>$errors]); break;

case "import_customers_csv":
  $pdo = getDB(); $rows = $body["rows"] ?? []; $imported = 0;
  foreach($rows as $c) {
    $cd = trim((string)($c["cust_cd"] ?? $c["customer_code"] ?? $c["code"] ?? ""));
    if(!$cd) continue;
    $pdo->prepare("INSERT INTO ".TBL_CUST." (cust_cd,cust_nm,category,contact,email,phone,address,grade,price_tier,memo,ecount_data)
      VALUES(:cd,:nm,:cat,:cont,:em,:ph,:addr,:gr,:tier,:memo,:raw)
      ON DUPLICATE KEY UPDATE cust_nm=VALUES(cust_nm),category=VALUES(category),contact=VALUES(contact),email=VALUES(email),phone=VALUES(phone),address=VALUES(address),grade=VALUES(grade),price_tier=VALUES(price_tier),memo=VALUES(memo),ecount_data=VALUES(ecount_data),updated_at=CURRENT_TIMESTAMP")
      ->execute([":cd"=>$cd,":nm"=>$c["cust_nm"]??$c["customer_name"]??$c["name"]??"",":cat"=>$c["category"]??$c["cust_class"]??"",":cont"=>$c["contact"]??$c["contact_name"]??"",":em"=>$c["email"]??"",":ph"=>$c["phone"]??$c["tel"]??"",":addr"=>$c["address"]??"",":gr"=>$c["grade"]??"GRADE_C",":tier"=>strtolower($c["price_tier"]??$c["tier"]??"c"),":memo"=>$c["memo"]??"",":raw"=>json_encode($c,JSON_UNESCAPED_UNICODE)]);
    $imported++;
  }
  echo json_encode(["success"=>true,"imported"=>$imported,"message"=>"Customer CSV import complete"]); break;

case "import_prices_csv":
  $pdo = getDB(); $rows = $body["rows"] ?? []; $imported = 0;
  foreach($rows as $p) {
    $code = trim((string)($p["prod_cd"] ?? $p["product_code"] ?? $p["code"] ?? ""));
    if(!$code) continue;
    $tierValue = $p["price_tier"] ?? $p["tier"] ?? $p["grade"] ?? "";
    $customerCode = $p["cust_cd"] ?? $p["customer_code"] ?? "";
    if($tierValue==="" && $customerCode) {
      $customer = $pdo->prepare("SELECT price_tier FROM ".TBL_CUST." WHERE cust_cd=:code LIMIT 1");
      $customer->execute([":code"=>$customerCode]); $tierValue = $customer->fetchColumn() ?: "c";
    }
    $tier = strtolower(trim((string)($tierValue ?: "c")));
    $tier = preg_replace('/[^a-f]/', '', $tier); $tier = $tier[0] ?? "c";
    $col = "price_".$tier; $price = (float)($p["price"] ?? $p["unit_price"] ?? $p["amount"] ?? 0);
    $pdo->prepare("UPDATE ".TBL." SET $col=:price WHERE code=:code")->execute([":price"=>$price,":code"=>$code]); $imported++;
  }
  echo json_encode(["success"=>true,"imported"=>$imported,"message"=>"Price CSV import complete"]); break;

case "import_sales_csv":
  $pdo = getDB(); $rows = $body["rows"] ?? []; $imported = 0; $skipped = 0; $seen = [];
  foreach($rows as $s) {
    $code = trim((string)($s["prod_cd"] ?? $s["product_code"] ?? $s["item_code"] ?? $s["code"] ?? ""));
    $digits = preg_replace('/[^0-9]/', '', (string)($s["sale_dt"] ?? $s["date"] ?? $s["slip_date"] ?? ""));
    $date = strlen($digits)===8 ? substr($digits,0,4)."-".substr($digits,4,2)."-".substr($digits,6,2) : "";
    if(!$code || !$date) { $skipped++; continue; }
    // Prevent the same exported CSV from being imported repeatedly.
    $raw = json_encode($s, JSON_UNESCAPED_UNICODE);
    $fingerprint = hash('sha256', $raw);
    if(isset($seen[$fingerprint])) { $skipped++; continue; }
    $seen[$fingerprint] = true;
    $exists = $pdo->prepare("SELECT id FROM ".TBL_SALE." WHERE ecount_data=:raw LIMIT 1");
    $exists->execute([":raw"=>$raw]);
    if($exists->fetchColumn()) { $skipped++; continue; }
    $qty=(float)($s["qty"]??$s["quantity"]??0); $unit=(float)($s["unit_price"]??$s["price"]??$s["up"]??0); $supply=(float)($s["supply_amt"]??$s["supply"]??$s["amount"]??($qty*$unit)); $tax=(float)($s["tax_amt"]??$s["tax"]??$s["gst_amt"]??0); $total=(float)($s["total_amt"]??$s["total"]??($supply+$tax));
    $pdo->prepare("INSERT INTO ".TBL_SALE." (sale_dt,cust_cd,cust_nm,prod_cd,prod_nm,qty,unit_price,supply_amt,tax_amt,total_amt,ecount_data) VALUES(:dt,:ccd,:cnm,:pcd,:pnm,:qty,:unit,:supply,:tax,:total,:raw)")
      ->execute([":dt"=>$date,":ccd"=>$s["cust_cd"]??$s["customer_code"]??"",":cnm"=>$s["cust_nm"]??$s["customer_name"]??$s["customer"]??"",":pcd"=>$code,":pnm"=>$s["prod_nm"]??$s["product_name"]??$s["item_name"]??$s["item_name_size"]??"",":qty"=>$qty,":unit"=>$unit,":supply"=>$supply,":tax"=>$tax,":total"=>$total,":raw"=>$raw]); $imported++;
  }
  echo json_encode(["success"=>true,"imported"=>$imported,"skipped"=>$skipped,"message"=>"Sales CSV import complete"]); break;

case "ecount_test":
  if(!$co||!$ak) { echo json_encode(["success"=>false,"error"=>"회사코드와 API키를 입력하세요"]); break; }
  // Respect the environment selected by the user (test or live).
  $r = ecountLogin($co, $uid, $ak, $zone, null);
  if($r["success"]) {
    echo json_encode(["success"=>true,"message"=>"✅ ecount 연결 성공! (회사: $co / Zone: $zone)"]);
  } else {
    echo json_encode(["success"=>false,"error"=>"연결 실패: ".$r["error"],"tip"=>"회사코드·API키·Zone을 확인하세요"]);
  }
  break;

// 품목 마스터 동기화
case "ecount_sync_products":
  $pdo = getDB();
  $r   = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"로그인 실패: ".$r["error"]]); break; }
  $session = $r["session"];
  $syncRun = date("Y-m-d H:i:s");

  $result = ecountCall($zone, "/InventoryBasic/GetBasicProductsList", [
    "SESSION_ID"    => $session,
    "PROD_CD"       => "",
    "COMMA_FLAG"    => "N",
    "PROD_TYPE"     => "",
    "FROM_PROD_CD"  => "",
    "TO_PROD_CD"    => ""
  ]);

  $items = ecountRows($result);
  if($items===null) {
    echo json_encode(["success"=>false,"error"=>"품목 조회 실패: ".($result["Message"]??"응답 없음")]);
    break;
  }

  $added   = 0;
  $updated = 0;

  foreach($items as $item) {
    $code = trim((string)ecountValue($item, ["PROD_CD","ITEM_CODE"]));
    if(!$code) continue;
    $name  = trim((string)ecountValue($item, ["PROD_DES","PROD_NM","ITEM_NAME"]));
    $spec  = trim((string)ecountValue($item, ["SIZE_DES","SIZE_REMARKS","SPEC"]));
    $unit  = trim((string)ecountValue($item, ["UNIT","UNIT_DES"]));
    $price = (float)ecountValue($item, ["OUT_PRICE6","SALE_PRICE"], 0);

    $stmt = $pdo->prepare("SELECT id FROM ".TBL." WHERE code=:code LIMIT 1");
    $stmt->execute([":code"=>$code]);
    if($stmt->fetch()) {
      $pdo->prepare("UPDATE ".TBL." SET description=:nm,spec=:sp,units=:un,price_f=:pf,sync_status='synced',ecount_deleted=0,ecount_last_seen=:seen,sync_error=NULL,updated_at=CURRENT_TIMESTAMP WHERE code=:co")
          ->execute([":nm"=>$name,":sp"=>$spec,":un"=>$unit,":pf"=>$price,":co"=>$code,":seen"=>$syncRun]);
      $updated++;
    } else {
      $pdo->prepare("INSERT INTO ".TBL."(code,description,spec,units,price_f,gst_pct,status,sync_status,ecount_last_seen)VALUES(:co,:nm,:sp,:un,:pf,0.05,'active','synced',:seen)")
          ->execute([":co"=>$code,":nm"=>$name,":sp"=>$spec,":un"=>$unit,":pf"=>$price,":seen"=>$syncRun]);
      $added++;
    }
  }
  // Archive only records previously confirmed as ECOUNT-managed. Website-only
  // records remain pending and are never recreated in ECOUNT automatically.
  $archive = $pdo->prepare("UPDATE ".TBL." SET ecount_deleted=1,sync_status='archived_ecount',sync_error='Missing from latest ECOUNT item snapshot',updated_at=CURRENT_TIMESTAMP WHERE ecount_last_seen IS NOT NULL AND ecount_last_seen < :run AND ecount_deleted=0 AND (_deleted IS NULL OR _deleted=0) AND (sync_status IS NULL OR sync_status<>'pending_push')");
  $archive->execute([":run"=>$syncRun]);
  echo json_encode(["success"=>true,"message"=>"품목 동기화 완료","total"=>count($items),"added"=>$added,"updated"=>$updated,"archived"=>$archive->rowCount()]);
  break;

// 재고 현황 동기화
case "ecount_sync_stock":
  $pdo = getDB();
  $r   = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"로그인 실패: ".$r["error"]]); break; }

  $result = ecountCall($zone, "/InventoryBalance/GetListInventoryBalanceStatusByLocation", [
    "SESSION_ID"  => $r["session"],
    "BASE_DATE"   => date("Ymd"),
    "WH_CD"       => "",
    "PROD_CD"     => "",
    "ZERO_FLAG"   => "N",
    "BAL_FLAG"    => "N",
    "DEL_GUBUN"   => "N",
    "DEL_LOCATION_YN" => "N"
  ]);

  $items = ecountRows($result);
  if($items===null) {
    echo json_encode(["success"=>false,"error"=>"재고 조회 실패: ".($result["Message"]??"응답 없음")]);
    break;
  }

  // The warehouse endpoint returns one row per warehouse. The product table
  // has one stock value, so store the total quantity across all warehouses.
  $stockByCode = [];
  foreach($items as $item) {
    $code = trim((string)ecountValue($item, ["PROD_CD","ITEM_CODE"]));
    if(!$code) continue;
    $qty  = (float)ecountValue($item, ["BAL_QTY","QTY","STOCK_QTY"], 0);
    $stockByCode[$code] = ($stockByCode[$code] ?? 0) + $qty;
  }
  $synced = 0;
  foreach($stockByCode as $code=>$qty) {
    $pdo->prepare("UPDATE ".TBL." SET stock=:st WHERE code=:co")
        ->execute([":st"=>$qty,":co"=>$code]);
    $synced++;
  }
  echo json_encode(["success"=>true,"message"=>"재고 동기화 완료 (".date("Y-m-d")." 기준)","synced"=>$synced]);
  break;

// 고객 정보 동기화
case "ecount_sync_customers":
  $pdo = getDB();
  $r   = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"로그인 실패: ".$r["error"]]); break; }

  // Customer lookup is permission-controlled in ECOUNT. Keep aliases because
  // the lookup route name differs between ECOUNT API document revisions.
  $result = ecountCallFirst($zone, [
    "/AccountBasic/GetBasicCustList",
    "/AccountBasic/GetBasicCustomerList",
    "/Customer/GetCustomerList",
    "/Customer/GetBasicCustList"
  ], [
    "COM_CODE"    => $co,
    "SESSION_ID"  => $r["session"],
    "CUST_CD"     => "",
    "CUST_NM"     => "",
    "USE_YN"      => "Y"
  ]);

  $items = ecountRows($result);
  if($items===null) {
    $hint = ((int)($result["_http_code"] ?? 0)===404)
      ? "ECOUNT customer lookup endpoint is not enabled/available for this API account. Confirm the lookup API in the ECOUNT API test page."
      : "권한을 확인하세요: Self-Customizing > User Management > User Registration List; 메뉴가 안 보이면 Function Settings > [Common] Tab > [Menu Tree Settings]에서 활성화하세요.";
    echo json_encode(["success"=>false,"error"=>"고객 조회 실패: ".ecountSafeMessage($result["Message"]??"응답 없음")." ".$hint,"endpoint"=>$result["_endpoint"]??null]);
    break;
  }

  $synced = 0;
  foreach($items as $c) {
    $cd = trim($c["CUST_CD"] ?? "");
    if(!$cd) continue;
    $pdo->prepare("INSERT INTO ".TBL_CUST."
      (cust_cd,cust_nm,category,contact,email,phone,address,ecount_data)
      VALUES(:cd,:nm,:cat,:cont,:em,:ph,:addr,:raw)
      ON DUPLICATE KEY UPDATE
        cust_nm=VALUES(cust_nm),category=VALUES(category),
        contact=VALUES(contact),email=VALUES(email),
        phone=VALUES(phone),address=VALUES(address),
        ecount_data=VALUES(ecount_data),updated_at=CURRENT_TIMESTAMP")
    ->execute([
      ":cd"  => $cd,
      ":nm"  => $c["CUST_NM"] ?? "",
      ":cat" => $c["CLASS_CD"] ?? $c["CUST_CLASS"]??"",
      ":cont"=> $c["CUST_IN_CHARGE"] ?? "",
      ":em"  => $c["EMAIL"] ?? "",
      ":ph"  => $c["TEL"] ?? $c["HP"]??"",
      ":addr"=> trim(($c["ADDR"]??"")." ".($c["ADDR2"]??"")),
      ":raw" => json_encode($c, JSON_UNESCAPED_UNICODE)
    ]);
    $synced++;
  }
  echo json_encode(["success"=>true,"message"=>"고객 동기화 완료","synced"=>$synced]);
  break;

// 고객별 단가 동기화
case "ecount_sync_prices":
  // ECOUNT Item Inquiry returns OUT_PRICE1..OUT_PRICE10; map A-F to our product prices.
  $pdo = getDB();
  $r = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"ECOUNT login failed: ".$r["error"]]); break; }
  $result = ecountCall($zone, "/InventoryBasic/GetBasicProductsList", [
    "SESSION_ID"=>$r["session"], "PROD_CD"=>"", "COMMA_FLAG"=>"N", "PROD_TYPE"=>"",
    "FROM_PROD_CD"=>"", "TO_PROD_CD"=>""
  ]);
  $items = ecountRows($result);
  if($items===null) { echo json_encode(["success"=>false,"error"=>"Price sync failed: ".($result["Message"]??"No response")]); break; }
  $synced=0; $matched=0;
  foreach($items as $pr) {
    $code=trim((string)ecountValue($pr,["PROD_CD","ITEM_CODE"])); if(!$code) continue;
    $fields=[]; $params=[":code"=>$code];
    foreach(["a"=>"OUT_PRICE1","b"=>"OUT_PRICE2","c"=>"OUT_PRICE3","d"=>"OUT_PRICE4","e"=>"OUT_PRICE5","f"=>"OUT_PRICE6"] as $tier=>$field) {
      $value=ecountValue($pr,[$field],null);
      // Blank/missing ECOUNT fields mean “not configured”; preserve the
      // existing local value instead of destroying it with zero.
      if($value!==null && $value!=="") { $fields[]="price_{$tier}=:p_{$tier}"; $params[":p_{$tier}"]=(float)$value; }
    }
    if(!$fields) continue;
    $stmt=$pdo->prepare("UPDATE ".TBL." SET ".implode(",",$fields)." WHERE code=:code");
    $stmt->execute($params);
    if($stmt->rowCount()>0) $matched++;
    $synced++;
  }
  echo json_encode(["success"=>true,"message"=>"Price A-F synchronization complete (fetched ".count($items).", matched ".$matched.")","synced"=>$synced,"fetched"=>count($items),"matched"=>$matched]); break;
  /* Legacy customer-price route retained below for reference. */
  echo json_encode(["success"=>false,"unsupported"=>true,
    "error"=>"Current ECOUNT Open API does not provide a customer-specific unit-price output API. Maintain Price A-F in this app or import a price file."]);
  break;
  /* Kept below for reference if ECOUNT enables this output API in future. */
  $pdo = getDB();
  $r   = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"로그인 실패: ".$r["error"]]); break; }

  $result = ecountCall($zone, "/Sale/GetUnitPriceList", [
    "COM_CODE"    => $co,
    "SESSION_ID"  => $r["session"],
    "CUST_CD"     => "",
    "PROD_CD"     => ""
  ]);

  $items = ecountRows($result);
  if($items===null) {
    echo json_encode(["success"=>false,"error"=>"단가 조회 실패: ".($result["Message"]??"응답 없음")]);
    break;
  }

  $tierMap = $body["tier_map"] ?? [
    "A"=>"price_a","B"=>"price_b","C"=>"price_c",
    "D"=>"price_d","E"=>"price_e","F"=>"price_f"
  ];
  $allowed = ["price_a","price_b","price_c","price_d","price_e","price_f"];
  $synced  = 0;

  foreach($items as $pr) {
    $code  = trim($pr["PROD_CD"] ?? "");
    $grade = strtoupper(trim($pr["CUST_CLASS"] ?? $pr["PRICE_TYPE"] ?? "A"));
    $price = floatval($pr["PRICE"] ?? $pr["UNIT_PRICE"] ?? 0);
    $col   = $tierMap[$grade] ?? "price_c";
    if(!$code || !in_array($col,$allowed)) continue;
    $pdo->prepare("UPDATE ".TBL." SET $col=:p WHERE code=:c")
        ->execute([":p"=>$price,":c"=>$code]);
    $synced++;
  }
  echo json_encode(["success"=>true,"message"=>"단가 동기화 완료","synced"=>$synced]);
  break;

// 매출 데이터 동기화
case "ecount_sync_sales":
  $pdo    = getDB();
  $r      = ecountLogin($co,$uid,$ak,$zone);
  if(!$r["success"]) { echo json_encode(["success"=>false,"error"=>"로그인 실패: ".$r["error"]]); break; }
  $startDt = $body["start_dt"] ?? date("Ym")."01";
  $endDt   = $body["end_dt"]   ?? date("Ymd");

  $result = ecountCallFirst($zone, [
    "/Sale/GetSaleList",
    "/Sale/GetSalesList",
    "/Sales/GetSaleList",
    "/Sale/GetSalesSlipList"
  ], [
    "COM_CODE"    => $co,
    "SESSION_ID"  => $r["session"],
    "START_DT"    => $startDt,
    "END_DT"      => $endDt,
    "CUST_CD"     => "",
    "PROD_CD"     => ""
  ]);

  $items = ecountRows($result);
  if($items===null) {
    $hint = ((int)($result["_http_code"] ?? 0)===404)
      ? "ECOUNT sales-slip lookup endpoint is not enabled/available for this API account. Confirm the lookup API in the ECOUNT API test page."
      : "Sales Slip I 권한을 확인하세요: Self-Customizing > User Management > User Registration List; 메뉴가 안 보이면 Function Settings > [Common] Tab > [Menu Tree Settings]에서 활성화하세요.";
    echo json_encode(["success"=>false,"error"=>"매출 조회 실패: ".ecountSafeMessage($result["Message"]??"응답 없음")." ".$hint,"endpoint"=>$result["_endpoint"]??null]);
    break;
  }

  $synced   = 0;
  $totalAmt = 0;
  foreach($items as $s) {
    $dt = $s["IO_DATE"] ?? $s["SLIP_DATE"] ?? date("Ymd");
    // YYYYMMDD → YYYY-MM-DD
    $saleDate = strlen($dt)===8 ? substr($dt,0,4)."-".substr($dt,4,2)."-".substr($dt,6,2) : date("Y-m-d");
    $amt = floatval($s["TOTAL_AMT"] ?? $s["AMT"] ?? 0);
    $pdo->prepare("INSERT INTO ".TBL_SALE."
      (sale_dt,cust_cd,cust_nm,prod_cd,prod_nm,qty,unit_price,supply_amt,tax_amt,total_amt,ecount_data)
      VALUES(:dt,:ccd,:cnm,:pcd,:pnm,:qty,:up,:sa,:ta,:tot,:raw)")
    ->execute([
      ":dt" =>$saleDate,
      ":ccd"=>$s["CUST_CD"]     ?? "",
      ":cnm"=>$s["CUST_NM"]     ?? "",
      ":pcd"=>$s["PROD_CD"]     ?? "",
      ":pnm"=>$s["PROD_NM"]     ?? "",
      ":qty"=>floatval($s["QTY"]??0),
      ":up" =>floatval($s["PRICE"]??$s["UNIT_PRICE"]??0),
      ":sa" =>floatval($s["SUPPLY_AMT"]??0),
      ":ta" =>floatval($s["TAX_AMT"]??0),
      ":tot"=>$amt,
      ":raw"=>json_encode($s, JSON_UNESCAPED_UNICODE)
    ]);
    $synced++;
    $totalAmt += $amt;
  }
  echo json_encode([
    "success"  => true,
    "message"  => "매출 동기화 완료 ($startDt ~ $endDt)",
    "synced"   => $synced,
    "total_amt"=> $totalAmt
  ]);
  break;

// 고객 목록 조회 (DB)
case "get_customers":
  $pdo = getDB();
  $stmt = $pdo->query("SELECT * FROM ".TBL_CUST." ORDER BY cust_nm ASC");
  echo json_encode(["success"=>true,"data"=>$stmt->fetchAll()]);
  break;

// 매출 요약 조회 (DB)
case "get_sales_summary":
  $pdo    = getDB();
  $period = $body["period"] ?? "month";
  $df = match($period) {
    "all"   => "1=1",
    "week"  => "sale_dt >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)",
    "year"  => "YEAR(sale_dt) = YEAR(CURDATE())",
    default => "YEAR(sale_dt)=YEAR(CURDATE()) AND MONTH(sale_dt)=MONTH(CURDATE())"
  };
  try {
    $sum  = $pdo->query("SELECT COUNT(*) total_rows,COUNT(DISTINCT cust_cd) customer_count,
      COUNT(DISTINCT prod_cd) product_count,COALESCE(SUM(qty),0) total_qty,
      COALESCE(SUM(total_amt),0) total_sales,COALESCE(SUM(tax_amt),0) total_tax
      FROM ".TBL_SALE." WHERE $df")->fetch();
    $prod = $pdo->query("SELECT prod_cd,prod_nm,SUM(qty) qty,SUM(total_amt) amt
      FROM ".TBL_SALE." WHERE $df GROUP BY prod_cd,prod_nm ORDER BY amt DESC LIMIT 10")->fetchAll();
    $cust = $pdo->query("SELECT cust_cd,cust_nm,SUM(qty) qty,SUM(total_amt) amt
      FROM ".TBL_SALE." WHERE $df GROUP BY cust_cd,cust_nm ORDER BY amt DESC LIMIT 10")->fetchAll();
    echo json_encode(["success"=>true,"summary"=>$sum,"top_products"=>$prod,"top_customers"=>$cust]);
  } catch(Exception $e) {
    echo json_encode(["success"=>false,"error"=>"매출 데이터가 없습니다. 먼저 동기화를 실행하세요."]);
  }
  break;

default:
  echo json_encode(["success"=>false,"error"=>"알 수 없는 액션: $action"]);
}
?>
