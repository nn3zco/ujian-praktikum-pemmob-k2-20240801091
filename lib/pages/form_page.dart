import 'package:flutter/material.dart';
import '../config.dart';
import '../l10n/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_store.dart';
import '../services/location_service.dart';
import '../widgets/status_badge.dart';
import '../widgets/theme_button.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _detail = TextEditingController();
  String _type = FacilityReport.types.first;
  ({double lat, double lng})? _position;
  bool _loading = false;

  @override
  void dispose() {
    _title.dispose();
    _detail.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    setState(() => _loading = true);
    final pos = await LocationService().getLocation();
    if (!mounted) return;
    setState(() {
      _position = pos;
      _loading = false;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final message = AppLocalizations.of(context)!.saved;
    setState(() => _loading = true);
    try {
      final pos = _position ?? await LocationService().getLocation();
      await addReport(FacilityReport(
        id: DateTime.now().millisecondsSinceEpoch,
        locationTitle: '[$nim] ${_title.text.trim()}',
        issueDetail: _detail.text.trim(),
        facilityType: _type,
        latitude: pos.lat,
        longitude: pos.lng,
      ));
      messenger.showSnackBar(SnackBar(content: Text(message)));
      if (mounted) navigator.pop();
    } catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('$e')));
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _check(String? v) => (v == null || v.trim().isEmpty)
      ? AppLocalizations.of(context)!.requiredField
      : null;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text('#$nim3 | ${t.submitReport}'),
        actions: const [ThemeButton()],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _title,
              decoration: InputDecoration(labelText: t.locationTitle),
              validator: _check,
            ),
            TextFormField(
              controller: _detail,
              decoration: InputDecoration(labelText: t.issueDetail),
              maxLines: 3,
              validator: _check,
            ),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: InputDecoration(labelText: t.facilityType),
              items: [
                for (final type in FacilityReport.types)
                  DropdownMenuItem(value: type, child: Text(typeLabel(t, type))),
              ],
              onChanged: (v) => _type = v!,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _loading ? null : _getLocation,
              icon: const Icon(Icons.my_location),
              label: Text(t.getLocation),
            ),
            if (_position != null)
              Text('${t.location}: ${_position!.lat}, ${_position!.lng}'),
            const SizedBox(height: 16),
            if (_loading)
              const Center(child: CircularProgressIndicator())
            else
              FilledButton(onPressed: _submit, child: Text(t.submitReport)),
          ],
        ),
      ),
    );
  }
}