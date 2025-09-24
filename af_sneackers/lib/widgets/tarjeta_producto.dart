// tarjeta_producto.dart
import 'package:flutter/material.dart';

class TarjetaProducto extends StatelessWidget {
  final String nombre;
  final String precio;
  final String imagenUrl;

  const TarjetaProducto({
    super.key,
    required this.nombre,
    required this.precio,
    this.imagenUrl = 'https://via.placeholder.com/150',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
            child: Image.network(imagenUrl, height: 120, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('\$$precio', style: const TextStyle(color: Colors.red)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}