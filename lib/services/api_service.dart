import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/song_model.dart';

class ApiService {

  final String baseUrl =
      "https://itunes.apple.com/search?term=pop&entity=song&limit=20";

  Future<List<Song>> fetchSongs() async {

    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      List results = data["results"];

      return results.map((song) {
        return Song.fromJson(song);
      }).toList();

    } else {

      throw Exception("Failed to load songs");

    }
  }
}