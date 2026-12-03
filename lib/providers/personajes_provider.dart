import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/personaje.dart';

class PersonajesProvider extends ChangeNotifier {
  final List<Personaje> _favoritos = [];

  bool _temaOscuro = true;

  List<Personaje> get favoritos => List.unmodifiable(_favoritos);

  bool get temaOscuro => _temaOscuro;

  Future<void> inicializar() async {
    final prefs = await SharedPreferences.getInstance();

    _temaOscuro = prefs.getBool('temaOscuro') ?? true;

    final datos = prefs.getString('favoritos');

    if (datos != null) {
      final List lista = jsonDecode(datos);

      _favoritos.clear();

      _favoritos.addAll(
        lista.map((item) => Personaje.fromJson(item)),
      );
    }

    notifyListeners();
  }

  bool esFavorito(int id) {
    return _favoritos.any(
      (personaje) => personaje.id == id,
    );
  }

  Future<void> cambiarFavorito(Personaje personaje) async {
    if (esFavorito(personaje.id)) {
      _favoritos.removeWhere(
        (item) => item.id == personaje.id,
      );
    } else {
      _favoritos.add(personaje);
    }

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'favoritos',
      jsonEncode(
        _favoritos.map((item) => item.toJson()).toList(),
      ),
    );
  }

  Future<void> cambiarTema() async {
    _temaOscuro = !_temaOscuro;

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('temaOscuro', _temaOscuro);
  }
}
