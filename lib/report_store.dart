import 'package:flutter/material.dart';
import 'models/facility_report.dart';
import 'services/api_service.dart';
import 'services/storage_service.dart';

final reports = ValueNotifier<List<FacilityReport>>([]);

Future<void> loadReports() async =>
    reports.value = await StorageService().loadOrFetch();

Future<void> addReport(FacilityReport r) async {
  await ApiService().createReport(r);
  reports.value = [r, ...reports.value];
  await StorageService().save(reports.value);
}

Future<void> deleteReport(int id) async {
  await ApiService().deleteReport(id);
  reports.value = reports.value.where((r) => r.id != id).toList();
  await StorageService().save(reports.value);
}

Future<void> updateStatus(FacilityReport r, String status) async {
  r.status = status;
  reports.value = [...reports.value];
  await StorageService().save(reports.value);
}