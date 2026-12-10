import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujianpraktikupemob/l10n/app_localizations.dart';
import 'package:ujianpraktikupemob/models/facility_report.dart';
import 'package:ujianpraktikupemob/pages/summary_page.dart';

void main() {
  test('fromJson mengubah data /comments', () {
    final r = FacilityReport.fromJson(
        {'id': 1, 'name': 'Ruang 304', 'body': 'AC mati'});
    expect(r.locationTitle, 'Ruang 304');
    expect(r.issueDetail, 'AC mati');
    expect(r.status, 'Pending');
    expect(FacilityReport.types, contains(r.facilityType));
  });

  test('rekap jumlah laporan per status', () {
    final list = ['Pending', 'Pending', 'Handling', 'Done']
        .map((s) => FacilityReport.fromJson({'id': 1, 'status': s}))
        .toList();
    expect(FacilityReport.countByStatus(list, 'Pending'), 2);
    expect(FacilityReport.countByStatus(list, 'Handling'), 1);
    expect(FacilityReport.countByStatus(list, 'Done'), 1);
  });

  testWidgets('badge status dan judul AppBar', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      locale: Locale('id'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: SummaryPage(),
    ));
    await tester.pumpAndSettle();
    expect(find.textContaining('#091'), findsOneWidget);
    expect(find.text('Menunggu'), findsOneWidget);
    expect(find.text('Ditangani'), findsOneWidget);
    expect(find.text('Selesai'), findsOneWidget);
  });
}