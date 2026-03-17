import 'package:flutter/material.dart';
import '../services/audio_service.dart';

class PlayerProvider extends ChangeNotifier {

  final AudioPlayerService _audioService = AudioPlayerService();

  bool isPlaying = false;

  void playSong(String url) async {
    await _audioService.play(url);
    isPlaying = true;
    notifyListeners();
  }

  void pauseSong() {
    _audioService.pause();
    isPlaying = false;
    notifyListeners();
  }
}