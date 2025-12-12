import 'package:flutter/material.dart';

class NotificacionesScreen extends StatelessWidget {
  const NotificacionesScreen({super.key});

  // Colores consistentes con el diseño de CoffeeTec
  final Color primaryColor = const Color(0xFF2E4072); // Azul oscuro
  final Color darkButtonColor = Colors.black;
  final Color lightText = Colors.white;

  // Lista simulada de notificaciones
  final List<Map<String, dynamic>> _notifications = const [
    {
      'source': 'Tu Pedido',
      'message': '¡Tu pedido #1234 está en camino! Prepara tu mesa.',
      'time': 'Hace 5 minutos',
      'icon': Icons.delivery_dining,
      'isUnread': true,
    },
    {
      'source': 'CoffeeTec Promociones',
      'message': '¡Nueva recompensa disponible! Canjea 500 puntos por un café gratis.',
      'time': 'Hace 30 minutos',
      'icon': Icons.local_offer,
      'isUnread': true,
    },
    {
      'source': 'Tu Cuenta',
      'message': 'Has iniciado sesión en un nuevo dispositivo.',
      'time': 'Hace 2 horas',
      'icon': Icons.security,
      'isUnread': false,
    },
    {
      'source': 'CoffeeTec Eventos',
      'message': '¡Únete a nuestra cata de café este viernes a las 6pm!',
      'time': 'Ayer',
      'icon': Icons.event,
      'isUnread': false,
    },
    {
      'source': 'Tu Pedido',
      'message': 'El pedido #1233 ha sido entregado exitosamente.',
      'time': 'Hace 3 días',
      'icon': Icons.check_circle_outline,
      'isUnread': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, 
        // Estilo del AppBar similar al de "Mis Pedidos"
        backgroundColor: primaryColor,
        elevation: 0,
        title: Text(
          'Notificaciones',
          style: TextStyle(
            color: lightText,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true
      ),
      body: Container(
        color: Colors.white,
        child: ListView.separated(
          itemCount: _notifications.length,
          separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.shade200),
          itemBuilder: (context, index) {
            final notification = _notifications[index];
            return _NotificationTile(
              notification: notification,
              primaryColor: primaryColor,
            );
          },
        ),
      ),
    );
  }
}

// Widget personalizado para cada elemento de la lista de notificaciones
class _NotificationTile extends StatelessWidget {
  final Map<String, dynamic> notification;
  final Color primaryColor;

  const _NotificationTile({
    required this.notification,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    bool isUnread = notification['isUnread'];

    return Container(
      color: isUnread ? primaryColor.withOpacity(0.05) : Colors.white, // Fondo ligeramente gris para no leídas
      padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Indicador de no leído (Punto rojo)
          if (isUnread)
            Container(
              margin: const EdgeInsets.only(right: 10, top: 5),
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            )
          else
            const SizedBox(width: 18), // Espacio para alinear el texto si no hay punto

          // 2. Icono (simulando un avatar o logo)
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              notification['icon'] as IconData,
              color: primaryColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 15),

          // 3. Contenido de la Notificación
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Título/Fuente
                Text(
                  notification['source'] as String,
                  style: TextStyle(
                    fontWeight: isUnread ? FontWeight.bold : FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                // Mensaje
                Text(
                  notification['message'] as String,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 4),
                // Tiempo
                Text(
                  notification['time'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}