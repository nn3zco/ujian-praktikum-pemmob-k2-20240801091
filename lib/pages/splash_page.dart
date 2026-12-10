import 'package:flutter/material.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../widgets/theme_button.dart';
import 'home_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('#$nim3 | ${t.appTitle}'),
        actions: const [ThemeButton()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nunezco Esiyuan Setyantoro Adjie'),
            const Text('NIM: $nim'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              ),
              child: Text(t.enter),
            ),
          ],
        ),
      ),
    );
  }
}