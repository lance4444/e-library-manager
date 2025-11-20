import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sponsor.dart';

class SponsorService {
  static const String apiUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<Sponsor>> getSponsors() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Sponsor.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load sponsors: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching sponsors: $e');
    }
  }
}
