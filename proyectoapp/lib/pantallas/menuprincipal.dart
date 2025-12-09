import 'package:flutter/material.dart';
import 'personalizacionproduct.dart';
// 🛑 IMPORTAR AQUI EL ARCHIVO DE CUENTA
import 'micuenta.dart'; // Asegúrate de que la ruta sea correcta

// --- WIDGET ESTADO (StatefulWidget) ---
class MenuPrincipalScreen extends StatefulWidget {
  const MenuPrincipalScreen({super.key});

  @override
  State<MenuPrincipalScreen> createState() => _MenuPrincipalScreenState();
}

class _MenuPrincipalScreenState extends State<MenuPrincipalScreen> {
  // 🛑 1. Estado para manejar el índice seleccionado
  int _selectedIndex = 0;

  // 🛑 2. Definición de las pantallas que puede mostrar la BottomNavigationBar
  // Usaremos un Listado de Widgets
  static const List<Widget> _widgetOptions = <Widget>[
    // 0: Pantalla de Inicio (Tú contenido actual de menú)
    _MenuContent(), 
    // 1: Recompensas (Placeholder)
    Center(child: Text('Recompensas', style: TextStyle(fontSize: 30))),
    // 2: Carrito (Placeholder)
    Center(child: Text('Carrito', style: TextStyle(fontSize: 30))),
    // 3: Notificaciones (Placeholder)
    Center(child: Text('Notificaciones', style: TextStyle(fontSize: 30))),
    // 4: Pantalla de Perfil/Cuenta
    MyAccountScreen(), // ⬅️ Tu widget de cuenta
  ];

  // 🛑 3. Función que se llama cuando se toca un ítem
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Colores y datos (pueden ser movidos a una clase separada o mantenerse aquí)
  final Color primaryColor = const Color(0xFF2E4072);
  final Color coffeeBrown = const Color(0xFF6A4A3C);
  final Color lightBlue = const Color(0xFF4A90E2);

  final List<Map<String, dynamic>> categories = const [
    {'label': 'Café', 'icon': Icons.coffee_maker},
    {'label': 'Repostería', 'icon': Icons.cake},
    {'label': 'Desayuno', 'icon': Icons.egg_alt},
    {'label': 'Especial', 'icon': Icons.local_drink},
    {'label': 'Variados', 'icon': Icons.fastfood},
  ];

  final List<Map<String, String>> recommendations = const [
    {'name': 'Chocolate caliente', 'image': 'assets/imagenes/productos/choc_caliente.jpg'},
    {'name': 'Café capuchino', 'image': 'assets/imagenes/productos/cafe_capu.jpg'},
    {'name': 'Pastel de chocolate', 'image': 'assets/imagenes/productos/pastel_choc.jpg'},
    {'name': 'Concha casera', 'image': 'assets/imagenes/productos/concha.jpg'},
    {'name': 'Café Mocha', 'image': 'assets/imagenes/productos/cafe_moka.jpg'},
    {'name': 'Club Sandwich', 'image': 'assets/imagenes/productos/club_sandw.jpg'},
  ];

  // Función para abrir el modal de personalización (MANTENER)
  void _openCustomizationModal(BuildContext context, String productName, String imageUrl) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductCustomizationModal(
        productName: productName,
        imageUrl: imageUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // El Scaffold principal ahora solo muestra el widget seleccionado.
    return Scaffold(
      appBar: AppBar(
        title: _buildLogoTitle(),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      // 🛑 Mostrar el contenido de la pantalla seleccionada
      body: _widgetOptions.elementAt(_selectedIndex), 

      // 🛑 BottomNavigationBar modificado
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        // 🛑 Usar el estado y la función onTap
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.card_giftcard), label: 'Recompensas'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Carrito'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Notificaciones'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'), // Usamos un icono lleno aquí
        ],
      ),
    );
  }

  // --- WIDGETS AUXILIARES (Deberían ser movidos a una nueva clase) ---

  // Tu código para _buildLogoTitle, _buildSectionHeader, _buildCategoryItem, _buildRecommendationCard, _buildFilterButton... va aquí.
  // Pero para limpiar el código principal, movemos el contenido del menú a un widget separado: _MenuContent.
  
  Widget _buildLogoTitle() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        children: <TextSpan>[
          TextSpan(
            text: 'Coffee',
            style: TextStyle(color: coffeeBrown),
          ),
          TextSpan(
            text: 'Tec',
            style: TextStyle(color: lightBlue),
          ),
        ],
      ),
    );
  }
  
  // ... (Añade el resto de tus widgets auxiliares aquí, o consulta el paso 3)
}

