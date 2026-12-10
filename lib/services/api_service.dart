import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/facility_report.dart';

class ApiService {
  static const _url = 'https://jsonplaceholder.typicode.com/comments';

  Future<List<FacilityReport>> getReports() async {
    final res = await http.get(Uri.parse('$_url?_limit=5'));
    if (res.statusCode != 200) {
      throw Exception('GET gagal: ${res.statusCode}');
    }
    final List data = jsonDecode(res.body);
    return data.map((e) => FacilityReport.fromJson(e)).toList();
  }

  Future<void> createReport(FacilityReport report) async {
    final res = await http.post(
      Uri.parse(_url),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({...report.toJson(), 'postId': 1}),
    );
    if (res.statusCode != 201) {
      throw Exception('POST gagal: ${res.statusCode}');
    }
  }

  Future<void> deleteReport(int id) async {
    final res = await http.delete(Uri.parse('$_url/$id'));
    if (res.statusCode != 200) {
      throw Exception('DELETE gagal: ${res.statusCode}');
    }
  }
}