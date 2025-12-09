import 'dart:ui';
// 1. IMPORTACIONES NECESARIAS PARA LA CONEXIÓN HTTP Y JSON
import 'dart:convert';
import 'package:http/http.dart' as http; 

import 'package:flutter/material.dart';
// Asumo que estas rutas son correctas en tu proyecto:
import 'package:proyectoapp/pantallas/menuprincipal.dart';
import 'package:proyectoapp/pantallas/registrarcuenta.dart';

// 2. CAMBIO DE StatelessWidget A StatefulWidget
class CoffeeTecLoginScreen extends StatefulWidget {
  const CoffeeTecLoginScreen({super.key});

  @override
  State<CoffeeTecLoginScreen> createState() => _CoffeeTecLoginScreenState();
}

class _CoffeeTecLoginScreenState extends State<CoffeeTecLoginScreen> {
  
  // 3. CONTROLADORES DE TEXTO Y CLAVE DEL FORMULARIO
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // URL del script PHP de inicio de sesión (¡DEBES CAMBIAR ESTO!)
  // ********** REEMPLAZA ESTA URL CON LA DIRECCIÓN REAL DE TU SERVIDOR **********
  static const String _loginApiUrl = 'http://10.0.2.2:8000/api/login'; 

  // Estilos de texto y colores originales
  final Color primaryColor = const Color(0xFF2E4072); // Azul oscuro para botones
  final Color coffeeBrown = const Color(0xFF6A4A3C); // Marrón para el texto del logo

  // Método para mostrar el diálogo de invitado (original, mantenido)
  void _showGuestLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return BackdropFilter( 
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0), 
          child: AlertDialog(
            title: const Text('Estás iniciando sesión como invitado'),
            content: const Text(
              'No obtendrás puntos de recompensa al realizar tus compras. '
              '¿Estás seguro de continuar?',
            ),
            actions: <Widget>[
              // Botón "Cancelar" o "No"
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Cierra el diálogo
                },
                child: Text(
                  'Cancelar',
                  style: TextStyle(color: primaryColor),
                ),
              ),
              
