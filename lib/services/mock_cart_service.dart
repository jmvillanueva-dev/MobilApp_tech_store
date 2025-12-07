import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/producto.dart';
import '../models/cart_item.dart';

/// Servicio mock para el carrito de compras.
/// Implementa patrón Singleton con ChangeNotifier para notificar cambios a la UI.
/// Simula latencia de red y errores aleatorios (20% de probabilidad).
class MockCartService extends ChangeNotifier {
  // Singleton instance
  static final MockCartService _instance = MockCartService._internal();
  factory MockCartService() => _instance;

  // Estado interno
  final List<CartItem> _items = [];
  bool _isLoading = false;

  // Inventario en memoria (ID -> Stock Actual)
  final Map<String, int> _inventory = {};

  MockCartService._internal() {
    _initializeInventory();
  }

  void _initializeInventory() {
    for (var p in productosEjemplo) {
      _inventory[p.id] = p.stock;
    }
  }

  // Getters públicos
  List<CartItem> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.cantidad);
  bool get isEmpty => _items.isEmpty;

  /// Obtiene el stock actual disponible de un producto
  int getStock(String productId) {
    // Si no está en el mapa (producto nuevo), buscar en lista original o default 0
    if (!_inventory.containsKey(productId)) {
      final producto = productosEjemplo.firstWhere((p) => p.id == productId,
          orElse: () => Producto(
              id: '',
              nombre: '',
              descripcion: '',
              precio: 0,
              imagenUrl: '',
              categoria: '',
              stock: 0));
      _inventory[productId] = producto.stock;
    }
    return _inventory[productId] ?? 0;
  }

  /// Subtotal: suma de todos los items
  double get subtotal {
    return _items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  /// Descuento: 10% si el subtotal es mayor a $100
  double get descuento {
    if (subtotal > 100) {
      return subtotal * 0.10;
    }
    return 0.0;
  }

  /// Impuestos: 12% sobre (Subtotal - Descuento)
  double get impuestos {
    return (subtotal - descuento) * 0.12;
  }

  /// Total: (Subtotal - Descuento) + Impuestos
  double get total {
    return (subtotal - descuento) + impuestos;
  }

  /// Simula una operación de red con delay y posibilidad de error.
  /// Lanza excepción con 20% de probabilidad.
  Future<void> _simulateNetworkOperation() async {
    _isLoading = true;
    notifyListeners();

    // Simular latencia de red (1.5 segundos)
    await Future.delayed(const Duration(milliseconds: 1500));

    final random = Random().nextInt(100);
    if (random < 20) {
      // 20% probabilidad de error
      _isLoading = false;
      notifyListeners();

      // Selección aleatoria del tipo de error
      final errores = [
        'Stock insuficiente',
        'Error de conexión',
        'Producto no disponible',
        'Sesión expirada',
      ];
      throw Exception(errores[Random().nextInt(errores.length)]);
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Agrega un producto al carrito.
  /// Si el producto ya existe, incrementa la cantidad.
  Future<void> addToCart(Producto producto, int cantidad) async {
    await _simulateNetworkOperation();

    final currentStock = getStock(producto.id);

    // Buscar si el producto ya existe en el carrito
    final index = _items.indexWhere((item) => item.producto.id == producto.id);
    int cantidadEnCarrito = 0;

    if (index != -1) {
      cantidadEnCarrito = _items[index].cantidad;
    }

    // Validar stock disponible (Stock Real - Cantidad en Carrito)
    if (cantidad + cantidadEnCarrito > currentStock) {
      throw Exception(
          'Stock insuficiente. Disponible: ${currentStock - cantidadEnCarrito}');
    }

    if (index != -1) {
      _items[index].cantidad += cantidad;
    } else {
      _items.add(CartItem(producto: producto, cantidad: cantidad));
    }

    notifyListeners();
  }

  /// Elimina un producto del carrito por su ID.
  Future<void> removeFromCart(String productId) async {
    await _simulateNetworkOperation();

    _items.removeWhere((item) => item.producto.id == productId);
    notifyListeners();
  }

  /// Actualiza la cantidad de un producto en el carrito.
  /// La cantidad debe estar entre 1 y el stock máximo.
  Future<void> updateQuantity(String productId, int newQuantity) async {
    // Validación de cantidad mínima
    if (newQuantity < 1) {
      throw Exception('Cantidad inválida. Mínimo: 1');
    }

    final currentStock = getStock(productId);

    // Validación de stock máximo
    if (newQuantity > currentStock) {
      throw Exception('Stock insuficiente. Disponible: $currentStock');
    }

    await _simulateNetworkOperation();

    final index = _items.indexWhere((item) => item.producto.id == productId);
    if (index != -1) {
      _items[index].cantidad = newQuantity;
      notifyListeners();
    }
  }

  /// Limpia el carrito y actualiza el inventario (simula checkout).
  Future<void> clearCart() async {
    await _simulateNetworkOperation();

    // Descontar stock del inventario
    for (var item in _items) {
      final currentStock = getStock(item.producto.id);
      _inventory[item.producto.id] = currentStock - item.cantidad;
    }

    _items.clear();
    notifyListeners();
  }
}
