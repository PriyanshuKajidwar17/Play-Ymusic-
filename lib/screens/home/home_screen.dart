import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/music_provider.dart';
import '../../providers/player_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() =>
        Provider.of<MusicProvider>(context, listen: false)
            .loadSongs());
  }

  @override
  Widget build(BuildContext context) {

    final musicProvider = Provider.of<MusicProvider>(context);

    return Scaffold(

      backgroundColor: const Color(0xff0F2027),

      body: SafeArea(

        child: musicProvider.isLoading
            ? const Center(child: CircularProgressIndicator())

            : ListView(
          padding: const EdgeInsets.all(16),

          children: [

            /// Title
            const Text(
              "New Releases",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            /// Horizontal music cards
            SizedBox(
              height: 140,

              child: ListView.builder(

                scrollDirection: Axis.horizontal,

                itemCount: musicProvider.songs.length,

                itemBuilder: (context, index) {

                  final song =
                  musicProvider.songs[index];

                  return GestureDetector(

                    onTap: () {

                      Provider.of<PlayerProvider>(
                        context,
                        listen: false,
                      ).playSong(song.audioUrl);

                    },

                    child: Container(

                      width: 120,

                      margin:
                      const EdgeInsets.only(right: 12),

                      child: Column(

                        children: [

                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(10),

                            child: Image.network(
                              song.imageUrl,
                              height: 90,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            song.title,
                            overflow:
                            TextOverflow.ellipsis,
                          ),

                          Text(
                            song.artist,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 11,
                            ),
                            overflow:
                            TextOverflow.ellipsis,
                          ),

                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            /// Recently Played
            const Text(
              "Recently Play",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            ListView.builder(

              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              itemCount: musicProvider.songs.length,

              itemBuilder: (context, index) {

                final song =
                musicProvider.songs[index];

                return ListTile(

                  leading: Image.network(
                    song.imageUrl,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),

                  title: Text(song.title),

                  subtitle: Text(song.artist),

                  trailing:
                  const Icon(Icons.play_arrow),

                  onTap: () {

                    Provider.of<PlayerProvider>(
                      context,
                      listen: false,
                    ).playSong(song.audioUrl);

                  },
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}