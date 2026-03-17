import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/playlist_provider.dart';
import '../../widgets/playlist_card.dart';

class PlaylistScreen extends StatelessWidget {

  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<PlaylistProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Playlists"),
      ),

      body: ListView.builder(
        itemCount: provider.playlists.length,
        itemBuilder: (context, index) {

          final playlist = provider.playlists[index];

          return PlaylistCard(
            name: playlist.name,
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          provider.createPlaylist("My Playlist");

        },
        child: const Icon(Icons.add),
      ),
    );
  }
}