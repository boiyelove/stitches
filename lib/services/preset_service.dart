import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/schedule_preset.dart';
import '../config/app_config.dart';

class PresetService {
  final String baseUrl = AppConfig.apiBaseUrl;

  Future<List<SchedulePreset>> getPresets() async {
    final response = await http.get(Uri.parse('$baseUrl/presets'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => SchedulePreset.fromJson(json)).toList();
    }
    throw Exception('Failed to load presets');
  }

  Future<SchedulePreset> createPreset(String name, String relativeTime) async {
    final response = await http.post(
      Uri.parse('$baseUrl/presets'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'name': name, 'relative_time': relativeTime}),
    );
    if (response.statusCode == 200) {
      return SchedulePreset.fromJson(json.decode(response.body));
    }
    throw Exception('Failed to create preset');
  }

  Future<void> deletePreset(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/presets/$id'));
    if (response.statusCode != 200) {
      throw Exception('Failed to delete preset');
    }
  }
}
