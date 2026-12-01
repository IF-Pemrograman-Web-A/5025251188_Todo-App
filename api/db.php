<?php
$env = parse_ini_file(__DIR__ . "/../.env", false, INI_SCANNER_RAW);

if ($env === false) {
  http_response_code(500);
  echo json_encode(["error" => "File .env belum ada di server"]);
  exit;
}

if ($env['APP_DEBUG'] === "true") {
  ini_set("display_errors", "1");
} else {
  ini_set("display_errors", "0");
}

try {
  $pdo = new PDO("mysql:host=" . $env['DB_HOST'] . ";dbname=" . $env['DB_NAME'] . ";charset=utf8mb4", $env['DB_USER'], $env['DB_PASS']);
  $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
  $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch (PDOException $error) {
  http_response_code(500);

  $pesan = "Database tidak bisa dihubungi";
  if ($env['APP_DEBUG'] === "true") {
    $pesan = $error->getMessage();
  }

  echo json_encode(["error" => $pesan]);
  exit;
}
?>