// 🛑 PASO 3: Nueva Clase para el Contenido del Menú Principal
// Este widget contiene toda la parte de búsqueda, categorías y recomendaciones
class _MenuContent extends StatelessWidget {
  const _MenuContent();

  // Re-define los datos necesarios para este widget si los necesitas
  final Color primaryColor = const Color(0xFF2E4072);
  final Color coffeeBrown = const Color(0xFF6A4A3C);
  final Color lightBlue = const Color(0xFF4A90E2);

  final List<Map<String, dynamic>> categories = const [
    {'label': 'Café', 'icon': Icons.coffee_maker},
    {'label': 'Repostería', 'icon': Icons.cake},
    {'label': 'Desayuno', 'icon': Icons.egg_alt},
    {'label': 'Especial', 'icon': Icons.local_drink},
    {'label': 'Variados', 'icon': Icons.fastfood},
  ];

  final List<Map<String, String>> recommendations = const [
    {'name': 'Chocolate caliente', 'image': 'assets/imagenes/productos/choc_caliente.jpg'},
    {'name': 'Café capuchino', 'image': 'assets/imagenes/productos/cafe_capu.jpg'},
    {'name': 'Pastel de chocolate', 'image': 'assets/imagenes/productos/pastel_choc.jpg'},
    {'name': 'Concha casera', 'image': 'assets/imagenes/productos/concha.jpg'},
    {'name': 'Café Mocha', 'image': 'assets/imagenes/productos/cafe_moka.jpg'},
    {'name': 'Club Sandwich', 'image': 'assets/imagenes/productos/club_sandw.jpg'},
  ];

  // Función para abrir el modal de personalización
  void _openCustomizationModal(BuildContext context, String productName, String imageUrl) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductCustomizationModal(
        productName: productName,
        imageUrl: imageUrl,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🛑 Este es el contenido anterior de la función build() de MenuPrincipalScreen.
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: 8),
          const TextField(
            decoration: InputDecoration(
              hintText: 'Buscar',
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Color(0xFFF0F0F0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12.0)),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 0.0),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildFilterButton('Favoritos', Icons.favorite_border, primaryColor),
              _buildFilterButton('Historial', Icons.history, coffeeBrown),
              _buildFilterButton('Pedidos', Icons.list_alt, lightBlue),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('Productos'),
          const SizedBox(height: 16),
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return _buildCategoryItem(
                    categories[index]['label']!, categories[index]['icon'] as IconData);
              },
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('Recomendaciones'),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              childAspectRatio: 1.1,
            ),
            itemCount: recommendations.length,
            itemBuilder: (context, index) {
              return _buildRecommendationCard(
                context,
                recommendations[index]['name']!,
                recommendations[index]['image']!,
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // A partir de aquí, añade todos los widgets auxiliares (_buildFilterButton, _buildSectionHeader, etc.)
  // que antes estaban en MenuPrincipalScreen.

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[600]),
      ],
    );
  }

  Widget _buildCategoryItem(String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Icon(icon, size: 30, color: coffeeBrown),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildRecommendationCard(BuildContext context, String name, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  imageUrl,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                      Container(
                        height: 120,
                        color: Colors.grey[300],
                        child: const Center(child: Text("No Image")),
                      ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () => _openCustomizationModal(context, name, imageUrl),
                  child: Container(
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 24),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              name,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String label, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: OutlinedButton.icon(
          onPressed: () {},
          icon: Icon(icon, color: color, size: 18),
          label: Text(
            label,
            style: TextStyle(fontSize: 14, color: color),
          ),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
            side: BorderSide(color: color.withOpacity(0.5)),
          ),
        ),
      ),
    );
  }
}