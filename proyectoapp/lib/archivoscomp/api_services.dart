import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // ⚠️ USAR LA IP DEL EMULADOR DE ANDROID STUDIO
  static const String _baseUrl = 'http://10.0.2.2:8000/api'; 

  // ... (Mantén tu función loginUser aquí si la tienes) ...
  
  // FUNCIÓN PARA REGISTRAR UN USUARIO
  Future<Map<String, dynamic>> registerUser(String name, String email, String password) async {
    const String registerUrl = '$_baseUrl/register'; // Ruta: http://10.0.2.2:8000/api/register

    try {
      final response = await http.post(
        Uri.parse(registerUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          // ¡CLAVE! Laravel requiere 'password_confirmation' debido a la regla 'confirmed'
          'password_confirmation': password, 
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 201 || response.statusCode == 200) {
        // Registro exitoso (código 201 creado)
        return {'success': true, 'message': responseBody['message'] ?? 'Registro exitoso.', 'data': responseBody};
      } else if (response.statusCode == 422) {
        // Error de Validación de Laravel (ej. email ya existe)
        final errors = responseBody['errors'] as Map<String, dynamic>;
        String firstError = errors.values.first[0] ?? 'Error de validación.';
        return {'success': false, 'message': firstError};
      } else {
        // Otro error del servidor (500, etc.)
        return {'success': false, 'message': responseBody['message'] ?? 'Error de servidor. Código: ${response.statusCode}'};
      }
    } catch (e) {
      // Error de red (servidor no disponible, timeout)
      print('Error en el registro: $e');
      return {'success': false, 'message': 'Error de conexión. Verifica que el servidor Laravel esté corriendo.'};
    }
  }
}