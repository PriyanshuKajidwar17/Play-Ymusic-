import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/music_provider.dart';
import 'providers/player_provider.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) => MusicProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => PlayerProvider(),
        ),

      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Play Ymusic",
        theme: ThemeData.dark(),
        home: const MainScreen(),
      ),
    );
  }
}