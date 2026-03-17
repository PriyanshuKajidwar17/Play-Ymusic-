import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/player_provider.dart';

class MiniPlayer extends StatelessWidget {

  final String title;

  const MiniPlayer({super.key, required this.title});

  @override
  Widget build(BuildContext context) {

    final player = Provider.of<PlayerProvider>(context);

    return Container(
      height: 70,
      color: Colors.black,
      padding: const EdgeInsets.all(10),

      child: Row(
        children: [

          const Icon(Icons.music_note),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
          ),

          IconButton(
            icon: Icon(
              player.isPlaying
                  ? Icons.pause
                  : Icons.play_arrow,
              color: Colors.white,
            ),
            onPressed: () {
              if (player.isPlaying) {
                player.pauseSong();
              }
            },
          )
        ],
      ),
    );
  }
}