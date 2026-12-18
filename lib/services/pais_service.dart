
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pais.dart';

class PaisService {
  static const String urlBase =
      'https://api.restcountries.com/countries/v5?limit=25';

  // Coloca aquí tu nueva API Key.
  static const String apiKey = 'rc_live_6d12cd94bf84430995ff7b3a447af0f9';

  Future<List<Pais>> obtenerPaises() async {
    final uri = Uri.parse(urlBase);

    final headers = {
      'Accept': 'application/json',
      'Authorization': 'Bearer $apiKey',
    };

    final respuesta = await http.get(
      uri,
      headers: headers,
    ).timeout(const Duration(seconds: 20));

    if (respuesta.statusCode != 200) {
      throw Exception(
        'Error del servicio: ${respuesta.statusCode}',
      );
    }

    final dynamic datos =
        jsonDecode(utf8.decode(respuesta.bodyBytes));

    final List<dynamic> lista =
        datos['data']['objects'];

    return lista
        .whereType<Map<String, dynamic>>()
        .map((json) => Pais.fromJson(json))
        .toList();
  }
}
