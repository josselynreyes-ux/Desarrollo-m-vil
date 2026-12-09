import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'summary.dart';

const Color verde = Color(0xFF417A58);
const Color verdeClaro = Color(0xFFEDF5E9);
const Color verdeOscuro = Color(0xFF315D46);
const Color rosa = Color(0xFFF5BBD1);
const Color rosaClaro = Color(0xFFFCE4EC);
const Color rosaOscuro = Color(0xFFA34C70);

void main() {
  runApp(const MainApp());
}

class ArticleModel {
  Future<Summary> getRandomArticleSummary() async {
    final uri = Uri.https(
      'es.wikipedia.org',
      '/api/rest_v1/page/random/summary',
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Error al consultar Wikipedia');
    }

    return Summary.fromJson(
      jsonDecode(utf8.decode(response.bodyBytes))
          as Map<String, Object?>,
    );
  }
}

class ArticleViewModel extends ChangeNotifier {
  final ArticleModel _model = ArticleModel();

  Summary? article;
  bool loading = false;
  String? error;
  bool _disposed = false;

  Future<void> loadArticle() async {
    if (loading || _disposed) return;

    loading = true;
    error = null;
    notifyListeners();

    try {
      article = await _model.getRandomArticleSummary();
    } catch (e) {
      error = 'No se pudo cargar el artículo: $e';
    } finally {
      loading = false;

      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wikipedia Reader',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: verde,
        ),
        scaffoldBackgroundColor: verdeClaro,
        useMaterial3: true,
      ),
      home: const ArticleView(),
    );
  }
}

class ArticleView extends StatefulWidget {
  const ArticleView({super.key});

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  final ArticleViewModel viewModel = ArticleViewModel();

  @override
  void initState() {
    super.initState();
    viewModel.loadArticle();
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: rosa,
        foregroundColor: verdeOscuro,
        centerTitle: true,
        toolbarHeight: 85,
        title: const Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.menu_book_rounded),
                SizedBox(width: 10),
                Text(
                  'Wikipedia Reader',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(
              'Descubre algo nuevo cada día',
              style: TextStyle(
                fontSize: 13,
                color: rosaOscuro,
              ),
            ),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, child) {
          if (viewModel.loading) {
            return const Center(
              child: CircularProgressIndicator(
                color: verde,
              ),
            );
          }

          if (viewModel.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  viewModel.error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: rosaOscuro,
                  ),
                ),
              ),
            );
          }

          final article = viewModel.article;

          if (article == null) {
            return const Center(
              child: Text('No hay artículos disponibles'),
            );
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 750,
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  20, 25, 20, 100,
                ),
                child: Card(
                  color: Colors.white,
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        if (article.thumbnail != null)
                          Center(
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(18),
                              child: Image.network(
                                article.thumbnail!.source,
                                height: 280,
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.image_not_supported,
                                    size: 80,
                                    color: verde,
                                  );
                                },
                              ),
                            ),
                          ),

                        const SizedBox(height: 20),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: rosaClaro,
                            borderRadius:
                                BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Artículo aleatorio',
                            style: TextStyle(
                              color: rosaOscuro,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          article.titles.normalized,
                          style: const TextStyle(
                            fontSize: 30,
                            color: verdeOscuro,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          article.description ?? '',
                          style: const TextStyle(
                            fontSize: 18,
                            color: rosaOscuro,
                            fontStyle: FontStyle.italic,
                          ),
                        ),

                        const Divider(
                          height: 35,
                          color: verde,
                        ),

                        Text(
                          article.extract,
                          textAlign: TextAlign.justify,
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.7,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Center(
                          child: Text(
                            'Fuente: Wikipedia en español',
                            style: TextStyle(
                              fontSize: 12,
                              color: verde,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
      floatingActionButton: ListenableBuilder(
        listenable: viewModel,
        builder: (context, child) {
          return FloatingActionButton.extended(
            backgroundColor: verde,
            foregroundColor: Colors.white,
            onPressed: viewModel.loading
                ? null
                : viewModel.loadArticle,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text(
              'Nuevo artículo',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }
}