import 'package:flutter/material.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../pages/form_page.dart';
import '../pages/summary_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _open(BuildContext context, Widget? page) {
    final nav = Navigator.of(context);
    nav.popUntil((route) => route.isFirst);
    if (page != null) {
      nav.push(MaterialPageRoute(builder: (_) => page));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text('Nunezco\nNIM: $nim')),
          ListTile(
            leading: const Icon(Icons.home),
            title: Text(t.appTitle),
            onTap: () => _open(context, null),
          ),
          ListTile(
            leading: const Icon(Icons.add),
            title: Text(t.submitReport),
            onTap: () => _open(context, const FormPage()),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: Text(t.reportSummary),
            onTap: () => _open(context, const SummaryPage()),
          ),
        ],
      ),
    );
  }
}