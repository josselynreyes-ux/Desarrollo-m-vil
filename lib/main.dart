import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'game.dart';

void main() {
  runApp(const SpaceEscapeApp());
}

class SpaceEscapeApp extends StatelessWidget {
  const SpaceEscapeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space Escape',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Game game = Game();

  Timer? timer;
  StreamSubscription<AccelerometerEvent>? sensor;

  double acceleration = 0;
  bool started = false;
  bool paused = false;

  @override
  void initState() {
    super.initState();

    // Escuchar el acelerometro del celular.
    sensor = accelerometerEventStream().listen(
      (event) {
        acceleration = event.x;
      },
      onError: (Object error) {
        acceleration = 0;
      },
    );

    // Actualizar el videojuego.
    timer = Timer.periodic(
      const Duration(milliseconds: 16),
      (_) {
        if (!mounted ||
            !started ||
            paused ||
            game.gameOver ||
            game.victory) {
          return;
        }

        setState(() {
          // Evitar movimientos involuntarios pequenos.
          if (acceleration.abs() > 0.3) {
            game.movePlayer(
              (-acceleration * 0.002).clamp(-0.025, 0.025).toDouble(),
            );
          }

          game.update(0.016);
        });
      },
    );
  }

  // Iniciar o reiniciar la partida.
  void startGame() {
    setState(() {
      game.restart();
      started = true;
      paused = false;
    });
  }

  // Controles manuales para probar en computadora.
  void move(double direction) {
    if (!started || paused) return;

    setState(() {
      game.movePlayer(direction);
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    sensor?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101525),

      appBar: AppBar(
        backgroundColor: const Color(0xFF101525),
        centerTitle: true,
        title: const Text(
          'SPACE ESCAPE',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              paused ? Icons.play_arrow : Icons.pause,
            ),
            onPressed: started &&
                    !game.gameOver &&
                    !game.victory
                ? () {
                    setState(() {
                      paused = !paused;
                    });
                  }
                : null,
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Puntuacion, nivel y vidas.
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Puntos: ${game.score}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Nivel: ${game.level}',
                        style: const TextStyle(
                          color: Colors.cyanAccent,
                        ),
                      ),
                    ],
                  ),

                  Row(
                    children: List.generate(
                      3,
                      (index) => Icon(
                        index < game.lives
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.redAccent,
                        size: 27,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Escenario del videojuego.
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF080D19),
                  border: Border.all(
                    color: Colors.blueGrey,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(
                        painter: SpacePainter(game),
                      ),

                      // Pantalla inicial.
                      if (!started)
                        message(
                          'SPACE ESCAPE',
                          'Recoge estrellas y evita meteoritos.\n'
                              'Inclina tu celular para moverte.\n'
                              'Alcanza 200 puntos para ganar.',
                          'JUGAR',
                          startGame,
                        ),

                      // Pantalla de pausa.
                      if (paused)
                        message(
                          'PAUSA',
                          'Partida pausada',
                          'CONTINUAR',
                          () {
                            setState(() {
                              paused = false;
                            });
                          },
                        ),

                      // Pantalla de derrota.
                      if (game.gameOver)
                        message(
                          'GAME OVER',
                          'Puntuacion: ${game.score}',
                          'REINTENTAR',
                          startGame,
                        ),

                      // Pantalla de victoria.
                      if (game.victory)
                        message(
                          '¡VICTORIA!',
                          'Conseguiste ${game.score} puntos.',
                          'VOLVER A JUGAR',
                          startGame,
                        ),
                    ],
                  ),
                ),
              ),
            ),

            // Botones de movimiento manual.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => move(-0.07),
                      child: const Icon(
                        Icons.arrow_back,
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => move(0.07),
                      child: const Icon(
                        Icons.arrow_forward,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Inclina tu celular para mover la nave',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Mensajes de inicio, pausa, victoria y derrota.
  Widget message(
    String title,
    String description,
    String button,
    VoidCallback action,
  ) {
    return Container(
      color: const Color(0xE6080D19),
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.rocket_launch,
                color: Colors.cyanAccent,
                size: 65,
              ),

              const SizedBox(height: 20),

              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.cyanAccent,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: action,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                  foregroundColor: Colors.black,
                ),
                child: Text(button),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Dibujar los elementos del videojuego.
class SpacePainter extends CustomPainter {
  final Game game;

  SpacePainter(this.game);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Fondo de estrellas pequenas.
    paint.color = Colors.white38;

    for (int i = 0; i < 50; i++) {
      double x = ((i * 73) % 100) / 100 * size.width;
      double y = ((i * 37) % 100) / 100 * size.height;

      canvas.drawCircle(
        Offset(x, y),
        1.2,
        paint,
      );
    }

    // Dibujar estrellas y meteoritos.
    for (final object in game.objects) {
      double x = object.x * size.width;
      double y = object.y * size.height;

      if (object.isStar) {
        paint.color = Colors.amber;

        final star = Path()
          ..moveTo(x, y - 14)
          ..lineTo(x + 4, y - 5)
          ..lineTo(x + 14, y - 5)
          ..lineTo(x + 6, y + 2)
          ..lineTo(x + 9, y + 12)
          ..lineTo(x, y + 6)
          ..lineTo(x - 9, y + 12)
          ..lineTo(x - 6, y + 2)
          ..lineTo(x - 14, y - 5)
          ..lineTo(x - 4, y - 5)
          ..close();

        canvas.drawPath(star, paint);
      } else {
        // Meteorito.
        paint.color = Colors.grey;

        canvas.drawCircle(
          Offset(x, y),
          16,
          paint,
        );

        paint.color = Colors.blueGrey.shade700;

        canvas.drawCircle(
          Offset(x - 5, y - 4),
          5,
          paint,
        );

        canvas.drawCircle(
          Offset(x + 6, y + 5),
          3,
          paint,
        );
      }
    }

    // Posicion de la nave.
    double playerX = game.playerX * size.width;
    double playerY = size.height * 0.90;

    // Dibujar la nave.
    paint.color = Colors.cyanAccent;

    final ship = Path()
      ..moveTo(playerX, playerY - 20)
      ..lineTo(playerX - 18, playerY + 16)
      ..lineTo(playerX, playerY + 8)
      ..lineTo(playerX + 18, playerY + 16)
      ..close();

    canvas.drawPath(ship, paint);

    // Fuego de la nave.
    paint.color = Colors.orangeAccent;

    final fire = Path()
      ..moveTo(playerX - 6, playerY + 12)
      ..lineTo(playerX, playerY + 25)
      ..lineTo(playerX + 6, playerY + 12)
      ..close();

    canvas.drawPath(fire, paint);
  }

  @override
  bool shouldRepaint(covariant SpacePainter oldDelegate) {
    return true;
  }
}