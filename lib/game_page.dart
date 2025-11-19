import 'package:flutter/material.dart';
import 'themes/theme_data.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';
import 'package:the_memory_match_game/utils/music_manager.dart';
import 'package:the_memory_match_game/utils/sfx_manager.dart';

class GamePage extends StatefulWidget {
  final MemoryTheme selectedTheme;
  const GamePage({super.key, required this.selectedTheme});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  late List<String> cards;
  List<bool> revealed = [];
  int? firstCardIndex;

  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();

    MusicManager().playBackgroundMusic();

    cards = [...widget.selectedTheme.icons, ...widget.selectedTheme.icons];
    cards.shuffle();

    revealed = List<bool>.filled(cards.length, false);

    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.selectedTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: widget.selectedTheme.cardColor,
        title: Text(widget.selectedTheme.name),
      ),
      body: Stack(
        children: [
          GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: cards.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 120,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () => onCardTap(index),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder: (child, animation) {
                    final rotate = Tween(begin: pi, end: 0.0).animate(animation);
                    return AnimatedBuilder(
                      animation: rotate,
                      child: child,
                      builder: (context, widgetChild) {
                        final isUnder =
                        (ValueKey(revealed[index]) != widgetChild!.key);
                        var tilt = (animation.value - 0.5).abs() - 0.5;
                        tilt *= isUnder ? -0.003 : 0.003;
                        return Transform(
                          transform: Matrix4.rotationY(rotate.value)
                            ..setEntry(3, 0, tilt),
                          alignment: Alignment.center,
                          child: widgetChild,
                        );
                      },
                    );
                  },
                  child: revealed[index] ? _buildFront(index) : _buildBack(index),
                ),
              );
            },
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.red,
                Colors.blue,
                Colors.green,
                Colors.yellow,
                Colors.orange,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFront(int index) {
    return Container(
      key: const ValueKey(true),
      decoration: BoxDecoration(
        color: widget.selectedTheme.cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Image.asset(
              cards[index],
              width: constraints.maxWidth * 0.8,
              height: constraints.maxHeight * 0.8,
              fit: BoxFit.contain,
            );
          },
        ),
      ),
    );
  }

  Widget _buildBack(int index) {
    return Container(
      key: const ValueKey(false),
      decoration: BoxDecoration(
        color: widget.selectedTheme.cardColor.withOpacity(0.9),
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  void onCardTap(int index) {
    if (revealed[index]) return;

    setState(() => revealed[index] = true);

    if (firstCardIndex == null) {
      firstCardIndex = index;
    } else {
      final first = firstCardIndex!;
      if (cards[first] != cards[index]) {
        SfxManager().playWrong();
        Future.delayed(const Duration(milliseconds: 700), () {
          setState(() {
            revealed[first] = false;
            revealed[index] = false;
          });
        });
      } else {
        SfxManager().playCorrect();
      }
      firstCardIndex = null;
    }

    if (revealed.every((e) => e)) {
      _confettiController.play();
    }
  }
}
