import 'package:flutter/material.dart';
import 'package:the_memory_match_game/ui/widgets/game_options.dart';
import 'package:the_memory_match_game/utils/constants.dart';
import 'package:the_memory_match_game/utils/music_manager.dart';

class StartUpPage extends StatefulWidget {
  const StartUpPage({super.key});

  @override
  State<StartUpPage> createState() => _StartUpPageState();
}

class _StartUpPageState extends State<StartUpPage> {
  @override
  void initState() {
    super.initState();
    // Start background music once
    MusicManager().playBackgroundMusic();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.orange,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                gameTitle,
                style: TextStyle(fontSize: 25, color: Colors.white), // optional: change text to contrast
              ),
              GameOptions(),
            ],
          ),
        ),
      ),
    );
  }
