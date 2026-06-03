import 'package:appdarkmode/main.dart';
import 'package:appdarkmode/service/theme_service.dart';
import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // final themeProvider = context.watch<ThemeProvider>();

    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Icon(
              Icons.home,
              color: currentIndex == 0
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
            onPressed: () => onTap(0),
          ),

          IconButton(
            icon: Icon(
              Icons.person,
              color: currentIndex == 1
                  ? Theme.of(context).colorScheme.primary
                  : null,
            ),
            onPressed: () => onTap(1),
          ),

          IconButton(
            icon: Icon(
              themeNotifier.value == ThemeMode.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            onPressed: () async {
              await toggleTheme();
            },
          ),
        ],
      ),
    );
  }
}
