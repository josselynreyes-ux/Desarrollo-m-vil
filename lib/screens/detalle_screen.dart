import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/personaje.dart';
import '../services/dragonball_service.dart';

class DetalleScreen extends StatefulWidget {
  final Personaje personaje;

  const DetalleScreen({
    super.key,
    required this.personaje,
  });

  @override
  State<DetalleScreen> createState() => _DetalleScreenState();
}

class _DetalleScreenState extends State<DetalleScreen> {
  final servicio = DragonBallService();

  late final Future<Map<String, dynamic>> detalle;

  @override
  void initState() {
    super.initState();

    detalle = servicio.obtenerDetalle(
      widget.personaje.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.personaje;

    return Scaffold(
      appBar: AppBar(
        title: Text(p.nombreFormateado),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 320,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const RadialGradient(
                  colors: [
                    Colors.amber,
                    Colors.deepOrange,
                    Color(0xFF201510),
                  ],
                ),
              ),
              child: CachedNetworkImage(
                imageUrl: p.imagen,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.image_not_supported),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              p.nombreFormateado,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 20),
            dato('Raza', p.raza),
            dato('Genero', p.genero),
            dato('Afiliacion', p.afiliacion),
            dato('Ki', p.ki),
            dato('Ki maximo', p.maxKi),
            const SizedBox(height: 20),
            const Text(
              'Historia del personaje',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              p.descripcion,
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 25),
            const Text(
              'Transformaciones',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),
            FutureBuilder<Map<String, dynamic>>(
              future: detalle,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Text(
                    'Transformaciones no disponibles',
                  );
                }

                final List transformaciones =
                    snapshot.data?['transformations'] ?? [];

                if (transformaciones.isEmpty) {
                  return const Text(
                    'No tiene transformaciones registradas',
                  );
                }

                return Column(
                  children: transformaciones.map((t) {
                    return Card(
                      child: ListTile(
                        leading: CachedNetworkImage(
                          imageUrl: t['image'] ?? '',
                          width: 60,
                          fit: BoxFit.contain,
                          errorWidget: (context, url, error) =>
                              const Icon(Icons.bolt),
                        ),
                        title: Text(t['name'] ?? ''),
                        subtitle: Text(
                          'Ki: ${t['ki']}',
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget dato(String titulo, String valor) {
    return Card(
      child: ListTile(
        title: Text(titulo),
        subtitle: Text(
          valor,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
