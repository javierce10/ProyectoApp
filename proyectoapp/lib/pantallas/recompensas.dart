import 'package:flutter/material.dart';
// Importa la pantalla principal para la navegación
import 'package:proyectoapp/pantallas/menuprincipal.dart'; 

class RecompensasScreen extends StatelessWidget {
  const RecompensasScreen({super.key});

  // Colores consistentes con el diseño de CoffeeTec
  final Color primaryColor = const Color(0xFF2E4072); // Azul oscuro
  final Color darkBackground = Colors.black;
  final Color lightText = Colors.white;
  final Color beigeText = const Color(0xFFE4C3A3); // Un color beige/crema para el detalle


  @override
  Widget build(BuildContext context) {
    // Usamos MediaQuery para asegurar que el padding superior respete el notch
    final safePadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      // Establecer el color de fondo del Scaffold si es necesario, aunque aquí el contenido domina
      backgroundColor: Colors.white,
      appBar: AppBar(
        // Ocultamos el botón de retroceso automático ya que usaremos un botón en el cuerpo
        automaticallyImplyLeading: false, 
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: safePadding, // Simula el espacio superior de la interfaz iOS/Figma
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Título de la pantalla
            const Padding(
              padding: EdgeInsets.only(top: 8.0, bottom: 20.0),
              child: Text(
                'Mis Recompensas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            // 1. Tarjeta Principal de Conversión de Puntos (Negra)
            _buildConversionCard(),
            const SizedBox(height: 20),

            // 2. Tarjeta de Niveles de Puntos (Blanca/Gris)
            _buildLevelsCard(),
            const SizedBox(height: 30),

            // 3. Sección "Mis puntos"
            Center(
              child: RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                  ),
                  children: [
                    const TextSpan(text: 'Mis puntos: '),
                    TextSpan(
                      text: '500 puntos',
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 4. Botones de Beneficios
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _BenefitButton(label: 'Bono de bienvenida'),
                _BenefitButton(label: 'Promociones exclusivas'),
                _BenefitButton(label: 'Bono de cumpleaños'),
              ],
            ),
            const SizedBox(height: 20),

            // 5. Texto de Instrucción
            const Text(
              'Paga con tus puntos en sucursal o en línea',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget para la Tarjeta de Conversión (Negra)
  Widget _buildConversionCard() {
    // Definición del icono de la taza (usando un Container para simular el look)
    final Widget coffeeIcon = Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: lightText,
        borderRadius: BorderRadius.circular(50),
      ),
      child: const Icon(
        Icons.coffee, // Icono de taza de café
        size: 30,
        color: Color.fromARGB(255, 76, 45, 20), // Marrón de café
      ),
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: darkBackground,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Lado Izquierdo (25 puntos)
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(color: lightText, width: 2),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    coffeeIcon,
                    const SizedBox(width: 8),
                    // Logo CoffeeTec simulado
                    Text(
                      'CoffeeTec',
                      style: TextStyle(color: beigeText, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '25 puntos',
                style: TextStyle(color: lightText, fontSize: 18),
              ),
            ],
          ),
          
          // Centro (=)
          Text(
            '=',
            style: TextStyle(color: lightText, fontSize: 30, fontWeight: FontWeight.w200),
          ),
          
          // Lado Derecho ($1)
          Column(
            children: [
              Text(
                '\$1',
                style: TextStyle(color: lightText, fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '1 peso',
                style: TextStyle(color: lightText, fontSize: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget para la Tarjeta de Niveles de Puntos (Blanca/Gris)
  Widget _buildLevelsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 2),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3), 
          ),
        ],
      ),
      child: Column(
        children: [
          // Nivel 1: 10%
          _buildLevelRow(
            percentage: '10%',
            color: primaryColor, // Azul para el nivel más alto
            items: ['Bebidas Calientes', 'Pastel Helado', 'Bebidas Frías', 'Empanadas', 'Helado'],
          ),
          const Divider(height: 30, thickness: 1, color: Colors.black12),

          // Nivel 2: 8%
          _buildLevelRow(
            percentage: '8%',
            color: Colors.orange, 
            items: ['Pan Dulce', 'Pastel Individual', 'Pan Artesanal', 'Panques', 'Galletas'],
          ),
          const Divider(height: 30, thickness: 1, color: Colors.black12),

          // Nivel 3: 5%
          _buildLevelRow(
            percentage: '5%',
            color: Colors.green.shade700,
            items: ['Pastel Familiar'],
          ),
        ],
      ),
    );
  }

  // Fila genérica para un nivel de recompensa
  Widget _buildLevelRow({
    required String percentage,
    required Color color,
    required List<String> items,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Columna de Porcentaje
        SizedBox(
          width: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                percentage,
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                'en puntos',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
        
        // Columna de Ítems
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) => 
              Text(
                '• $item',
                style: const TextStyle(fontSize: 14, height: 1.4),
              )
            ).toList(),
          ),
        ),
      ],
    );
  }
}

// Widget auxiliar para los botones de beneficios (Bono, Promociones)
class _BenefitButton extends StatelessWidget {
  final String label;

  const _BenefitButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
        decoration: BoxDecoration(
          color: Colors.black, // Fondo negro como en el diseño
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}