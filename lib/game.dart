import 'dart:math';

// Representa una estrella o un meteorito.
class SpaceObject {
  double x;
  double y;
  bool isStar;

  SpaceObject({required this.x, required this.y, required this.isStar});
}

// Logica principal del videojuego.
class Game {
  final Random random = Random();

  double playerX = 0.5;

  int score = 0;
  int lives = 3;
  int level = 1;

  bool gameOver = false;
  bool victory = false;

  double speed = 0.30;
  double spawnTime = 0;

  List<SpaceObject> objects = [];

  // Mover la nave horizontalmente.
  void movePlayer(double movement) {
    if (gameOver || victory) return;

    playerX = (playerX + movement).clamp(0.06, 0.94).toDouble();
  }

  // Crear estrellas y meteoritos.
  void createObject() {
    objects.add(
      SpaceObject(
        x: 0.06 + random.nextDouble() * 0.88,
        y: -0.05,
        isStar: random.nextBool(),
      ),
    );
  }

  // Actualizar el juego.
  void update(double dt) {
    if (gameOver || victory) return;

    spawnTime += dt;

    if (spawnTime >= 0.8) {
      createObject();
      spawnTime = 0;
    }

    for (final object in objects) {
      object.y += speed * dt;
    }

    objects.removeWhere((object) {
      // Detectar colision con la nave.
      bool collision =
          (object.x - playerX).abs() < 0.08 && (object.y - 0.90).abs() < 0.045;

      if (collision) {
        if (object.isStar) {
          score += 10;
        } else {
          lives--;
        }

        return true;
      }

      // Eliminar objetos que salen de la pantalla.
      return object.y > 1.05;
    });

    // Aumentar la dificultad cada 50 puntos.
    level = 1 + score ~/ 50;
    speed = 0.30 + (level - 1) * 0.08;

    // Condiciones de derrota y victoria.
    if (lives <= 0) {
      lives = 0;
      gameOver = true;
    } else if (score >= 200) {
      victory = true;
    }
  }

  // Reiniciar la partida.
  void restart() {
    playerX = 0.5;
    score = 0;
    lives = 3;
    level = 1;
    speed = 0.30;
    spawnTime = 0;

    gameOver = false;
    victory = false;

    objects.clear();
  }
}
