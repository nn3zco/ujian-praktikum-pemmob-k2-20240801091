import 'package:flutter/material.dart';
import '../app_settings.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_store.dart';
import '../widgets/app_drawer.dart';
import '../widgets/status_badge.dart';
import '../widgets/theme_button.dart';

class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('#$nim3 | ${t.reportSummary}'),
        actions: const [ThemeButton()],
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final s in FacilityReport.statuses)
            Card(
              child: ListTile(
                leading: StatusBadge(s),
                trailing: Text(
                  '${FacilityReport.countByStatus(reports.value, s)}',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
            ),
          const SizedBox(height: 16),
          Text(t.language),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'id', label: Text('Indonesia')),
              ButtonSegment(value: 'en', label: Text('English')),
            ],
            selected: {appLocale.value.languageCode},
            onSelectionChanged: (v) => appLocale.value = Locale(v.first),
          ),
          const SizedBox(height: 16),
          const ListTile(
            leading: CircleAvatar(child: Icon(Icons.person)),
            title: Text('Nunezco Esiyuan Setyantoro Adjie'),
            subtitle: Text('NIM: $nim'),
          ),
        ],
      ),
    );
  }
}