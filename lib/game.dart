import 'dart:math';

class SpaceObject {
  double x;
  double y;
  bool isStar;

  SpaceObject({
    required this.x,
    required this.y,
    required this.isStar,
  });
}

class Game {
  final Random random = Random();

  double playerX = 0.5;
  double playerY = 0.90;

  int score = 0;
  int lives = 3;
  int level = 1;

  bool gameOver = false;
  bool victory = false;

  double speed = 0.30;
  double spawnTime = 0;

  // Duracion del efecto de choque.
  double hitTime = 0;

  List<SpaceObject> objects = [];

  // Movimiento en cuatro direcciones.
  void movePlayer(double movementX, [double movementY = 0]) {
    if (gameOver || victory) return;

    playerX = (playerX + movementX)
        .clamp(0.06, 0.94)
        .toDouble();

    playerY = (playerY + movementY)
        .clamp(0.08, 0.90)
        .toDouble();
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

  // Actualizar el videojuego.
  void update(double dt) {
    // Reducir el tiempo del efecto de choque.
    hitTime = max(0.0, hitTime - dt);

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
      // Detectar colisiones en los dos ejes.
      bool collision =
          (object.x - playerX).abs() < 0.08 &&
          (object.y - playerY).abs() < 0.045;

      if (collision) {
        if (object.isStar) {
          score += 10;
        } else {
          // Evitar perder varias vidas al mismo tiempo.
          if (hitTime <= 0 && lives > 0) {
            lives--;
            hitTime = 0.8;
          }
        }

        return true;
      }

      return object.y > 1.05;
    });

    // Aumentar la dificultad cada 50 puntos.
    level = 1 + score ~/ 50;
    speed = 0.30 + (level - 1) * 0.08;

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
    playerY = 0.90;

    score = 0;
    lives = 3;
    level = 1;

    speed = 0.30;
    spawnTime = 0;
    hitTime = 0;

    gameOver = false;
    victory = false;

    objects.clear();
  }
}