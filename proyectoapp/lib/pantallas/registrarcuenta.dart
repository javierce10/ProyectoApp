import 'package:flutter/material.dart';
import 'package:proyectoapp/archivoscomp/api_services.dart'; // Importamos el servicio de API

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  // 1. Controladores de texto para capturar los datos
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController(); // Nuevo controlador para el nombre

  final ApiService _apiService = ApiService(); // Instancia del servicio de API
  bool _isLoading = false; // Estado para el indicador de carga

  // Reutilizamos los colores definidos para mantener la consistencia visual
  final Color primaryColor = const Color(0xFF2E4072); 
  final Color coffeeBrown = const Color(0xFF6A4A3C);
  final Color lightBlue = const Color(0xFF4A90E2);

  // Método para mostrar mensajes (éxito/error)
  void _showMessage(String message, {bool isSuccess = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isSuccess ? Colors.green : Colors.red,
      ),
    );
  }

// LÓGICA DE REGISTRO CON PHP
Future<void> _handleRegister() async {
  final name = _nameController.text.trim();
  final email = _emailController.text.trim();
  final password = _passwordController.text;
  final confirmPassword = _confirmPasswordController.text;

  if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
    _showMessage('Todos los campos son obligatorios.');
    return;
  }
  
  if (password.length < 6) {
      _showMessage('La contraseña debe tener al menos 6 caracteres.');
      return;
  }

  if (password != confirmPassword) {
    _showMessage('Las contraseñas no coinciden.');
    return;
  }

  setState(() {
    _isLoading = true;
  });

  // La función registerUser debe enviarse (name, email, password)
  final result = await _apiService.registerUser(name, email, password);

  setState(() {
    _isLoading = false;
  });

  if (result['success']) {
    // Registro Exitoso
    _showMessage(result['message'], isSuccess: true);
    
    // 💡 MEJORA AQUÍ: Usar pushReplacement para asegurar que el usuario vaya al Login
    // y elimine esta pantalla del historial de navegación.
    if (mounted) {
      // Asume que la pantalla de Login se llama LoginScreen
      Navigator.pop(context); // Usamos pop() como ya lo tenías, asumiendo que esta pantalla se abrió con push() desde el login.
    }
  } else {
    // Registro Fallido
    _showMessage(result['message']);
  }
}

  // Rutas de imágenes (deja estos espacios vacíos o usa placeholders si aún no las tienes)
  final String logoMainImagePath = 'assets/imagenes/logomaincoffeetec.jpg'; 
  final String logoGooglePath = 'assets/imagenes/logogoogle.png'; 
  final String logoApplePath = 'assets/imagenes/logoapple.png'; 

  // Widget para el Título del Logo (CoffeeTec)
  Widget _buildLogoTitle() {
    return RichText( 
      text: TextSpan(
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
        children: <TextSpan>[
          TextSpan(
            text: 'Coffee',
            style: TextStyle(
              color: coffeeBrown, 
              fontFamily: 'CustomFont',
            ),
          ),
          TextSpan(
            text: 'Tec',
            style: TextStyle(
              color: lightBlue,
              fontFamily: 'CustomFont',
            ),
          ),
        ],
      ),
    );
  }

  // Widget para el separador 'o'
  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text('o'),
        ),
        Expanded(child: Divider()),
      ],
    );
  }

  // Widget para botones de registro social
  Widget _buildSocialButton({required String label, required String imagePath, required VoidCallback onPressed}) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Image.asset(
        imagePath,
        height: 24.0, 
        width: 24.0,
        errorBuilder: (context, error, stackTrace) => 
          const Icon(Icons.error_outline, size: 24.0, color: Colors.red),
      ), 
      label: Text(
        label,
        style: const TextStyle(fontSize: 16, color: Colors.black87),
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        side: const BorderSide(color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black), 
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: screenHeight * 0.0), 

            // 1. Logo y Título "CoffeeTec"
            Center(child: _buildLogoTitle()),
            const SizedBox(height: 16),
            
            // 2. Logo de la Taza
            Center(
              child: Image.asset(
                logoMainImagePath, 
                height: 100, 
                width: 100,
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.coffee, size: 100, color: Colors.brown), 
              ),
            ),
            const SizedBox(height: 24),

            // 3. Instrucciones
            const Text(
              'Crea una cuenta',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ingresa tus datos para registrarte en esta aplicación',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),
            
            // 4. Campo de Nombre (¡Añadido!)
            TextField(
              controller: _nameController,
              keyboardType: TextInputType.text,
              decoration: const InputDecoration(
                hintText: 'Nombre Completo',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              ),
            ),
            const SizedBox(height: 16),

            // 5. Campo de Correo Electrónico
            TextField( // <--- AHORA CON CONTROLADOR
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'correo electrónico@dominio.com',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              ),
            ),
            const SizedBox(height: 16),

            // 6. Campo de Contraseña
            TextField( // <--- AHORA CON CONTROLADOR
              controller: _passwordController,
              obscureText: true, 
              decoration: const InputDecoration(
                hintText: 'contraseña',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              ),
            ),
            const SizedBox(height: 16),

            // 7. Campo de Confirmar Contraseña
            TextField( // <--- AHORA CON CONTROLADOR
              controller: _confirmPasswordController,
              obscureText: true, 
              decoration: const InputDecoration(
                hintText: 'confirmar contraseña',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
              ),
            ),
            const SizedBox(height: 24),

            // 8. Botón "Continuar" (Principal)
            ElevatedButton(
              onPressed: _isLoading ? null : _handleRegister, // <--- Llama a la lógica de Registro
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                minimumSize: const Size.fromHeight(50), 
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: _isLoading
                ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
                  )
                : const Text(
                    'Continuar',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
            ),
            const SizedBox(height: 24),

            // 9. Separador 'o'
            _buildDivider(),
            const SizedBox(height: 24),

            // 10. Botón "Continuar con Google"
            _buildSocialButton(
              label: 'Continuar con Google',
              imagePath: logoGooglePath,
              onPressed: () { _showMessage('Función de Google no implementada con PHP/MySQL local.'); },
            ),
            const SizedBox(height: 16),

            // 11. Botón "Continuar con Apple"
            _buildSocialButton(
              label: 'Continuar con Apple',
              imagePath: logoApplePath,
              onPressed: () { _showMessage('Función de Apple no implementada con PHP/MySQL local.'); },
            ),
            const SizedBox(height: 24),

            // 12. Texto de Términos y Política de privacidad
            const Padding(
              padding: EdgeInsets.only(bottom: 24.0),
              child: Text(
                'Al hacer clic en continuar, aceptas nuestros **Términos de servicio** y **Política de privacidad**',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}