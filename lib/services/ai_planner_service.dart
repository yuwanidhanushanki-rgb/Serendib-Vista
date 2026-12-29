import '../data/sri_lanka_seed_data.dart';
import '../models/trip.dart';

class AiPlannerService {
  AiPlannerService._();

  static const List<String> quickPrompts = [
    'Plan a 5-day budget Sri Lanka trip',
    'Best beaches in July?',
    'Top Sri Lankan foods to try',
    'Kandy to Ella scenic train tips',
    'Family wildlife & beach route',
  ];

  static List<String> quickPromptsFor(String langCode) => switch (langCode) {
    'si' => const [
      'දින 5ක අඩු වියදම් ශ්‍රී ලංකා සංචාරයක් සැලසුම් කරන්න',
      'ජූලි මාසයේ හොඳම වෙරළ මොනවාද?',
      'රස බැලිය යුතු ශ්‍රී ලාංකික ආහාර',
      'මහනුවර සිට ඇල්ල දක්වා දුම්රිය උපදෙස්',
      'පවුලට ගැළපෙන වනජීවී හා වෙරළ මාර්ගයක්',
    ],
    'ta' => const [
      '5 நாள் குறைந்த செலவு இலங்கைப் பயணத்தைத் திட்டமிடுங்கள்',
      'ஜூலையில் சிறந்த கடற்கரைகள் எவை?',
      'சுவைக்க வேண்டிய இலங்கை உணவுகள்',
      'கண்டி முதல் எல்ல வரை ரயில் பயணக் குறிப்புகள்',
      'குடும்பத்திற்கான வனவிலங்கு மற்றும் கடற்கரைப் பாதை',
    ],
    _ => quickPrompts,
  };

