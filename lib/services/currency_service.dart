import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyResult {
  final double converted;
  final double rate;
  final bool isLive;

  const CurrencyResult({
    required this.converted,
    required this.rate,
    required this.isLive,
  });
}

class CurrencyService {
  static const Map<String, double> _usdRates = {
    'USD': 1.0,
    'LKR': 298.5,
    'EUR': 0.92,
    'GBP': 0.79,
    'INR': 84.5,
    'AUD': 1.53,
  };

  static List<String> get supportedCurrencies => _usdRates.keys.toList();

  static Future<CurrencyResult> convert(
    double amount,
    String from,
    String to, {
    http.Client? client,
  }) async {
    if (from == to) {
      return CurrencyResult(converted: amount, rate: 1.0, isLive: true);
    }

    if (from != 'LKR' && to != 'LKR') {
      final c = client ?? http.Client();
      try {
        final uri = Uri.parse(
          'https://api.frankfurter.app/latest?amount=$amount&from=$from&to=$to',
        );
        final res = await c.get(uri).timeout(const Duration(seconds: 6));
        if (res.statusCode == 200) {
          final data = jsonDecode(res.body) as Map<String, dynamic>;
          final converted = (data['rates'][to] as num).toDouble();
          return CurrencyResult(
            converted: converted,
            rate: amount > 0 ? converted / amount : 0,
            isLive: true,
          );
        }
      } catch (_) {
      } finally {
        if (client == null) c.close();
      }
    }

    final fromRate = _usdRates[from] ?? 1.0;
    final toRate = _usdRates[to] ?? 1.0;
    final usdAmount = amount / fromRate;
    final converted = usdAmount * toRate;
    return CurrencyResult(
      converted: converted,
      rate: toRate / fromRate,
      isLive: false,
    );
  }
}
