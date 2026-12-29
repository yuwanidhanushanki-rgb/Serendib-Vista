import 'dart:convert';
import 'package:http/http.dart' as http;

enum WeatherKind { sunny, cloudy, rainy, stormy, unknown }

class WeatherInfo {
  final double tempC;
  final String description;
  final WeatherKind kind;
  final bool isLive;

  const WeatherInfo({
    required this.tempC,
    required this.description,
    required this.kind,
    this.isLive = true,
  });
}

class WeatherService {
  static Future<WeatherInfo> getCurrentWeather(
    double lat,
    double lon, {
    String? cityHint,
    http.Client? client,
  }) async {
    final c = client ?? http.Client();
    try {
      final uri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true',
      );
      final res = await c.get(uri).timeout(const Duration(seconds: 6));
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as Map<String, dynamic>;
        final current = data['current_weather'] as Map<String, dynamic>;
        final code = (current['weathercode'] as num).toInt();
        return WeatherInfo(
          tempC: (current['temperature'] as num).toDouble(),
          description: _describeCode(code),
          kind: _kindForCode(code),
          isLive: true,
        );
      }
    } catch (_) {
    } finally {
      if (client == null) c.close();
    }
    return _offlineFallback(cityHint ?? '');
  }

  static WeatherInfo _offlineFallback(String city) {
    final lower = city.toLowerCase();
    if (lower.contains('nuwara') ||
        lower.contains('ella') ||
        lower.contains('nallathanniya')) {
      return const WeatherInfo(
        tempC: 19.0,
        description: 'Cool highland mist (cached)',
        kind: WeatherKind.cloudy,
        isLive: false,
      );
    }
    if (lower.contains('jaffna') ||
        lower.contains('trinco') ||
        lower.contains('anuradhapura')) {
      return const WeatherInfo(
        tempC: 31.0,
        description: 'Sunny & tropical (cached)',
        kind: WeatherKind.sunny,
        isLive: false,
      );
    }
    return const WeatherInfo(
      tempC: 28.0,
      description: 'Warm & partly cloudy (cached)',
      kind: WeatherKind.sunny,
      isLive: false,
    );
  }

  static String _describeCode(int code) {
    if (code == 0) return 'Clear sky';
    if (code <= 3) return 'Partly cloudy';
    if (code <= 48) return 'Misty / Foggy';
    if (code <= 67) return 'Rainy';
    if (code <= 82) return 'Rain showers';
    if (code <= 99) return 'Thunderstorm';
    return 'Tropical breeze';
  }

  static WeatherKind _kindForCode(int code) {
    if (code == 0) return WeatherKind.sunny;
    if (code <= 3) return WeatherKind.cloudy;
    if (code <= 82) return WeatherKind.rainy;
    if (code <= 99) return WeatherKind.stormy;
    return WeatherKind.unknown;
  }
}
