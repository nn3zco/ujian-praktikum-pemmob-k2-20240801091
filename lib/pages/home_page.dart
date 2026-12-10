import 'package:flutter/material.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_store.dart';
import '../widgets/app_drawer.dart';
import '../widgets/status_badge.dart';
import '../widgets/theme_button.dart';
import 'detail_page.dart';
import 'form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<void> _loading = loadReports();

  void _push(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  Future<void> _delete(FacilityReport r) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context)!.deleted;
    try {
      await deleteReport(r.id);
      messenger.showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('#$nim3 | ${t.appTitle}'),
        actions: const [ThemeButton()],
      ),
      drawer: const AppDrawer(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _push(const FormPage()),
        icon: const Icon(Icons.add),
        label: Text(t.submitReport),
      ),
      body: FutureBuilder<void>(
        future: _loading,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: IconButton(
                icon: const Icon(Icons.refresh, size: 48),
                onPressed: () => setState(() => _loading = loadReports()),
              ),
            );
          }
          return ValueListenableBuilder(
            valueListenable: reports,
            builder: (context, list, _) => GridView.builder(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 80),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
              ),
              itemCount: list.length,
              itemBuilder: (context, i) {
                final r = list[i];
                return Card(
                  child: InkWell(
                    onTap: () => _push(DetailPage(report: r)),
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.locationTitle,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          Text(typeLabel(t, r.facilityType)),
                          const Spacer(),
                          StatusBadge(r.status),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              icon: const Icon(Icons.delete),
                              tooltip: t.delete,
                              onPressed: () => _delete(r),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}