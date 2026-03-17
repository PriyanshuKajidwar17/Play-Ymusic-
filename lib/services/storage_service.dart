import 'package:shared_preferences/shared_preferences.dart';

class StorageService {

  Future<void> saveLastSong(String id) async {

    final prefs = await SharedPreferences.getInstance();

    prefs.setString("last_song", id);
  }

  Future<String?> getLastSong() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("last_song");
  }
}