import 'package:flutter/material.dart';
import '../models/playlist_model.dart';

class PlaylistProvider extends ChangeNotifier {

  List<Playlist> playlists = [];

  void createPlaylist(String name) {

    playlists.add(
        Playlist(name: name, songIds: [])
    );

    notifyListeners();
  }

  void addSong(String playlistName, String songId) {

    final playlist =
    playlists.firstWhere((p) => p.name == playlistName);

    playlist.songIds.add(songId);

    notifyListeners();
  }

  void removeSong(String playlistName, String songId) {

    final playlist =
    playlists.firstWhere((p) => p.name == playlistName);

    playlist.songIds.remove(songId);

    notifyListeners();
  }
}