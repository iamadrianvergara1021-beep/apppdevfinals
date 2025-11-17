import 'package:flutter/material.dart';
import 'themes/theme_data.dart';

class GamePage extends StatefulWidget {
  final MemoryTheme selectedTheme;

  const GamePage({super.key, required this.selectedTheme});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late List<String> cards;
  List<bool> revealed = [];
  int? firstCardIndex;

  @override
  void initState() {
    super.initState();

    cards = [...widget.selectedTheme.icons, ...widget.selectedTheme.icons];
    cards.shuffle();

    revealed = List<bool>.filled(cards.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.selectedTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: widget.selectedTheme.cardColor,
        title: Text(widget.selectedTheme.name),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: cards.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onCardTap(index),
            child: Container(
              decoration: BoxDecoration(
                color: widget.selectedTheme.cardColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: revealed[index]
                  ? Image.asset(cards[index])
                  : const SizedBox(),
            ),
          );
        },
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
        Future.delayed(const Duration(seconds: 1), () {
          setState(() {
            revealed[first] = false;
            revealed[index] = false;
          });
        });
      }
      firstCardIndex = null;
    }
  }
}
