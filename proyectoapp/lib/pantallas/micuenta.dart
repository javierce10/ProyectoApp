import 'package:flutter/material.dart';

// Esta es la página principal que se muestra.
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false, // Opcional: Oculta la etiqueta "Debug"
      home: MyAccountScreen(),
    );
  }
}

// Widget principal que contiene la estructura de la pantalla (Scaffold)
class MyAccountScreen extends StatelessWidget {
  const MyAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    // Definición de datos de ejemplo (Hardcoded)
    const String nombre = 'Usuario';
    const String apellidos = 'Prueba';
    const String correo = 'usuarioprueba@gmail.com';
    const String telefono = '7331120518';
    const String fechaNacimiento = '10/11/2004';
    const String codigoPostal = '40080';
    const String genero = 'Masculino';

    return Scaffold(
      // AppBar para el título "Mi Cuenta"
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        title: const Text('Mi Cuenta', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white, // Fondo blanco para un look limpio
        elevation: 0, // Sin sombra
      ),
      // Cuerpo de la pantalla
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // 1. Avatar del Usuario
            Center(
              child: Container(
                // Simula el borde oscuro alrededor de la imagen
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300, width: 3),
                ),
                child: const CircleAvatar(
                  radius: 60,
                  // Reemplaza con una imagen real. Aquí uso una imagen de red como placeholder.
                  backgroundImage: NetworkImage(''), 
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 2. Información del Usuario
            // Nombre y Apellidos en una fila
            Row(
              children: <Widget>[
                // Nombre
                Expanded(
                  child: _buildInfoItem(
                    title: 'Nombre',
                    value: nombre,
                    alignment: CrossAxisAlignment.start,
                  ),
                ),
                const SizedBox(width: 10),
                // Apellidos
                Expanded(
                  child: _buildInfoItem(
                    title: 'Apellidos',
                    value: apellidos,
                    alignment: CrossAxisAlignment.start,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Correo Electrónico
            _buildInfoItem(
              title: 'Correo electrónico',
              value: correo,
              alignment: CrossAxisAlignment.start,
            ),
            const SizedBox(height: 20),

            // Teléfono Celular
            _buildInfoItem(
              title: 'Teléfono Celular',
              value: telefono,
              alignment: CrossAxisAlignment.start,
            ),
            const SizedBox(height: 20),

            // Fecha de nacimiento
            _buildInfoItem(
              title: 'Fecha de nacimiento',
              value: fechaNacimiento,
              alignment: CrossAxisAlignment.start,
            ),
            const SizedBox(height: 20),

            // Código Postal
            _buildInfoItem(
              title: 'Código Postal',
              value: codigoPostal,
              alignment: CrossAxisAlignment.start,
            ),
            const SizedBox(height: 20),

            // Género
            _buildInfoItem(
              title: 'Género',
              value: genero,
              alignment: CrossAxisAlignment.start,
            ),
            const SizedBox(height: 40),

            // 3. Botones de Acción
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                // Botón "Configuración de cuenta"
                Expanded(
                  child: _buildActionButton(
                    text: 'Configuración de cuenta',
                    color: Colors.black, // Fondo negro
                    textColor: Colors.white, // Texto blanco
                    onPressed: () {
                      // Acción al presionar
                      print('Configuración de cuenta');
                    },
                  ),
                ),
                const SizedBox(width: 10), // Espacio entre botones
                // Botón "Ir a mis recompensas"
                Expanded(
                  child: _buildActionButton(
                    text: 'Ir a mis recompensas',
                    color: Colors.black, // Fondo negro
                    textColor: Colors.white, // Texto blanco
                    onPressed: () {
                      // Acción al presionar
                      print('Ir a mis recompensas');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // --- Widgets Auxiliares ---

  // Crea un bloque de título y valor para la información personal
  Widget _buildInfoItem({
    required String title,
    required String value,
    CrossAxisAlignment alignment = CrossAxisAlignment.start,
  }) {
    return Column(
      crossAxisAlignment: alignment,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.bold, // Valor en negrita para resaltarlo
          ),
        ),
      ],
    );
  }

  // Crea un botón con un estilo específico (fondo negro, texto blanco)
  Widget _buildActionButton({
    required String text,
    required Color color,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5), // Bordes ligeramente redondeados
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        minimumSize: const Size(0, 50), // Asegura una altura mínima
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}