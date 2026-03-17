import 'package:flutter/material.dart';

class PlaylistCard extends StatelessWidget {

  final String name;

  const PlaylistCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(
        leading: const Icon(Icons.queue_music),
        title: Text(name),
      ),
    );
  }
}