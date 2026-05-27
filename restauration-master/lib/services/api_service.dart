import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'http://localhost:8000/api'; // ou ton IP locale

  Future<List<Map<String, dynamic>>> fetchDishesByCategory(String category) async {
    final response = await http.get(Uri.parse('$baseUrl/dishes/?category=$category'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Map<String, dynamic>.from(e)).toList();
    } else {
      throw Exception('Erreur lors de la récupération des plats');
    }
  }
}
