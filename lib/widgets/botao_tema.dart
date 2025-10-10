import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/theme_controller.dart';

class BotaoTema extends StatelessWidget {
  const BotaoTema({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);

    return IconButton(
      icon: Icon(
        themeController.isDarkMode ? Icons.dark_mode : Icons.light_mode,
        size: 20,
        color: Colors.white,
      ),
      onPressed: () => themeController.toggleTheme(),
    );
  }
}
