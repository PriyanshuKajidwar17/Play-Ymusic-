import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/music_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  String query = "";

  @override
  Widget build(BuildContext context) {

    final musicProvider = Provider.of<MusicProvider>(context);

    final results = musicProvider.songs
        .where((song) =>
        song.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Search")),

      body: Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                hintText: "Search songs...",
              ),
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {

                final song = results[index];

                return ListTile(
                  title: Text(song.title),
                  subtitle: Text(song.artist),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}