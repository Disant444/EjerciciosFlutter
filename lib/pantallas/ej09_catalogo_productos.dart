import 'package:flutter/material.dart';

/// Requisitos 1 y 2: clase Producto con sus propiedades.
class Producto {
  const Producto({
    required this.nombre,
    required this.precio,
    required this.descripcion,
    required this.imagen,
    required this.categoria,
  });

  final String nombre;
  final double precio;
  final String descripcion;
  final String imagen;
  final String categoria;
}

/// Requisito 3: los productos se almacenan en una lista.
const List<Producto> catalogo = <Producto>[
  Producto(
    nombre: 'Computadora portátil',
    precio: 45000,
    descripcion: 'Laptop de 15.6", 16 GB de RAM y 512 GB SSD.',
    imagen: 'assets/img/laptop.png',
    categoria: 'Computadoras',
  ),
  Producto(
    nombre: 'Teléfono móvil',
    precio: 28000,
    descripcion: 'Pantalla de 6.5", cámara triple y batería de larga duración.',
    imagen: 'assets/img/telefono.png',
    categoria: 'Telefonía',
  ),
  Producto(
    nombre: 'Audífonos',
    precio: 3500,
    descripcion: 'Audífonos inalámbricos con cancelación de ruido.',
    imagen: 'assets/img/audifonos.png',
    categoria: 'Accesorios',
  ),
  Producto(
    nombre: 'Teclado',
    precio: 2200,
    descripcion: 'Teclado mecánico retroiluminado en español.',
    imagen: 'assets/img/teclado.png',
    categoria: 'Accesorios',
  ),
  Producto(
    nombre: 'Reloj inteligente',
    precio: 9800,
    descripcion: 'Monitor de ritmo cardíaco, pasos y notificaciones.',
    imagen: 'assets/img/reloj.png',
    categoria: 'Wearables',
  ),
];

/// Ejercicio 9: Catálogo básico de productos.
class CatalogoProductos extends StatelessWidget {
  const CatalogoProductos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('9. Catálogo de productos'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Requisito 4: el catálogo se muestra con ListView.builder.
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: catalogo.length,
        itemBuilder: (BuildContext context, int index) {
          final Producto producto = catalogo[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              // Requisitos 6 y 7: navegar enviando el producto seleccionado.
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => DetalleProducto(producto: producto),
                ),
              ),
              child: Row(
                children: <Widget>[
                  // Requisito 5: imagen, nombre y precio en cada tarjeta.
                  Image.asset(
                    producto.imagen,
                    width: 110,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          producto.nombre,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'RD\$ ${producto.precio.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 15,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Segunda pantalla con los detalles completos del producto.
class DetalleProducto extends StatelessWidget {
  const DetalleProducto({super.key, required this.producto});

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(producto.imagen, height: 220, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          Text(
            producto.nombre,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Chip(label: Text(producto.categoria)),
          const SizedBox(height: 8),
          Text(
            'RD\$ ${producto.precio.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(producto.descripcion, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 32),
          // Requisito 8: botón para regresar al catálogo.
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Regresar al catálogo'),
          ),
        ],
      ),
    );
  }
}
