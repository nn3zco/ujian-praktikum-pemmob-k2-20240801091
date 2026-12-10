import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/facility_report.dart';
import 'api_service.dart';

class StorageService {
  static const _name = 'facility_reports.json';

  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_name');
  }

  Future<void> save(List<FacilityReport> reports) async {
    final text = jsonEncode(reports.map((r) => r.toJson()).toList());
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_name, text);
    } else {
      await (await _file()).writeAsString(text);
    }
  }

  Future<List<FacilityReport>> load() async {
    String? text;
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      text = prefs.getString(_name);
    } else {
      final file = await _file();
      if (await file.exists()) text = await file.readAsString();
    }
    if (text == null) return [];
    final List data = jsonDecode(text);
    return data.map((e) => FacilityReport.fromJson(e)).toList();
  }

  Future<List<FacilityReport>> loadOrFetch() async {
    var reports = await load();
    if (reports.isEmpty) {
      reports = await ApiService().getReports();
      await save(reports);
    }
    return reports;
  }
}