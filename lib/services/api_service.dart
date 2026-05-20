import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/show_model.dart'; 

class ApiService {
  static const String baseUrl = 'https://www.freetogame.com/api';

  static Future<List<Show>> fetchShows() async {
    
    final response = await http.get(Uri.parse('$baseUrl/games')); 
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((json) => Show.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar game');
    }
  }

  static Future<Show> fetchShowDetails(int id) async {
    
    final response = await http.get(Uri.parse('$baseUrl/game?id=$id')); 
    if (response.statusCode == 200) {
      return Show.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail game');
    }
  }
}