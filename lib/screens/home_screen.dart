import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../models/personaje.dart';
import '../services/dragonball_service.dart';
import '../providers/personajes_provider.dart';
import 'detalle_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final servicio = DragonBallService();

  final buscador = TextEditingController();

  bool mostrarFavoritos = false;

  Future<List<Personaje>>? resultadoBusqueda;

  late final controlador = PagingController<int, Personaje>(
    getNextPageKey: (state) {
      final items = state.items;

      if (state.lastPageIsEmpty) {
        return null;
      }

      if (items.isNotEmpty && items.length % DragonBallService.pageSize != 0) {
        return null;
      }

      return state.nextIntPageKey;
    },
    fetchPage: servicio.obtenerPersonajes,
  );

  @override
  void dispose() {
    controlador.dispose();
    buscador.dispose();
    super.dispose();
  }

  void buscar(String texto) {
    setState(() {
      mostrarFavoritos = false;

      resultadoBusqueda =
          texto.trim().isEmpty ? null : servicio.buscarPersonajes(texto.trim());
    });
  }

  SliverGridDelegate crearGrid() {
    return const SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 260,
      mainAxisExtent: 350,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PersonajesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dragon Ball',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            color: Colors.orange,
            fontSize: 26,
          ),
        ),
        actions: [
          IconButton(
            onPressed: provider.cambiarTema,
            icon: Icon(
              provider.temaOscuro ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
          IconButton(
            onPressed: () {
              setState(() {
                buscador.clear();
                resultadoBusqueda = null;
                mostrarFavoritos = false;
              });

              controlador.refresh();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: buscador,
              onSubmitted: buscar,
              decoration: InputDecoration(
                hintText: 'Buscar guerrero...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: () => buscar(buscador.text),
                  icon: const Icon(Icons.arrow_forward),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        mostrarFavoritos = false;
                        resultadoBusqueda = null;
                        buscador.clear();
                      });
                    },
                    child: const Text('Guerreros'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        mostrarFavoritos = true;
                      });
                    },
                    icon: const Icon(Icons.favorite),
                    label: Text(
                      'Favoritos (${provider.favoritos.length})',
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: construirContenido(provider),
          ),
        ],
      ),
    );
  }

  Widget construirContenido(
    PersonajesProvider provider,
  ) {
    if (mostrarFavoritos) {
      return construirGrid(provider.favoritos);
    }

    if (resultadoBusqueda != null) {
      return FutureBuilder<List<Personaje>>(
        future: resultadoBusqueda,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return cargando();
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('${snapshot.error}'),
            );
          }

          return construirGrid(snapshot.data ?? []);
        },
      );
    }

    return PagingListener(
      controller: controlador,
      builder: (context, state, fetchNextPage) {
        return Column(
          children: [
            Text(
              '${state.items.length} guerreros cargados',
              style: const TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: PagedGridView<int, Personaje>(
                state: state,
                fetchNextPage: fetchNextPage,
                padding: const EdgeInsets.all(12),
                gridDelegate: crearGrid(),
                builderDelegate: PagedChildBuilderDelegate<Personaje>(
                  invisibleItemsThreshold: 1,
                  itemBuilder: (context, personaje, index) {
                    return carta(personaje);
                  },
                  firstPageProgressIndicatorBuilder: (context) => cargando(),
                  newPageProgressIndicatorBuilder: (context) => cargando(),
                  firstPageErrorIndicatorBuilder: (context, error) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(error.toString()),
                          ElevatedButton(
                            onPressed: fetchNextPage,
                            child: const Text('Reintentar'),
                          ),
                        ],
                      ),
                    );
                  },
                  newPageErrorIndicatorBuilder: (context, error) {
                    return Center(
                      child: ElevatedButton(
                        onPressed: fetchNextPage,
                        child: const Text('Reintentar'),
                      ),
                    );
                  },
                  noMoreItemsIndicatorBuilder: (context) {
                    return const Center(
                      child: Text('Coleccion completa'),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget construirGrid(List<Personaje> personajes) {
    if (personajes.isEmpty) {
      return const Center(
        child: Text('No hay personajes disponibles'),
      );
    }

    return Column(
      children: [
        Text('${personajes.length} personajes'),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: crearGrid(),
            itemCount: personajes.length,
            itemBuilder: (context, index) {
              return carta(personajes[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget carta(Personaje p) {
    final provider = context.watch<PersonajesProvider>();

    return Card(
      elevation: 6,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: Colors.amber,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetalleScreen(personaje: p),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF65370F),
                Color(0xFF302019),
                Color(0xFF16161F),
              ],
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '#${p.id}',
                    style: const TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      provider.cambiarFavorito(p);
                    },
                    icon: Icon(
                      provider.esFavorito(p.id)
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color:
                          provider.esFavorito(p.id) ? Colors.red : Colors.amber,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const RadialGradient(
                      colors: [
                        Color(0xFFFFC857),
                        Color(0xFFB75A12),
                        Color(0xFF422513),
                      ],
                    ),
                  ),
                  child: Center(
                    child: CachedNetworkImage(
                      imageUrl: p.imagen,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(
                          color: Colors.amber,
                        ),
                      ),
                      errorWidget: (context, url, error) => const Icon(
                        Icons.image_not_supported,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                p.nombreFormateado,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              Text(
                p.raza,
                style: const TextStyle(
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'KI: ${p.ki}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Ver detalles',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget cargando() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(
              color: Colors.orange,
            ),
            SizedBox(height: 12),
            Text('Cargando energia...'),
          ],
        ),
      ),
    );
  }
}
