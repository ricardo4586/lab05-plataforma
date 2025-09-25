
class Producto {
  int? id;
  String nombre;
  double precio;
  int cantidad;
  String fecha;

  Producto({
    this.id,
    required this.nombre,
    required this.precio,
    required this.cantidad,
    required this.fecha,
  });

  double get subtotal => precio * cantidad;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'precio': precio,
      'cantidad': cantidad,
      'fecha': fecha,
    };
  }

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'],
      nombre: map['nombre'],
      precio: map['precio'],
      cantidad: map['cantidad'],
      fecha: map['fecha'],
    );
  }
}