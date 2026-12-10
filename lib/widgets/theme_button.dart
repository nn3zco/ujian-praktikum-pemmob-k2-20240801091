import 'package:flutter/material.dart';
import '../app_settings.dart';

class ThemeButton extends StatelessWidget {
  const ThemeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Switch(
      value: isDark,
      onChanged: (v) => themeMode.value = v ? ThemeMode.dark : ThemeMode.light,
    );
  }
}