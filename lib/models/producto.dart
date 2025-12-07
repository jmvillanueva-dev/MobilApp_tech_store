class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagenUrl;
  final String categoria;
  final int stock;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagenUrl,
    required this.categoria,
    required this.stock,
  });
}

// Datos de ejemplo para el taller
final List<Producto> productosEjemplo = [
  Producto(
    id: '1',
    nombre: 'Laptop Pro X1',
    descripcion:
        'Potente laptop para profesionales con procesador de última generación.',
    precio: 1299.99,
    imagenUrl: 'https://images.unsplash.com/photo-1525547719571-a2d4ac8945e2?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
    stock: 10,
  ),
  Producto(
    id: '2',
    nombre: 'Auriculares NoiseCancel',
    descripcion: 'Sumérgete en tu música con la mejor cancelación de ruido.',
    precio: 249.99,
    imagenUrl: 'https://plus.unsplash.com/premium_photo-1679513691485-711d030f7e94?q=80&w=1113&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '3',
    nombre: 'Smartwatch Series 5',
    descripcion: 'Tu compañero ideal para la salud y el deporte.',
    precio: 399.99,
    imagenUrl: 'https://images.unsplash.com/photo-1660844817855-3ecc7ef21f12?q=80&w=786&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
    stock: 10,
  ),
  Producto(
    id: '4',
    nombre: 'Tablet Ultra Tab',
    descripcion: 'Diseño ultra delgado y pantalla retina para creadores.',
    precio: 699.99,
    imagenUrl: 'https://images.unsplash.com/photo-1623126908029-58cb08a2b272?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
    stock: 10,
  ),
  Producto(
    id: '5',
    nombre: 'Smart TV 4K 55"',
    descripcion: 'Cine en casa con colores vibrantes y sonido envolvente.',
    precio: 599.99,
    imagenUrl: 'https://images.unsplash.com/photo-1615986200762-a1ed9610d3b1?q=80&w=1171&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
    stock: 10,
  ),
  Producto(
    id: '6',
    nombre: 'Cámara Mirrorless Z',
    descripcion: 'Captura momentos inolvidables con calidad profesional.',
    precio: 899.99,
    imagenUrl: 'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Fotografía',
    stock: 10,
  ),
  Producto(
    id: '7',
    nombre: 'Drone Air Fly',
    descripcion: 'Explora los cielos y graba videos en 4K.',
    precio: 799.99,
    imagenUrl: 'https://plus.unsplash.com/premium_photo-1714618849685-89cad85746b1?q=80&w=1288&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Fotografía',
    stock: 10,
  ),
  Producto(
    id: '8',
    nombre: 'Action Cam Go',
    descripcion: 'Resistente al agua y golpes, para tus aventuras extremas.',
    precio: 299.99,
    imagenUrl: 'https://images.unsplash.com/photo-1625420055396-d61b846ce03c?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Fotografía',
    stock: 10,
  ),
  Producto(
    id: '9',
    nombre: 'Teclado Mecánico RGB',
    descripcion:
        'Experiencia de escritura superior con iluminación personalizable.',
    precio: 129.99,
    imagenUrl: 'https://images.unsplash.com/photo-1727504563741-ed8bd9bf5e4d?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '10',
    nombre: 'Mouse Gaming Pro',
    descripcion: 'Precisión milimétrica para gamers exigentes.',
    precio: 79.99,
    imagenUrl: 'https://images.unsplash.com/photo-1527814050087-3793815479db?q=80&w=1028&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '11',
    nombre: 'Mochila Tech',
    descripcion: 'Protege tus dispositivos con estilo y comodidad.',
    precio: 59.99,
    imagenUrl: 'https://images.unsplash.com/photo-1611010344444-5f9e4d86a6e1?q=80&w=764&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '12',
    nombre: 'Powerbank 20000mAh',
    descripcion: 'Energía para todo el día, carga rápida incluida.',
    precio: 49.99,
    imagenUrl: 'https://images.unsplash.com/photo-1585995603413-eb35b5f4a50b?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '13',
    nombre: 'Consola de Juegos X',
    descripcion: 'La nueva generación de juegos en tu sala.',
    precio: 499.99,
    imagenUrl: 'https://images.unsplash.com/photo-1607853202273-797f1c22a38e?q=80&w=627&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Electrónica',
    stock: 10,
  ),
  Producto(
    id: '14',
    nombre: 'Silla Ergonómica',
    descripcion: 'Comodidad total para largas sesiones de trabajo o juego.',
    precio: 249.99,
    imagenUrl: 'https://images.unsplash.com/photo-1688578735427-994ecdea3ea4?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
  Producto(
    id: '15',
    nombre: 'Control Inalámbrico',
    descripcion: 'Compatible con PC y consolas, diseño ergonómico.',
    precio: 59.99,
    imagenUrl: 'https://images.unsplash.com/photo-1655029164758-51e484f5576b?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    categoria: 'Accesorios',
    stock: 10,
  ),
];
