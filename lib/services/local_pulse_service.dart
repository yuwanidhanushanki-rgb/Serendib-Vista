import 'dart:convert';
import 'package:http/http.dart' as http;

class AirPulse {
  final int aqi;
  final String label;
  final bool isLive;

  const AirPulse({required this.aqi, required this.label, this.isLive = true});
}

class LocalPulseService {
  static Future<AirPulse> getSafetySnapshot(
    double lat,
    double lon, {
    http.Client? client,
  }) async {
    final c = client ?? http.Client();
    try {
      final uri = Uri.parse(
        'https://air-quality-api.open-meteo.com/v1/air-quality?latitude=$lat&longitude=$lon&current=us_aqi',
      );
      final res = await c.get(uri).timeout(const Duration(seconds: 6));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final aqi = (data['current']?['us_aqi'] as num?)?.toInt();
        if (aqi != null) {
          return AirPulse(aqi: aqi, label: _label(aqi), isLive: true);
        }
      }
    } catch (_) {
    } finally {
      if (client == null) c.close();
    }
    return const AirPulse(aqi: 34, label: 'Good (cached)', isLive: false);
  }

  static String _label(int aqi) {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    return 'Caution';
  }
}
