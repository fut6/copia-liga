<?php
// procesar_login.php
session_start();
require 'conexion.php';

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = $_POST['email'];
    $password = $_POST['password'];

    // ACCESO TEMPORAL PARA DESARROLLO (Bypass)
    if ($email === 'admin@liga.com' && $password === 'admin123') {
        $_SESSION['admin_id'] = 1;
        $_SESSION['admin_nombre'] = 'Ing. Alberto De Jesus';
        header("Location: panel.php");
        exit;
    }

    // Aquí iría la lógica real contra la base de datos:
    $stmt = $pdo->prepare("SELECT * FROM usuarios WHERE email = :email");
    $stmt->execute(['email' => $email]);
    $user = $stmt->fetch();

    if ($user && password_verify($password, $user['password'])) {
        $_SESSION['admin_id'] = $user['id'];
        $_SESSION['admin_nombre'] = $user['nombre'];
        header("Location: panel.php");
        exit;
    } else {
        // Si falla, regresa al login con un error
        header("Location: login.php?error=1");
        exit;
    }
}
?>