import 'package:http/http.dart' as http;
import 'dart:convert';
import '../utils/constants.dart';

class ApiService {
  static final String baseUrl = Constants.baseUrl;

  // Obtener ofertas activas
  static Future<List<dynamic>> getOffers() async {
    final response = await http.get(Uri.parse('$baseUrl/offers/feed'));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error al cargar ofertas');
    }
  }

  // Registro
  static Future<String> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token']; // depende de cómo responde tu backend
    } else {
      throw Exception('Error al registrar usuario');
    }
  }


  // Login
  static Future<String> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['accessToken'];
    } else {
      throw Exception('Credenciales inválidas');
    }
  }

  // Comprar oferta
  static Future<void> purchaseOffer({
    required int offerId,
    required String token,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/purchases?offerId=$offerId'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (response.statusCode != 200) {
      throw Exception('Error al comprar');
    }
  }
}