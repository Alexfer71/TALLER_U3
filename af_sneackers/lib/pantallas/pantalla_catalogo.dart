// pantalla_catalogo.dart
import 'package:af_sneackers_application/pantallas/pantalla_detalle_producto.dart';
import 'package:af_sneackers_application/widgets/tarjeta_producto.dart';
import 'package:flutter/material.dart';

class PANTALLA_CATALOGO extends StatelessWidget {
  const PANTALLA_CATALOGO({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista simulada de productos
    final List<Map<String, String>> productos = [
      {
        'nombre': 'Sneaker Urbano Negro',
        'precio': '120',
        'imagen': 'https://picsum.photos/seed/sneaker1/200/300'
      },
      {
        'nombre': 'Runner Rojo',
        'precio': '110',
        'imagen': 'https://picsum.photos/seed/sneaker2/200/300'
      },
      {
        'nombre': 'Classic Blanco',
        'precio': '130',
        'imagen': 'https://picsum.photos/seed/sneaker3/200/300'
      },
      {
        'nombre': 'Low Top Gris',
        'precio': '100',
        'imagen': 'https://picsum.photos/seed/sneaker4/200/300'
      },
      {
        'nombre': 'High Top Negro',
        'precio': '150',
        'imagen': 'https://picsum.photos/seed/sneaker5/200/300'
      },
      {
        'nombre': 'Luz LED Azul',
        'precio': '180',
        'imagen': 'https://picsum.photos/seed/sneaker6/200/300'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Sneakers'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PANTALLA_DETALLE_PRODUCTO(
                    nombre: producto['nombre']!,
                    precio: producto['precio']!,
                    imagenUrl: producto['imagen']!,
                  ),
                ),
              );
            },
            child: TarjetaProducto(
              nombre: producto['nombre']!,
              precio: producto['precio']!,
              imagenUrl: producto['imagen']!,
            ),
          );
        },
      ),
    );
  }
}