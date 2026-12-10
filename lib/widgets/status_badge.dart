import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

String statusLabel(AppLocalizations t, String s) =>
    s == 'Done' ? t.done : (s == 'Handling' ? t.handling : t.pending);

String typeLabel(AppLocalizations t, String s) => s == 'Cleanliness'
    ? t.cleanliness
    : (s == 'Electricity' ? t.electricity : t.classroom);

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final color = status == 'Done'
        ? Colors.green
        : (status == 'Handling' ? Colors.blue : Colors.red);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        statusLabel(AppLocalizations.of(context)!, status),
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}