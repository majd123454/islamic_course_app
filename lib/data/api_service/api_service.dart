import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {
  final http.Client client;
  ApiService({required this.client});

  Future<List<dynamic>> getAllSurat() async {
    final response = await client.get(Uri.parse('https://equran.id/api/surat'));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load surat: ${response.statusCode}');
    }
  }

  Future<dynamic> getDetailSurat(int nomorSurat) async {
    final response = await client.get(
      Uri.parse('https://equran.id/api/surat/$nomorSurat'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load surat detail: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> getAllZekr() async {
    final response = await client.get(
      Uri.parse("https://ahegazy.github.io/muslimKit/json/azkar_sabah.json"),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load azkar: ${response.statusCode}');
    }
  }
}
