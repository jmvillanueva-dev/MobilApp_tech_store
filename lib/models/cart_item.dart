import 'producto.dart';

/// Representa un item en el carrito de compras.
/// Contiene la referencia al producto y la cantidad seleccionada.
class CartItem {
  final Producto producto;
  int cantidad;

  CartItem({
    required this.producto,
    this.cantidad = 1,
  });

  /// Calcula el subtotal del item (precio * cantidad)
  double get subtotal => producto.precio * cantidad;

  /// Crea una copia del item con los valores modificados.
  /// Útil para mantener inmutabilidad al actualizar cantidades.
  CartItem copyWith({int? cantidad}) {
    return CartItem(
      producto: producto,
      cantidad: cantidad ?? this.cantidad,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItem && other.producto.id == producto.id;
  }

  @override
  int get hashCode => producto.id.hashCode;
}
