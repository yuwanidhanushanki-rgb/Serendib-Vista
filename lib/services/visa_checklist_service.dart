class VisaChecklistService {
  VisaChecklistService._();

  static const Map<String, String> _sriLankaRules = {
    'Sri Lanka':
        'Domestic travel — National Identity Card (NIC) or Driver License only. No visa required!',
    'India':
        'Free 30-day tourist ETA pilot / visa-on-arrival options available — confirm latest ETA portal before departure.',
    'United Kingdom':
        'Electronic Travel Authorization (ETA) required online before arrival (valid 30 days, double entry).',
    'United States':
        'Electronic Travel Authorization (ETA) required online before arrival (valid 30 days).',
    'Germany':
        'ETA required online prior to arrival (or check current visa-free country waiver list).',
    'Australia':
        'ETA required online before travel (valid 30 days, extendable up to 6 months).',
    'Japan':
        'ETA required online — eligible for fee-exempt pilot schemes in selected periods.',
    'France':
        'ETA required online prior to departure; passport must have 6+ months validity.',
    'Maldives': 'Free 30-day Visa on Arrival for Maldivian passport holders.',
  };

  static List<String> get supportedOrigins => _sriLankaRules.keys.toList();

  static String checkRequirement(String originCountry) {
    return _sriLankaRules[originCountry] ??
        'Standard 30-day Sri Lanka Electronic Travel Authorization (ETA) recommended prior to arrival via eta.gov.lk.';
  }

  static List<String> generatePackingList(List<String> categories) {
    final items = <String>{
      'Passport & ETA / NIC',
      'Universal Type D/G Power Adapter',
      'Reusable Water Bottle',
      'Cash in LKR (small notes for tuk-tuks)',
      'Basic First Aid & Mosquito Repellent',
      'Offline Maps & Audio Guides Downloaded',
    };

    if (categories.contains('Heritage') || categories.contains('Culture')) {
      items.addAll([
        'Modest clothing covering shoulders & knees (temples)',
        'Easy slip-on socks for warm temple stone floors',
        'Light cotton sarong or scarf',
      ]);
    }
    if (categories.contains('Hill Country')) {
      items.addAll([
        'Warm fleece / rain jacket (Nuwara Eliya & Ella)',
        'Comfortable trekking shoes with grip',
        'Headlamp for Adam’s Peak sunrise climb',
      ]);
    }
    if (categories.contains('Beach')) {
      items.addAll([
        'Reef-safe SPF 50+ sunscreen',
        'Swimwear & quick-dry towel',
        'Polarized sunglasses & flip-flops',
      ]);
    }
    if (categories.contains('Wildlife')) {
      items.addAll([
        'Binoculars for leopard & bird spotting',
        'Neutral/earth-toned safari clothes',
        'Dust scarf & extra camera battery',
      ]);
    }
    return items.toList();
  }
}