  static String answerQuestion(String question, String langCode) {
    final q = question.toLowerCase();
    if (q.contains('july') || q.contains('east') || q.contains('beach')) {
      return _localized(
        langCode,
        'In May–October, Sri Lanka’s East Coast (Trincomalee, Nilaveli, Pigeon Island) has calm turquoise seas ideal for snorkeling! From Nov–April, head south to Mirissa, Unawatuna, and Galle Fort.',
        'මැයි–ඔක්තෝබර් අතර ත්‍රිකුණාමලය, නිලාවේලි සහ පරවි දූපතේ මුහුද සන්සුන් බැවින් ස්නෝකර්ලිං සඳහා සුදුසුය. නොවැම්බර්–අප්‍රේල් අතර මිරිස්ස, උණවටුන සහ ගාලු කොටුව තෝරන්න.',
        'மே–அக்டோபர் மாதங்களில் திருகோணமலை, நிலாவெளி, புறா தீவு கடல் அமைதியாக இருப்பதால் ஸ்நோர்கெல்லிங்கிற்கு ஏற்றது. நவம்பர்–ஏப்ரலில் மிரிஸ்ஸா, உனவட்டுனா, காலி கோட்டைக்குச் செல்லுங்கள்.',
      );
    }
    if (q.contains('train') || q.contains('ella')) {
      return _localized(
        langCode,
        'Blue Train Tips (Kandy → Ella):\n• Duration: ~6.5–7 hours.\n• Best seats: Right side until Nanu Oya, Left side from Nanu Oya to Ella.\n• Book 2nd/3rd class reserved seats 30 days ahead or hop on early for unreserved windows.\n• Hop off near Demodara to walk straight to the Nine Arch Bridge!',
        'මහනුවර → ඇල්ල දුම්රිය ගමනට පැය 6.5–7ක් පමණ ගත වේ. නානුඔය දක්වා දකුණු පසත්, ඉන්පසු ඇල්ල දක්වා වම් පසත් හොඳ දර්ශන ලැබේ. වෙන් කළ ආසන දින 30කට පෙර වෙන්කර, දෙමෝදරදී බැස ආරුක්කු නවයේ පාලමට ඇවිදින්න.',
        'கண்டி → எல்ல ரயில் பயணம் சுமார் 6.5–7 மணி நேரம். நானுஓயா வரை வலப்புறமும், அதன் பின் எல்ல வரை இடப்புறமும் சிறந்த காட்சிகள் கிடைக்கும். முன்பதிவு இருக்கைகளை 30 நாட்களுக்கு முன் பதிவு செய்து, தெமோதராவில் இறங்கி ஒன்பது வளைவுப் பாலத்திற்குச் செல்லுங்கள்.',
      );
    }
    if (q.contains('food') || q.contains('curry') || q.contains('eat')) {
      return _localized(
        langCode,
        'Must-Try Sri Lankan Dishes:\n• Banana-leaf Rice & Curry (dhal, pol sambol, jackfruit)\n• Crispy Egg Hoppers (Appa) for breakfast\n• Evening Kottu Roti on a hot iron griddle\n• Jaffna Crab Curry in the North\n• Fresh Ceylon Cinnamon Tea in Nuwara Eliya!',
        'රස බැලිය යුතු දෑ: කෙසෙල් කොළේ බත් සහ ව්‍යංජන, බිත්තර ආප්ප, සවස කොත්තු රොටි, උතුරේ යාපනේ කකුළු ව්‍යංජනය සහ නුවරඑළියේ නැවුම් කුරුඳු තේ.',
        'சுவைக்க வேண்டியவை: வாழையிலையில் சாதமும் கறியும், முட்டை ஆப்பம், மாலை கொத்து ரொட்டி, வடக்கில் யாழ்ப்பாண நண்டு கறி, நுவரெலியாவில் இலவங்கப்பட்டை தேநீர்.',
      );
    }
    if (q.contains('wildlife') ||
        q.contains('safari') ||
        q.contains('family')) {
      return _localized(
        langCode,
        'Family Wildlife & Beach Loop:\nDay 1: Pinnawala River Sanctuary elephants\nDay 2: Kandy Temple of the Tooth & Lake\nDay 3: Yala Dawn Leopard Safari\nDay 4–5: Calm coral swimming at Unawatuna & Galle Fort sunset!',
        'පවුලේ සංචාරයක්: 1 වන දිනය පින්නවල අලි; 2 වන දිනය මහනුවර දළදා මාලිගාව සහ වැව; 3 වන දිනය යාල උදෑසන සෆාරි; 4–5 දින උණවටුනේ පිහිනීම සහ ගාලු කොටුවේ හිරු බැසීම.',
        'குடும்பப் பயணம்: நாள் 1 பின்னவல யானைகள்; நாள் 2 கண்டி பல் கோவில் மற்றும் ஏரி; நாள் 3 யாலா விடியற்காலை சஃபாரி; நாள் 4–5 உனவட்டுனா நீச்சல், காலி கோட்டையில் சூரிய அஸ்தமனம்.',
      );
    }
    if (q.contains('budget') || q.contains('5-day') || q.contains('plan')) {
      return _localized(
        langCode,
        '5-Day Smart Budget Route (~\$210–\$280/person):\n• Day 1: Sigiriya Lion Rock & Dambulla Caves\n• Day 2: Kandy Temple of the Tooth\n• Day 3: Scenic Blue Train to Ella\n• Day 4: Nine Arch Bridge & Little Adam’s Peak\n• Day 5: Galle Dutch Fort & Unawatuna Bay\nTip: Tap "Generate Blueprint Trip" above to save this straight to My Trips!',
        'දින 5ක අයවැය මාර්ගය: 1 සීගිරිය සහ දඹුල්ල; 2 මහනුවර දළදා මාලිගාව; 3 ඇල්ලට දර්ශනීය දුම්රිය ගමන; 4 ආරුක්කු නවයේ පාලම සහ පුංචි ශ්‍රී පාදය; 5 ගාලු කොටුව සහ උණවටුන. ඉහළින් ඇති බොත්තමෙන් සැලැස්ම සුරකින්න.',
        '5 நாள் குறைந்த செலவுப் பாதை: 1 சிகிரியா மற்றும் தம்புள்ளை; 2 கண்டி பல் கோவில்; 3 எல்லைக்கு அழகிய ரயில் பயணம்; 4 ஒன்பது வளைவுப் பாலம் மற்றும் சிறிய ஆதாமின் சிகரம்; 5 காலி கோட்டை மற்றும் உனவட்டுனா. மேலுள்ள பொத்தானைத் தட்டி திட்டத்தைச் சேமிக்கவும்.',
      );
    }
    return _localized(
      langCode,
      'Sri Lanka welcomes you! Try asking about the Kandy–Ella train, best monsoon beach season, Yala safaris, Jaffna heritage, budget routes, or must-try Ceylon food.',
      'ශ්‍රී ලංකාවට සාදරයෙන් පිළිගනිමු! මහනුවර–ඇල්ල දුම්රිය, වෙරළට සුදුසු මෝසම් කාලය, යාල සෆාරි, යාපනයේ උරුමය, අයවැය මාර්ග හෝ ශ්‍රී ලාංකික ආහාර ගැන අසන්න.',
      'இலங்கைக்கு வரவேற்கிறோம்! கண்டி–எல்ல ரயில், கடற்கரைக்கு ஏற்ற பருவமழைக் காலம், யாலா சஃபாரி, யாழ்ப்பாண மரபு, குறைந்த செலவுப் பாதைகள் அல்லது இலங்கை உணவு பற்றி கேளுங்கள்.',
    );
  }

