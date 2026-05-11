<?php
header('Content-Type: application/json');

$host = "localhost";
$username = "root";
$password = "";
$dbname = "portfolio_db";

$conn = new mysqli($host, $username, $password, $dbname);

if ($conn->connect_error) {
    echo json_encode(["error" => "فشل الاتصال بقاعدة البيانات"]);
    exit();
}

$data = [];

// جلب معلومات عني
$about_res = $conn->query("SELECT * FROM about LIMIT 1");
if ($about_res) $data['about'] = $about_res->fetch_assoc();

// جلب المهارات
$skills_res = $conn->query("SELECT * FROM skills");
if ($skills_res) {
    $data['skills'] = [];
    while($row = $skills_res->fetch_assoc()) {
        $data['skills'][] = $row;
    }
}

// جلب المشاريع
$projects_res = $conn->query("SELECT * FROM projects");
if ($projects_res) {
    $data['projects'] = [];
    while($row = $projects_res->fetch_assoc()) {
        $data['projects'][] = $row;
    }
}

// إرجاع البيانات بصيغة JSON
echo json_encode($data);

$conn->close();
?>
