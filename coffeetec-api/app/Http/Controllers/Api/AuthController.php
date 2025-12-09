<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\User;

class AuthController extends Controller
{
    // FUNCIÓN DE LOGIN
    public function login(Request $request)
    {
        // 1. Validar la solicitud (solo email y password son requeridos para login)
        $request->validate([
            'email' => 'required|string|email',
            'password' => 'required|string',
        ]);

        // 2. Intentar la autenticación
        if (!Auth::attempt($request->only('email', 'password'))) {
            // Falla la autenticación (credenciales incorrectas)
            return response()->json([
                'success' => false,
                'message' => 'Credenciales inválidas. Verifica tu email y contraseña.',
            ], 401);
        }

        // 3. Obtener el usuario autenticado
        $user = Auth::user();

        // 4. Generar el Token de Sanctum
        $token = $user->createToken('auth-token')->plainTextToken;

        // 5. Respuesta de éxito
        return response()->json([
            'success' => true,
            'message' => '¡Inicio de sesión exitoso!',
            'user' => [
                'id' => $user->id,
                'name' => $user->name,
                'email' => $user->email,
            ],
            'token' => $token,
        ], 200);
    }

    // FUNCIÓN DE REGISTRO (que ya funciona)
    public function register(Request $request)
    {
        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users',
            'password' => 'required|string|min:6|confirmed', 
        ]);

        $user = User::create([
            'name' => $request->name,
            'email' => $request->email,
            'password' => Hash::make($request->password), // Aseguramos el hashing
        ]);

        $token = $user->createToken('auth-token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => '¡Registro exitoso!',
            'user_id' => $user->id,
            'token' => $token,
        ], 201);
    }
}