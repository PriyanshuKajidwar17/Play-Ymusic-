import 'package:flutter/material.dart';
import '../models/song_model.dart';

class SongCard extends StatelessWidget {

  final Song song;
  final VoidCallback onTap;

  const SongCard({
    super.key,
    required this.song,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),

      child: ListTile(

        leading: song.imageUrl.isNotEmpty
            ? Image.network(
          song.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        )
            : const Icon(Icons.music_note, size: 40),

        title: Text(
          song.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(song.artist),

        trailing: const Icon(Icons.play_arrow),

        onTap: onTap,
      ),
    );
  }
}