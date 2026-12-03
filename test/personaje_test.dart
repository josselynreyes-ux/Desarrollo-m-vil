import 'package:flutter_test/flutter_test.dart';
import 'package:pokemonapi/models/personaje.dart';

void main() {
  final datos = {
    'id': 1,
    'name': 'GOKU',
    'race': 'Saiyan',
    'gender': 'Male',
    'ki': '60000000',
    'maxKi': '90000000',
    'image': 'imagen.png',
    'description': 'Guerrero Saiyan',
    'affiliation': 'Z Fighter',
  };

  test('Convertir JSON a personaje', () {
    final personaje = Personaje.fromJson(datos);

    expect(personaje.id, 1);
    expect(personaje.raza, 'Saiyan');
    expect(personaje.nombre, 'GOKU');
  });

  test('Formatear nombre', () {
    final personaje = Personaje.fromJson(datos);

    expect(personaje.nombreFormateado, 'Goku');
  });

  test('Convertir personaje a JSON', () {
    final personaje = Personaje.fromJson(datos);

    expect(personaje.toJson(), datos);
  });
}
