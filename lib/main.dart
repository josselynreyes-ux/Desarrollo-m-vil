import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sensors_plus/sensors_plus.dart';

import 'game.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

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

  double accelerationX = 0;
  double accelerationY = 0;
  double neutralY = 0;

  bool started = false;
  bool paused = false;

  @override
  void initState() {
    super.initState();

    // Leer los ejes X e Y del acelerometro.
    sensor = accelerometerEventStream().listen(
      (event) {
        accelerationX = event.x;
        accelerationY = event.y;
      },
      onError: (Object error) {
        accelerationX = 0;
        accelerationY = neutralY;
      },
    );

    timer = Timer.periodic(
      const Duration(milliseconds: 16),
      (_) {
        if (!mounted || !started || paused) return;

        if ((game.gameOver || game.victory) &&
            game.hitTime <= 0) {
          return;
        }

        setState(() {
          int previousLives = game.lives;

          double x = accelerationX;
          double y = accelerationY - neutralY;

          // Evitar movimientos involuntarios.
          if (x.abs() < 0.3) x = 0;
          if (y.abs() < 0.3) y = 0;

          double movementX =
              (-x * 0.002).clamp(-0.025, 0.025).toDouble();

          double movementY =
              (y * 0.002).clamp(-0.025, 0.025).toDouble();

          game.movePlayer(movementX, movementY);

          game.update(0.016);

          // Vibrar cuando se pierde una vida.
          if (game.lives < previousLives) {
            HapticFeedback.heavyImpact();
          }
        });
      },
    );
  }

  void startGame() {
    setState(() {
      game.restart();

      // Calibrar la posicion vertical del celular.
      neutralY = accelerationY;

      started = true;
      paused = false;
    });
  }

  // Movimiento manual para pruebas.
  void move(double x, double y) {
    if (!started || paused) return;

    setState(() {
      game.movePlayer(x, y);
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
            onPressed:
                started && !game.gameOver && !game.victory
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
            // Puntos, nivel y vidas.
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

            // Escenario.
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF080D19),
                  border: Border.all(
                    color: game.hitTime > 0
                        ? Colors.redAccent
                        : Colors.blueGrey,
                    width: game.hitTime > 0 ? 3 : 1,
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

                      // Mensaje de impacto.
                      if (game.hitTime > 0)
                        const Positioned(
                          top: 20,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Text(
                              '-1 VIDA',
                              style: TextStyle(
                                color: Colors.redAccent,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                      if (!started)
                        message(
                          'SPACE ESCAPE',
                          'Recoge estrellas y evita meteoritos.\n'
                              'Inclina el celular en las cuatro '
                              'direcciones.\n'
                              'Alcanza 200 puntos para ganar.',
                          'JUGAR',
                          startGame,
                        ),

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

                      if (game.gameOver && game.hitTime <= 0)
                        message(
                          'GAME OVER',
                          'Puntuación: ${game.score}',
                          'REINTENTAR',
                          startGame,
                        ),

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

            // Cuatro botones de movimiento.
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: [
                  controlButton(
                    Icons.arrow_back,
                    () => move(-0.07, 0),
                  ),
                  controlButton(
                    Icons.arrow_upward,
                    () => move(0, -0.07),
                  ),
                  controlButton(
                    Icons.arrow_downward,
                    () => move(0, 0.07),
                  ),
                  controlButton(
                    Icons.arrow_forward,
                    () => move(0.07, 0),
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

  Widget controlButton(
    IconData icon,
    VoidCallback action,
  ) {
    return ElevatedButton(
      onPressed: action,
      child: Icon(icon),
    );
  }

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

// Dibujar los elementos del juego.
class SpacePainter extends CustomPainter {
  final Game game;

  SpacePainter(this.game);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Fondo espacial.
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

    // Estrellas y meteoritos.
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
        // Meteorito gris.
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

    // Posicion horizontal y vertical de la nave.
    double playerX = game.playerX * size.width;
    double playerY = game.playerY * size.height;

    // Efecto de explosion.
    if (game.hitTime > 0) {
      double progress = 1 - game.hitTime / 0.8;
      double radius = 20 + progress * 45;

      paint.color = Colors.redAccent.withAlpha(45);

      canvas.drawCircle(
        Offset(playerX, playerY),
        radius,
        paint,
      );

      paint.color = Colors.orangeAccent;
      paint.style = PaintingStyle.stroke;
      paint.strokeWidth = 3;

      canvas.drawCircle(
        Offset(playerX, playerY),
        radius,
        paint,
      );

      // Particulas de la explosion.
      for (int i = 0; i < 12; i++) {
        double angle = i * pi / 6;

        canvas.drawLine(
          Offset(
            playerX + cos(angle) * radius,
            playerY + sin(angle) * radius,
          ),
          Offset(
            playerX + cos(angle) * (radius + 9),
            playerY + sin(angle) * (radius + 9),
          ),
          paint,
        );
      }

      paint.style = PaintingStyle.fill;
    }

    // La nave cambia de color al recibir dano.
    bool flashing =
        game.hitTime > 0 &&
        (game.hitTime * 12).floor().isEven;

    paint.color =
        flashing ? Colors.redAccent : Colors.cyanAccent;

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