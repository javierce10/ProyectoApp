<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController; // Importamos tu controlador

// --- Rutas Públicas (Sin autenticación) ---

// Esta es la ruta que tu aplicación Flutter llamará: POST a /api/login
Route::post('/login', [AuthController::class, 'login']); 
Route::post('/register', [AuthController::class, 'register']); // <-- NUEVA RUTA DE REGISTRO
// --- Rutas Protegidas (Requieren autenticación) ---

// Esta ruta es la que venía por defecto.
Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});