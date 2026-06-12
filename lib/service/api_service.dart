import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  // Ajusta la URL según tu puerto de .NET
  static const String baseUrl = 'https://localhost:7106/api/Products';

  Future<List<Product>> getProducts() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((p) => Product.fromJson(p)).toList();
    } else {
      throw Exception('Error al cargar productos');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/search?q=$query'));
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((p) => Product.fromJson(p)).toList();
    }
    return [];
  }

  Future<bool> updatePrice(int id, double newPrice) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/$id/price'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'price': newPrice}),
    );
    return response.statusCode == 204;
  }
}