  static String _localized(String langCode, String en, String si, String ta) =>
      switch (langCode) {
        'si' => si,
        'ta' => ta,
        _ => en,
      };

  static TripModel generateBlueprintTrip({
    required String style,
    required int days,
    required int travelers,
  }) {
    final safeDays = days.clamp(3, 10);
    final budgetPerDay = switch (style) {
      'Budget' => 45.0,
      'Luxury' => 165.0,
      'Family' => 95.0,
      'Adventure' => 70.0,
      _ => 75.0,
    };

    final selectedIds = switch (style) {
      'Beach & Relax' => [
        'galle_fort',
        'unawatuna_beach',
        'mirissa_beach',
        'trincomalee',
      ],
      'Wildlife & Nature' => [
        'yala_safari',
        'horton_plains',
        'pinnawala',
        'adams_peak',
      ],
      'Heritage & Culture' => [
        'sigiriya',
        'anuradhapura',
        'polonnaruwa',
        'dambulla_cave',
        'kandy_temple',
        'jaffna_nallur',
      ],
      _ => [
        'sigiriya',
        'kandy_temple',
        'nuwara_eliya',
        'ella_nine_arch',
        'yala_safari',
        'galle_fort',
        'srilankan_food',
      ],
    };

    final destSubset = selectedIds.take(safeDays).toList();
    final itinerary = <ItineraryItem>[];
    for (var i = 0; i < destSubset.length; i++) {
      final dest = SriLankaSeedData.findById(destSubset[i]);
      if (dest == null) continue;
      itinerary.add(
        ItineraryItem(
          id: 'ai_${DateTime.now().millisecondsSinceEpoch}_$i',
          dayNumber: i + 1,
          title: 'Explore ${dest.name.en}',
          location: dest.city,
          category: dest.category == 'Food' ? 'meal' : 'activity',
          timeSlot: i.isEven ? '08:30 AM' : '09:30 AM',
          notes:
              'Best time: ${dest.bestTime}. ${dest.highlights.take(2).join(" • ")}',
        ),
      );
    }

    final cover =
        SriLankaSeedData.findById(destSubset.first)?.imageAsset ??
        'assets/images/sigiriya.jpg';

    return TripModel(
      id: 'trip_ai_${DateTime.now().millisecondsSinceEpoch}',
      title: '$safeDays-Day $style Sri Lanka Blueprint',
      description:
          'Auto-generated $style itinerary for $travelers traveler(s) featuring top Sri Lankan highlights.',
      startDate: DateTime.now().add(const Duration(days: 14)),
      endDate: DateTime.now().add(Duration(days: 14 + safeDays - 1)),
      travelers: travelers,
      budgetUsd: budgetPerDay * safeDays * travelers,
      status: 'planning',
      coverAsset: cover,
      destinationIds: destSubset,
      itinerary: itinerary,
      pendingSync: true,
      updatedAt: DateTime.now(),
    );
  }
}
