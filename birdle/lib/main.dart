import 'package:flutter/material.dart';
import 'game.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final Game _game = Game();

  bool _submitGuess(String guess) {
    if (_game.didWin || _game.didLose) {
      return false;
    }

    if (!_game.isLegalGuess(guess)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Palabra no permitida. Intenta otra.'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }

    setState(() {
      _game.guess(guess);
    });

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Birdle'),
        centerTitle: true,
        backgroundColor: Colors.green.shade100,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reiniciar juego',
            onPressed: () {
              setState(() {
                _game.resetGame();
              });
            },
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Adivina la palabra',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'Intentos restantes: ${_game.guessesRemaining}',
                ),

                const SizedBox(height: 20),

                for (final word in _game.guesses)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final letter in word)
                        Tile(letter.char, letter.type),
                    ],
                  ),

                const SizedBox(height: 20),

                if (_game.didWin)
                  const Text(
                    '¡Felicidades! Ganaste',
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                else if (_game.didLose)
                  Text(
                    'Perdiste. La palabra era: ${_game.hiddenWord}',
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                else
                  GuessInput(
                    onSubmitGuess: _submitGuess,
                  ),

                const SizedBox(height: 15),

                const Text(
                  'Ingresa una palabra de 5 letras',
                ),

                const SizedBox(height: 15),

                const Text(
                  'Verde: letra correcta\n'
                  'Amarillo: posición incorrecta\n'
                  'Gris: letra no encontrada',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      width: 54,
      height: 54,
      margin: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(5),
        color: switch (hitType) {
          HitType.hit => Colors.green,
          HitType.partial => Colors.yellow,
          HitType.miss => Colors.grey,
          HitType.none => Colors.white,
        },
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class GuessInput extends StatefulWidget {
  const GuessInput({
    super.key,
    required this.onSubmitGuess,
  });

  final bool Function(String) onSubmitGuess;

  @override
  State<GuessInput> createState() => _GuessInputState();
}

class _GuessInputState extends State<GuessInput> {
  final TextEditingController _controller =
      TextEditingController();

  final FocusNode _focusNode = FocusNode();

  void _onSubmit() {
    final guess = _controller.text.trim().toLowerCase();

    if (!RegExp(r'^[a-z]{5}$').hasMatch(guess)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa exactamente 5 letras'),
        ),
      );
      return;
    }

    final accepted = widget.onSubmitGuess(guess);

    if (accepted) {
      _controller.clear();
    }

    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              autofocus: true,
              maxLength: 5,
              decoration: InputDecoration(
                hintText: 'Escribe una palabra',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
              ),
              onSubmitted: (_) => _onSubmit(),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.arrow_circle_up,
              size: 40,
              color: Colors.green,
            ),
            onPressed: _onSubmit,
          ),
        ],
      ),
    );
  }
}