              // Botón "Continuar" o "Sí" con Navegación
              ElevatedButton(
                onPressed: () {
                  // Cierra el diálogo
                  Navigator.of(context).pop(); 
                  
                  // 🚀 NAVEGACIÓN A LA PANTALLA PRINCIPAL
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MenuPrincipalScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Continuar',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 4. FUNCIÓN ASÍNCRONA PARA EL INICIO DE SESIÓN CON LA API
void _login() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  try {
    // 4.2. Realizar la solicitud HTTP POST
    final response = await http.post(
      Uri.parse(_loginApiUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': _emailController.text,
        'password': _passwordController.text,
      }),
    );

    // 4.3. Procesar la respuesta del servidor (Error aquí si la respuesta no es JSON)
    final responseBody = jsonDecode(response.body); // <-- PÚEDE FALLAR AQUÍ

    if (response.statusCode == 200 && responseBody['success'] == true) {
      // 🚀 Inicio de sesión exitoso y navegación
      // ... (Tu código actual de éxito) ..
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MenuPrincipalScreen(),
        ),
      );
    } else if (response.statusCode == 401) {
      // Manejo específico de credenciales incorrectas (401 Unauthorized)
      String message = responseBody['message'] ?? 'Credenciales de inicio de sesión incorrectas.';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $message'),
          backgroundColor: Colors.orange.shade700,
        ),
      );
    } else {
      // Error de API general (ej. 422 Validation Error o 500 con JSON de error)
      String message = responseBody['message'] ?? 'Error de servidor (${response.statusCode}).';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $message'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    }

  // 4.4. Manejo de errores de red o errores de formato JSON
  } on FormatException catch (e) {
    // ESTE ES EL NUEVO BLOQUE CLAVE: Laravel devolvió HTML (error 500) o JSON mal formado.
    print('Error de formato JSON: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('⚠️ El servidor de Laravel devolvió un error inesperado. Revisa `laravel.log`.'),
        backgroundColor: Colors.purple.shade700,
      ),
    );
  } catch (e) {
    // Error de conexión (DNS, red, servidor no corriendo)
    print('Error de conexión o inesperado: $e');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('❌ Error de conexión. Verifica la URL de la API y que Laravel esté corriendo.'),
        backgroundColor: Colors.red.shade700,
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    
    // Usamos MediaQuery para obtener el tamaño de la pantalla y ajustar el padding
    final screenHeight = MediaQuery.of(context).size.height;
    
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        // 5. ENVOLVEMOS LOS CAMPOS EN UN FORMULARIO
        child: Form(
          key: _formKey,
          child: Column(
            // Centrar o alinear los elementos verticalmente
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Espacio superior para imitar la interfaz (ajustable)
              SizedBox(height: screenHeight * 0.1),

              // 2. Logo y Título "CoffeeTec"
              Center(
              child: RichText( // ⬅️ Usamos RichText para estilos múltiples
                text: TextSpan(
                  // Estilo base aplicado a todo el texto, si no se especifica
                  style: const TextStyle(
                    fontFamily: 'CustomFont', // Asegúrate de que esta fuente esté configurada
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  children: <TextSpan>[
                    // Primera parte: "Coffee"
                    TextSpan(
                      text: 'Coffee',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 76, 45, 20), // Marrón oscuro
                      ),
                    ),
                    // Segunda parte: "Tec"
                    TextSpan(
                      text: 'Tec',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 67, 163, 242), // Azul claro
                      ),
                    ),
                  ],
                ),
              ),
              ),
              const SizedBox(height: 16),
              
              // ✅ LOGO PRINCIPAL DE COFFEETEC
              Center(
                child: Image.asset(
                  'assets/imagenes/logomaincoffeetec.jpg', // Ruta de tu logo principal
                  height: 100, // Ajusta el tamaño según necesites
                  width: 100, // Ajusta el tamaño según necesites
                ),
              ),
              const SizedBox(height: 24),

              // 3. Título "Inicia Sesión"
              const Text(
                'Inicia Sesión',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 32),

              // 4. Área de Texto para Correo Electrónico (ACTUALIZADO A TextFormField)
              TextFormField(
                controller: _emailController, // ASOCIAR CONTROLADOR
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  hintText: 'correo electrónico@dominio.com',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                ),
                // VALIDACIÓN DE CORREO
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'El correo es obligatorio';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Ingresa un correo electrónico válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // 5. Área de Texto para Contraseña (ACTUALIZADO A TextFormField)
              TextFormField(
                controller: _passwordController, // ASOCIAR CONTROLADOR
                obscureText: true, // Ocultar el texto para la contraseña
                decoration: const InputDecoration(
                  hintText: '************',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
                ),
                // VALIDACIÓN DE CONTRASEÑA
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'La contraseña es obligatoria';
                  }
                  // Puedes añadir más validaciones aquí (ej. mínimo 6 caracteres)
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // 6. Botón "Continuar" (Principal) (ENLAZADO A _login)
              ElevatedButton(
                onPressed: _login, // LLAMADA A LA FUNCIÓN DE AUTENTICACIÓN
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  minimumSize: const Size.fromHeight(50), // Ajustar altura del botón
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text(
                  'Continuar',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              const SizedBox(height: 16),

              // 7. Texto "¿No tienes una cuenta? Regístrate aquí"
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text('¿No tienes una cuenta? '),
                  InkWell(
                    onTap: () {
                      // 🚀 LÓGICA DE NAVEGACIÓN A REGISTRO
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegistroScreen(), 
                        ),
                      );
                    },
                    child: Text(
                      'Regístrate aquí',
                      style: TextStyle(
                        color: primaryColor, 
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 8. Separador 'o'
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('o'),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),

              // 9. Botón "Continuar con Google"
              OutlinedButton.icon(
                onPressed: () {
                  // Lógica de inicio de sesión con Google
                },
                icon: Image.asset(
                  'assets/imagenes/logogoogle.png', 
                  height: 24.0, 
                  width: 24.0,
                ), 
                label: const Text(
                  'Continuar con Google',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 16),

              // 10. Botón "Continuar con Apple"
              OutlinedButton.icon(
                onPressed: () {
                  // Lógica de inicio de sesión con Apple
                },
                icon: Image.asset(
                  'assets/imagenes/logoapple.png', 
                  height: 24.0, 
                  width: 24.0,
                ), 
                label: const Text(
                  'Continuar con Apple',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  side: const BorderSide(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 24),

              // 11. Separador 'o'
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('o'),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),

              // 12. Botón "Iniciar sesión cómo invitado" y Políticas
              TextButton(
                onPressed: () {
                  // ⬅️ LLAMADA AL MÉTODO DE DIÁLOGO
                  _showGuestLoginDialog(context); 
                },
                child: Text(
                  'Iniciar sesión cómo invitado',
                  style: TextStyle(
                    color: primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),

              // Texto de Términos y Política de privacidad
              const Padding(
                padding: EdgeInsets.only(bottom: 24.0),
                child: Text(
                  // Nota: Los estilos negrita (**) en texto de Flutter no funcionan,
                  // se requiere RichText o TextSpan para eso, pero lo dejo como lo tenías.
                  'Al hacer clic en continuar, aceptas nuestros **Términos de servicio** y **Política de privacidad**',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 6. MÉTODO DISPOSE PARA LIBERAR CONTROLADORES
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}