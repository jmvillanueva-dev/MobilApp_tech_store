import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'services/mock_cart_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Productos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Builder global para superponer el botón del carrito en todas las pantallas
      builder: (context, child) {
        return Stack(
          children: [
            // Contenido de la app (Navigator)
            if (child != null) child,

            // Botón flotante del carrito
            Positioned(
              bottom: 90, // Elevado para no tapar el BottomNavigationBar
              right: 16,
              child: ListenableBuilder(
                listenable: MockCartService(),
                builder: (context, _) {
                  final cartService = MockCartService();
                  // No mostrar si estamos en la pantalla del carrito (opcional, requiere lógica de ruta)
                  // Por simplicidad, lo mostramos siempre, o podríamos ocultarlo si itemCount == 0

                  return FloatingActionButton(
                    heroTag:
                        'global_cart_fab', // Tag único para evitar conflictos
                    onPressed: () {
                      // Navegar al carrito usando la GlobalKey
                      navigatorKey.currentState?.push(
                        MaterialPageRoute(builder: (_) => const CartScreen()),
                      );
                    },
                    backgroundColor: Colors.blue,
                    child: Badge(
                      isLabelVisible: cartService.itemCount > 0,
                      label: Text('${cartService.itemCount}'),
                      child:
                          const Icon(Icons.shopping_cart, color: Colors.white),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
      navigatorKey: navigatorKey, // Asignar key global
      home: const HomeScreen(),
    );
  }
}
