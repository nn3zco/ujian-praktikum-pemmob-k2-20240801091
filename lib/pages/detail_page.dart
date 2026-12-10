import 'package:flutter/material.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_store.dart';
import '../widgets/status_badge.dart';
import '../widgets/theme_button.dart';

class DetailPage extends StatelessWidget {
  final FacilityReport report;
  const DetailPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('#$nim3 | ${t.issueDetail}'),
        actions: const [ThemeButton()],
      ),
      body: ValueListenableBuilder(
        valueListenable: reports,
        builder: (context, _, __) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(report.locationTitle,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(report.issueDetail),
            const SizedBox(height: 8),
            Text('${t.facilityType}: ${typeLabel(t, report.facilityType)}'),
            Text('${t.location}: ${report.latitude}, ${report.longitude}'),
            const SizedBox(height: 16),
            Center(child: StatusBadge(report.status)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (final s in FacilityReport.statuses)
                  ChoiceChip(
                    label: Text(statusLabel(t, s)),
                    selected: report.status == s,
                    onSelected: (_) => updateStatus(report, s),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}