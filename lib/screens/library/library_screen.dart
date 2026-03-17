import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {

  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Library"),
      ),

      body: ListView(
        children: const [

          ListTile(
            leading: Icon(Icons.favorite),
            title: Text("Favorites"),
          ),

          ListTile(
            leading: Icon(Icons.playlist_play),
            title: Text("Playlists"),
          ),

          ListTile(
            leading: Icon(Icons.history),
            title: Text("Recently Played"),
          ),
        ],
      ),
    );
  }
}