import 'package:flutter/material.dart';

// Enumeración para manejar las opciones de tamaño y sus datos asociados.
enum SizeOption {
  chico,
  mediano,
  grande;

  String get nameEs {
    switch (this) {
      case SizeOption.chico:
        return 'Chico';
      case SizeOption.mediano:
        return 'Mediano';
      case SizeOption.grande:
        return 'Grande';
    }
  }

  String get price {
    switch (this) {
      case SizeOption.chico:
        return '\$30.00';
      case SizeOption.mediano:
        return '\$45.00';
      case SizeOption.grande:
        return '\$60.00';
    }
  }
}

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menú Pedidos',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter', // Asumiendo que 'Inter' es el tipo de letra deseado
        // Usamos un color de fondo oscuro para que el modal resalte como en la imagen.
        scaffoldBackgroundColor: Colors.grey[900], 
      ),
      home: const HomeScreen(),
    );
  }
}

// Pantalla principal simulada que tiene un botón para abrir el modal.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Pedidos', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.grey[900],
        elevation: 0,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
          // Invoca el modal de personalización cuando se presiona el botón.
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const ProductCustomizationModal(
              productName: 'Chocolate caliente',
              imageUrl: 'assets/imagenes/productos/choc_caliente.jpg',
            ),
          );
        },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Abrir Modal de Producto', style: TextStyle(fontSize: 18)),
        ),
      ),
      // Simulación de la barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'Regalos'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Alertas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}

// El widget principal que implementa el modal de personalización.
class ProductCustomizationModal extends StatefulWidget {
  final String productName;
  final String imageUrl;
  
  const ProductCustomizationModal({
    super.key,
    required this.productName,
    required this.imageUrl,
  });

  @override
  State<ProductCustomizationModal> createState() =>
      _ProductCustomizationModalState();
}

class _ProductCustomizationModalState extends State<ProductCustomizationModal> {
  SizeOption _selectedSize = SizeOption.mediano;
  String _comment = '';

  @override
  Widget build(BuildContext context) {
    // Usamos LayoutBuilder para obtener la altura de la pantalla y ajustar el modal.
    return LayoutBuilder(
      builder: (context, constraints) {
        // Altura del 85% de la pantalla para simular la vista completa del modal.
        final modalHeight = constraints.maxHeight * 0.85;

        return Container(
          height: modalHeight,
          // Estilo del contenedor: esquinas redondeadas en la parte superior y sombra.
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10.0,
                spreadRadius: 1.0,
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none, // Permite que la imagen se salga un poco de los límites
            children: [
              // Contenido principal del modal
              SingleChildScrollView(
                padding: const EdgeInsets.only(top: 60.0, left: 20.0, right: 20.0, bottom: 100.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Nombre del Producto - usa widget.productName
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Text(
                        widget.productName, // Usa el nombre pasado como parámetro
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    // Sección de Tamaño
                    const Text(
                      'Tamaño',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Opciones de Radio Button para el tamaño
                    ...SizeOption.values.map((size) {
                      return _buildSizeOption(size);
                    }).toList(),

                    const SizedBox(height: 30),

                    // Sección de Comentarios
                    const Text(
                      'Comentarios',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Campo de texto para comentarios
                    TextFormField(
                      maxLines: 4,
                      onChanged: (value) {
                        setState(() {
                          _comment = value;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Agrega tu comentario...',
                        hintStyle: const TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.grey, width: 1.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Color(0xFF4A69FF), width: 2.0),
                        ),
                        contentPadding: const EdgeInsets.all(15.0),
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                  ],
                ),
              ),

              // Botón de Cerrar (Posicionado en la esquina superior derecha)
              Positioned(
                top: 15,
                right: 15,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A69FF), // Color azul para el botón de cerrar
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.close, color: Colors.white, size: 18),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),

              // Imagen del Producto (Posicionado sobre el modal, ligeramente fuera de la parte superior)
              // Imagen del Producto
               Positioned(
                top: -50,
                left: constraints.maxWidth / 2 - 50,
                child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 1,
                      ),
                    ],
                  // CAMBIO CLAVE AQUÍ: Usar Image.asset para cargar la imagen
                ),
                  // Reemplazar Image: DecorationImage con un widget Image.asset hijo
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      widget.imageUrl, // Usa la ruta de asset que se pasa
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.coffee, size: 80, color: Colors.brown), // Icono de fallback
                    ),
                  ),
                ),
              ),

              // Botón "Agregar" (Fijo en la parte inferior del modal)
              Positioned(
                bottom: 20,
                left: 20,
                right: 20,
                child: ElevatedButton(
                  onPressed: () {
                    // Lógica para agregar el producto con la talla seleccionada
                    // y los comentarios.
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Agregado: ${widget.productName} ${_selectedSize.nameEs}'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A69FF), // Azul vibrante
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    elevation: 5,
                  ),
                  child: const Text('Agregar'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper para construir cada opción de tamaño con un RadioListTile personalizado.
  Widget _buildSizeOption(SizeOption size) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Nombre del tamaño
          Expanded(
            child: Text(
              size.nameEs,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
          
          // Precio
          Text(
            size.price,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
          
          // Radio button
          Radio<SizeOption>(
            value: size,
            groupValue: _selectedSize,
            activeColor: const Color(0xFF4A69FF), // Color activo del radio button
            onChanged: (SizeOption? value) {
              setState(() {
                _selectedSize = value!;
              });
            },
          ),
        ],
      ),
    );
  }
}