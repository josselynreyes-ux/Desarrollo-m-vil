import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/personaje.dart';

class DragonBallService {
  static const String baseUrl = 'https://dragonball-api.com/api/characters';

  static const int pageSize = 5;

  Future<List<Personaje>> obtenerPersonajes(int pagina) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'personajes_pagina_$pagina';

    final url = Uri.parse(
      '$baseUrl?page=$pagina&limit=$pageSize',
    );

    try {
      final response = await http.get(url).timeout(
            const Duration(seconds: 10),
          );

      if (response.statusCode != 200) {
        throw Exception('Error HTTP: ${response.statusCode}');
      }

      final data = jsonDecode(response.body);
      final List items = data['items'];

      final personajes = items.map((item) => Personaje.fromJson(item)).toList();

      await prefs.setString(
        cacheKey,
        jsonEncode(items),
      );

      return personajes;
    } catch (e) {
      final cache = prefs.getString(cacheKey);

      if (cache != null) {
        final List items = jsonDecode(cache);

        return items.map((item) => Personaje.fromJson(item)).toList();
      }

      rethrow;
    }
  }

  Future<List<Personaje>> buscarPersonajes(
    String nombre,
  ) async {
    final url = Uri.parse(baseUrl).replace(
      queryParameters: {'name': nombre},
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Error en la busqueda');
    }

    final data = jsonDecode(response.body);

    final List items = data is List ? data : data['items'];

    return items.map((item) => Personaje.fromJson(item)).toList();
  }

  Future<Map<String, dynamic>> obtenerDetalle(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'detalle_$id';

    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/$id'),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Error al consultar detalle');
      }

      await prefs.setString(cacheKey, response.body);

      return Map<String, dynamic>.from(
        jsonDecode(response.body),
      );
    } catch (e) {
      final cache = prefs.getString(cacheKey);

      if (cache != null) {
        return Map<String, dynamic>.from(
          jsonDecode(cache),
        );
      }

      rethrow;
    }
  }

  // Consultar varios detalles de forma concurrente
  Future<List<Map<String, dynamic>>> obtenerDetalles(
    List<int> ids,
  ) {
    return Future.wait(
      ids.map((id) => obtenerDetalle(id)),
    );
  }
}
