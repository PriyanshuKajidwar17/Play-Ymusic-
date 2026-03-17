import 'package:flutter/material.dart';
import '../models/song_model.dart';
import '../services/api_service.dart';

class MusicProvider extends ChangeNotifier {

  List<Song> songs = [];

  bool isLoading = false;

  Future<void> loadSongs() async {

    try {

      isLoading = true;
      notifyListeners();

      songs = await ApiService().fetchSongs();

    } catch (e) {

      print("Error loading songs: $e");

    } finally {

      isLoading = false;
      notifyListeners();

    }

  }
}