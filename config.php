<?php
$env = parse_ini_file(__DIR__ . "/.env", false, INI_SCANNER_RAW);

if ($env === false) {
  die("File .env belum ada. Salin .env.example menjadi .env lalu isi nilainya.");
}

if ($env['APP_DEBUG'] === "true") {
  ini_set("display_errors", "1");
} else {
  ini_set("display_errors", "0");
}

$filelog = "log.txt";
?>
