import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/music_provider.dart';
import '../../widgets/song_card.dart';

class TrendingSection extends StatelessWidget {

  const TrendingSection({super.key});

  @override
  Widget build(BuildContext context) {

    final musicProvider = Provider.of<MusicProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Padding(
          padding: EdgeInsets.all(8),
          child: Text(
            "Trending Songs",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: musicProvider.songs.length,
          itemBuilder: (context, index) {

            final song = musicProvider.songs[index];

            return SongCard(
              song: song,
              onTap: () {},
            );
          },
        )
      ],
    );
  }
}