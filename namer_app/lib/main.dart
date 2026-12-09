import 'package:material_ui/material_ui.dart';
import 'package:english_words/english_words.dart';
import 'package:provider/provider.dart';

const Color verde = Color(0xFF417A58);
const Color verdeOscuro = Color(0xFF315D46);
const Color verdeClaro = Color(0xFFEDF5E9);
const Color rosa = Color(0xFFF5BBD1);
const Color rosaClaro = Color(0xFFFCE4EC);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Namer App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: verde,
          ),
          scaffoldBackgroundColor: verdeClaro,
        ),
        home: const MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  var current = WordPair.random();

  final favorites = <WordPair>[];

  void getNext() {
    current = WordPair.random();
    notifyListeners();
  }

  void toggleFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
    } else {
      favorites.add(current);
    }

    notifyListeners();
  }

  void removeFavorite(WordPair pair) {
    favorites.remove(pair);
    notifyListeners();
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() =>
      _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget page;

    switch (selectedIndex) {
      case 0:
        page = const GeneratorPage();
        break;
      case 1:
        page = const FavoritesPage();
        break;
      default:
        throw UnimplementedError();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final pantallaAncha =
            constraints.maxWidth >= 600;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: rosa,
            foregroundColor: verdeOscuro,
            centerTitle: true,
            title: const Text(
              'Namer App',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          body: Row(
            children: [
              if (pantallaAncha)
                NavigationRail(
                  backgroundColor: rosaClaro,
                  extended: constraints.maxWidth >= 850,
                  selectedIndex: selectedIndex,
                  indicatorColor: rosa,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Inicio'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite_border),
                      selectedIcon: Icon(Icons.favorite),
                      label: Text('Favoritos'),
                    ),
                  ],
                  onDestinationSelected: (value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                ),

              Expanded(
                child: page,
              ),
            ],
          ),

          bottomNavigationBar: pantallaAncha
              ? null
              : NavigationBar(
                  backgroundColor: rosaClaro,
                  indicatorColor: rosa,
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: 'Inicio',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.favorite_border),
                      selectedIcon: Icon(Icons.favorite),
                      label: 'Favoritos',
                    ),
                  ],
                ),
        );
      },
    );
  }
}

class GeneratorPage extends StatelessWidget {
  const GeneratorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<MyAppState>();
    final pair = appState.current;

    final isFavorite =
        appState.favorites.contains(pair);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 55,
              color: verde,
            ),

            const SizedBox(height: 15),

            const Text(
              'Generador de nombres',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: verdeOscuro,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Encuentra tu combinación favorita',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: verde,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            BigCard(pair: pair),

            const SizedBox(height: 25),

            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: rosa,
                    foregroundColor: verdeOscuro,
                    padding: const EdgeInsets.all(18),
                  ),
                  onPressed: appState.toggleFavorite,
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                  label: Text(
                    isFavorite ? 'Guardado' : 'Me gusta',
                  ),
                ),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: verde,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(18),
                  ),
                  onPressed: appState.getNext,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Siguiente'),
                ),
              ],
            ),

            const SizedBox(height: 25),

            Text(
              '${appState.favorites.length} nombres guardados',
              style: const TextStyle(
                color: verde,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  final WordPair pair;

  const BigCard({
    super.key,
    required this.pair,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: verde,
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 35,
          vertical: 40,
        ),
        child: Text(
          pair.asLowerCase,
          textAlign: TextAlign.center,
          semanticsLabel:
              '${pair.first} ${pair.second}',
          style: const TextStyle(
            fontSize: 38,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<MyAppState>();

    if (appState.favorites.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 85,
              color: rosa,
            ),
            SizedBox(height: 20),
            Text(
              'Todavía no tienes favoritos',
              style: TextStyle(
                fontSize: 20,
                color: verde,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Guarda los nombres que más te gusten',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 750,
        ),
        child: Column(
          children: [
            const SizedBox(height: 25),

            const Text(
              'Mis favoritos',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: verdeOscuro,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              '${appState.favorites.length} nombres guardados',
              style: const TextStyle(
                color: verde,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: appState.favorites.length,
                itemBuilder: (context, index) {
                  final pair =
                      appState.favorites[index];

                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(
                      bottom: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                    child: ListTile(
                      contentPadding:
                          const EdgeInsets.all(12),
                      leading: const CircleAvatar(
                        backgroundColor: rosaClaro,
                        child: Icon(
                          Icons.favorite,
                          color: verde,
                        ),
                      ),
                      title: Text(
                        pair.asLowerCase,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: verdeOscuro,
                        ),
                      ),
                      trailing: IconButton(
                        tooltip: 'Eliminar favorito',
                        icon: const Icon(
                          Icons.delete_outline,
                          color: verde,
                        ),
                        onPressed: () {
                          appState.removeFavorite(pair);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}