import 'package:flutter/material.dart';
import 'package:the_memory_match_game/ui/widgets/web/game_board.dart';
import 'package:the_memory_match_game/ui/widgets/mobile/game_board_mobile.dart';
import 'package:the_memory_match_game/utils/music_manager.dart';

class MemoryMatchPage extends StatelessWidget {
  const MemoryMatchPage({
    required this.gameLevel,
    super.key,
  });

  final int gameLevel;

  @override
  Widget build(BuildContext context) {

    MusicManager().playBackgroundMusic();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: ((context, constraints) {
            if (constraints.maxWidth > 720) {
              return GameBoard(gameLevel: gameLevel);
            } else {
              return GameBoardMobile(gameLevel: gameLevel);
            }
          }),
        ),
      ),
    );
  }
}
