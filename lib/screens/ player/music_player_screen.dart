import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/player_provider.dart';

class MusicPlayerScreen extends StatelessWidget {

  final String title;
  final String artist;
  final String image;

  const MusicPlayerScreen({
    super.key,
    required this.title,
    required this.artist,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {

    final player = Provider.of<PlayerProvider>(context);

    return Scaffold(
      appBar: AppBar(),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.network(
            image,
            height: 250,
          ),

          const SizedBox(height: 30),

          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          Text(artist),

          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              IconButton(
                iconSize: 40,
                icon: const Icon(Icons.skip_previous),
                onPressed: () {},
              ),

              IconButton(
                iconSize: 60,
                icon: Icon(
                  player.isPlaying
                      ? Icons.pause_circle
                      : Icons.play_circle,
                ),
                onPressed: () {},
              ),

              IconButton(
                iconSize: 40,
                icon: const Icon(Icons.skip_next),
                onPressed: () {},
              ),
            ],
          )
        ],
      ),
    );
  }
}