import 'package:flutter_test/flutter_test.dart';
import 'package:space_escape/game.dart';

void main() {
  test('El juego comienza con tres vidas', () {
    final game = Game();

    expect(game.lives, 3);
    expect(game.score, 0);
    expect(game.level, 1);
  });

  test('La nave se mueve correctamente', () {
    final game = Game();

    game.movePlayer(0.1);

    expect(game.playerX, closeTo(0.6, 0.001));
  });

  test('Atrapar una estrella suma puntos', () {
    final game = Game();

    game.objects.add(
      SpaceObject(
        x: game.playerX,
        y: 0.90,
        isStar: true,
      ),
    );

    game.update(0);

    expect(game.score, 10);
  });

  test('Un meteorito quita una vida', () {
    final game = Game();

    game.objects.add(
      SpaceObject(
        x: game.playerX,
        y: 0.90,
        isStar: false,
      ),
    );

    game.update(0);

    expect(game.lives, 2);
  });

  test('Reiniciar restablece la partida', () {
    final game = Game();

    game.score = 100;
    game.lives = 1;

    game.restart();

    expect(game.score, 0);
    expect(game.lives, 3);
  });
}