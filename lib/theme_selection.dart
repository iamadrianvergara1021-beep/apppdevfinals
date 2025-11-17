import 'package:flutter/material.dart';
import 'themes/theme_data.dart';
import 'game_page.dart';
import 'themes/shapes.dart';
import 'themes/colors.dart';
import 'themes/animals.dart';
import 'themes/numbers.dart';

class ThemeSelectionPage extends StatelessWidget {
  const ThemeSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE87A32),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              "FlipKo!",
              style: TextStyle(
                fontSize: 46,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              "THEMES",
              style: TextStyle(
                fontSize: 26,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 40),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 22,
                mainAxisSpacing: 22,
                padding: const EdgeInsets.all(20),
                children: [
                  themeItem(context, shapesTheme, "SHAPES"),
                  themeItem(context, colorsTheme, "COLORS"),
                  themeItem(context, animalsTheme, "ANIMALS"),
                  themeItem(context, numbersTheme, "NUMBERS"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget themeItem(BuildContext ctx, MemoryTheme theme, String label) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.push(
          ctx,
          MaterialPageRoute(
            builder: (_) => GamePage(selectedTheme: theme),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
