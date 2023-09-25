<?php

header("Access-Control-Allow-Origin: *"); // Simple CORS handling

$PORT = 4002;

if ($_SERVER['REQUEST_METHOD'] === 'GET' && $_SERVER['REQUEST_URI'] === '/') {
    $apiData = file_get_contents('apiData.json');
    header('Content-Type: application/json');
    echo $apiData;
    exit;
}
?>

