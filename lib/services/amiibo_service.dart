import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/model_amiibo.dart';

class AmiiboService {
  static const String _baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  Future<List<Amiibo>> fetchAllAmiibos() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        // Parsing JSON Response
        final data = json.decode(response.body);

        // Response API Amiibo memiliki kunci 'amiibo' yang berisi list data
        final List amiiboList = data['amiibo'] as List;

        // Mapping list JSON menjadi list objek Amiibo
        return amiiboList.map((json) => Amiibo.fromJson(json)).toList();
      } else {
        // Tangani error jika status code bukan 200
        throw Exception(
          'Failed to load Amiibos. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      // Tangani error koneksi atau parsing
      throw Exception('Error fetching data: $e');
    }
  }
}
