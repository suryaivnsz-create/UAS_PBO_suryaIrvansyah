import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/disaster.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // READ
  Future<List<Disaster>> getDisasters() async {
    final response = await http.get(Uri.parse('$baseUrl/disasters'));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((e) => Disaster.fromJson(e)).toList();
    } else {
      throw Exception('Gagal load data');
    }
  }

  // CREATE
  Future<void> addDisaster(Map<String, String> data) async {
    await http.post(
      Uri.parse('$baseUrl/disasters'),
      body: data,
    );
  }

  // UPDATE
  Future<void> updateDisaster(int id, Map<String, String> data) async {
    await http.put(
      Uri.parse('$baseUrl/disasters/$id'),
      body: data,
    );
  }

  // DELETE
  Future<void> deleteDisaster(int id) async {
    await http.delete(
      Uri.parse('$baseUrl/disasters/$id'),
    );
  }
}