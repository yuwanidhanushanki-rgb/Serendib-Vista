import '../models/community.dart';
import '../models/destination.dart';
import '../models/trip.dart';

class SriLankaSeedData {
  SriLankaSeedData._();

  static const String heroImageAsset = 'assets/images/hero_srilanka.jpg';

  static const List<String> categories = [
    'All',
    'Heritage',
    'Hill Country',
    'Beach',
    'Wildlife',
    'Culture',
    'Food',
  ];

  static final List<DestinationModel> destinations = [
    const DestinationModel(
      id: 'sigiriya',
      name: TrilingualText(
        en: 'Sigiriya Lion Rock',
        si: 'සීගිරිය සිංහගිරිය',
        ta: 'சிகிரியா சிங்கப் பாறை',
      ),
      province: 'Central Province',
      city: 'Dambulla',
      category: 'Heritage',
      imageAsset: 'assets/images/sigiriya.jpg',
      description: TrilingualText(
        en:
            'UNESCO World Heritage 5th-century sky fortress built by King Kashyapa, famous for its Mirror Wall, ancient frescoes, symmetrical water gardens, and giant lion paws guarding the final ascent.',
        si:
            'කාශ්‍යප රජු විසින් 5 වන සියවසේදී ඉදිකරන ලද යුනෙස්කෝ ලෝක උරුම ආකාශ බලකොටුවකි. කැටපත් පවුර, සීගිරි බිතුසිතුවම්, ජල උද්‍යාන සහ සිංහ පාදය මෙහි සුවිශේෂී අංග වේ.',
        ta:
            '5-ஆம் நூற்றாண்டில் காசியப மன்னரால் கட்டப்பட்ட யுனெஸ்கோ உலக பாரம்பரிய கோட்டை. கண்ணாடிச் சுவர், சுவரோவியங்கள், நீர்த்தோட்டங்கள் மற்றும் சிங்கக் கால்கள் இதன் சிறப்புகள்.',
      ),
      rating: 4.9,
      reviewCount: 4820,
      tags: ['UNESCO', 'Sunrise', 'History', 'Climb'],
      highlights: [
        'Lion Paws Gateway',
        'Ancient Frescoes',
        'Mirror Wall',
        'Water Gardens',
      ],
      bestTime: 'Jan - Apr & Jul - Sep',
      avgDailyBudgetUsd: 55,
      latitude: 7.9570,
      longitude: 80.7603,
      audioScript:
          'Welcome to Sigiriya, the magnificent fifth-century rock fortress rising nearly 200 meters above the emerald plains of Matale. As you walk through the symmetrical water gardens toward the lion paws, imagine King Kashyapa looking out across this royal citadel in the clouds.',
      audioDuration: Duration(minutes: 4, seconds: 10),
      openingHours: '05:30 AM - 05:30 PM',
      entryFee: 'LKR 100 (Local) / USD 36 (Foreign)',
    ),
    const DestinationModel(
      id: 'ella_nine_arch',
      name: TrilingualText(
        en: 'Ella & Nine Arch Bridge',
        si: 'ඇල්ල සහ ආරුක්කු නවය පාලම',
        ta: 'எல்ல மற்றும் ஒன்பது வளைவுப் பாலம்',
      ),
      province: 'Uva Province',
      city: 'Ella',
      category: 'Hill Country',
      imageAsset: 'assets/images/ella_nine_arch.jpg',
      description: TrilingualText(
        en:
            'Iconic colonial-era stone viaduct tucked between mist-draped tea estates and lush jungle. Watch the famous blue hill-country train glide gracefully across nine majestic stone arches.',
        si:
            'මීදුමෙන් වැසුණු තේ වතු සහ වනාන්තර මැද පිහිටි සුප්‍රසිද්ධ ආරුක්කු නවය පාලමයි. නිල් පැහැති කඳුකර දුම්රිය මෙම පාලම මතින් ගමන් කරන දර්ශනය අමතක නොවන අත්දැකීමකි.',
        ta:
            'பனிமூட்டமான தேயிலைத் தோட்டங்களுக்கு நடுவே அமைந்துள்ள பிரபல ஒன்பது வளைவுப் பாலம். நீல நிற மலைநாட்டு ரயில் கடந்து செல்லும் காட்சி மிகவும் அழகானது.',
      ),
      rating: 4.8,
      reviewCount: 3910,
      tags: ['Train', 'Tea Hills', 'Photography', 'Hike'],
      highlights: [
        'Nine Arch Viaduct',
        'Little Adam’s Peak',
        'Ella Rock Trail',
        'Ravana Falls',
      ],
      bestTime: 'Dec - May',
      avgDailyBudgetUsd: 38,
      latitude: 6.8768,
      longitude: 81.0608,
      audioScript:
          'Standing among emerald tea bushes in Demodara, the Nine Arch Bridge was built entirely of brick, stone, and cement without a single piece of steel. Pause quietly to listen for the distant horn of the blue train winding from Kandy to Badulla.',
      audioDuration: Duration(minutes: 3, seconds: 40),
      openingHours: 'Open 24 Hours',
      entryFee: 'Free Entry',
    ),
    const DestinationModel(
      id: 'kandy_temple',
      name: TrilingualText(
        en: 'Temple of the Tooth, Kandy',
        si: 'ශ්‍රී දළදා මාලිගාව, මහනුවර',
        ta: 'தலதா மாளிகை, கண்டி',
      ),
      province: 'Central Province',
      city: 'Kandy',
      category: 'Culture',
      imageAsset: 'assets/images/kandy_temple.jpg',
      description: TrilingualText(
        en:
            'Sacred Buddhist temple housing the relic of the tooth of Lord Buddha, set beside serene Kandy Lake. Experience evening drum rituals (Thevava) and vibrant Kandyan heritage.',
        si:
            'ගෞතම බුදුරජාණන් වහන්සේගේ ශ්‍රී දන්ත ධාතූන් වහන්සේ වැඩ සිටින පූජනීය විහාරස්ථානයයි. මහනුවර වැව අසල පිහිටි මෙහි සවස් කාලයේ තේවා හඬ ඉතා ශාන්තය.',
        ta:
            'புத்தரின் புனித தந்தம் பாதுகாக்கப்படும் வரலாற்று சிறப்புமிக்க ஆலயம். அமைதியான கண்டி ஏரிக்கரையில் மாலை நேர வழிபாடுகளையும் நடனக் கலைகளையும் கண்டு மகிழலாம்.',
      ),
      rating: 4.9,
      reviewCount: 4230,
      tags: ['Sacred', 'UNESCO', 'Lake', 'Heritage'],
      highlights: [
        'Sacred Relic Chamber',
        'Golden Canopy',
        'Kandy Lake Walk',
        'Esala Perahera',
      ],
      bestTime: 'Jan - Apr & Aug (Perahera)',
      avgDailyBudgetUsd: 40,
      latitude: 7.2936,
      longitude: 80.6413,
      audioScript:
          'Welcome to Sri Dalada Maligawa, the spiritual heart of Kandy. Listen to the traditional Hevisi drums echoing over Kandy Lake as golden roofs shimmer in the twilight glow.',
      audioDuration: Duration(minutes: 4, seconds: 5),
      openingHours: '05:30 AM - 08:00 PM',
      entryFee: 'Free (Local) / LKR 2,000 (Foreign)',
    ),
    const DestinationModel(
      id: 'galle_fort',
      name: TrilingualText(
        en: 'Galle Dutch Fort',
        si: 'ගාලු කොටුව',
        ta: 'காலி டச்சுக் கோட்டை',
      ),
      province: 'Southern Province',
      city: 'Galle',
      category: 'Heritage',
      imageAsset: 'assets/images/galle_fort.jpg',
      description: TrilingualText(
        en:
            '17th-century coastal fortress blending Portuguese, Dutch, and Sri Lankan architecture. Stroll cobblestone lanes lined with boutique cafes, art galleries, and the famous Galle Lighthouse.',
        si:
            '17 වන සියවසේ ඉදිකළ ගාලු කොටුව ඉන්දියානු සාගරයට මුහුණලා පිහිටි අපූරු ලෝක උරුමයකි. ගාලු ප්‍රදීපාගාරය, කෞතුකාගාර සහ කැෆේ මෙහි සංචාරක ආකර්ෂණයි.',
        ta:
            '17-ஆம் நூற்றாண்டு காலனித்துவ கட்டிடக்கலையைக் கொண்ட கடலோரக் கோட்டை. காலி கலங்கரை விளக்கம், கலைக் கூடங்கள் மற்றும் அழகான கடற்கரைச் சுவர்களை சுற்றிப் பார்க்கலாம்.',
      ),
      rating: 4.8,
      reviewCount: 3650,
      tags: ['UNESCO', 'Sunset', 'Cafes', 'Ocean'],
      highlights: [
        'Galle Lighthouse',
        'Flag Rock Sunset',
        'Dutch Ramparts',
        'Pedlar Street',
      ],
      bestTime: 'Nov - Apr',
      avgDailyBudgetUsd: 48,
      latitude: 6.0267,
      longitude: 80.2170,
      audioScript:
          'Built along a rocky peninsula overlooking the Indian Ocean, Galle Fort preserves centuries of maritime trade. Walk the ramparts at sunset toward Flag Rock as ocean spray meets historic coral-stone walls.',
      audioDuration: Duration(minutes: 3, seconds: 50),
      openingHours: 'Open 24 Hours',
      entryFee: 'Free Entry',
    ),
    const DestinationModel(
      id: 'mirissa_beach',
      name: TrilingualText(
        en: 'Mirissa Beach & Whale Watching',
        si: 'මිරිස්ස වෙරළ සහ තල්මසුන් නැරඹීම',
        ta: 'மிரிஸ்ஸா கடற்கரை',
      ),
      province: 'Southern Province',
      city: 'Mirissa',
      category: 'Beach',
      imageAsset: 'assets/images/mirissa_beach.jpg',
      description: TrilingualText(
        en:
            'Golden crescent beach famed for Coconut Tree Hill, surfing waves, fresh seafood, and world-class blue whale watching excursions across the deep southern ocean.',
        si:
            'පොල්ගස් කන්ද, රළ පැදීම සහ නිල් තල්මසුන් නැරඹීම සඳහා ලොව පුරා ප්‍රසිද්ධ දකුණු වෙරළ තීරයකි. සන්ධ්‍යාවේ හිරු බැස යන දර්ශනය අතිශය සුන්දරයි.',
        ta:
            'தேங்காய் மரக் குன்று, அலைச்சறுக்கு மற்றும் நீலத் திமிங்கலங்களைக் காணும் கடல் பயணங்களுக்குப் புகழ்பெற்ற தென்னிலங்கை கடற்கரை.',
      ),
      rating: 4.8,
      reviewCount: 3120,
      tags: ['Whales', 'Surfing', 'Sunset', 'Beach'],
      highlights: [
        'Coconut Tree Hill',
        'Blue Whale Tours',
        'Secret Beach',
        'Parrot Rock',
      ],
      bestTime: 'Nov - Apr',
      avgDailyBudgetUsd: 42,
      latitude: 5.9483,
      longitude: 80.4716,
      audioScript:
          'Early morning boats depart Mirissa Harbour into the deep continental shelf, one of the best places on Earth to spot majestic blue whales and playful spinner dolphins.',
      audioDuration: Duration(minutes: 2, seconds: 55),
      openingHours: 'Open 24 Hours',
      entryFee: 'Free (Whale boats from USD 35)',
    ),
    const DestinationModel(
      id: 'yala_safari',
      name: TrilingualText(
        en: 'Yala National Park',
        si: 'යාල ජාතික වනෝද්‍යානය',
        ta: 'யாலா தேசிய பூங்கா',
      ),
      province: 'Southern Province',
      city: 'Tissamaharama',
      category: 'Wildlife',
      imageAsset: 'assets/images/yala_safari.jpg',
      description: TrilingualText(
        en:
            'Sri Lanka’s premier wildlife sanctuary with one of the highest leopard densities in the world, alongside Asian elephants, sloth bears, crocodiles, and vibrant coastal birds.',
        si:
            'ලොව වැඩිම දිවි ඝනත්වයක් ඇති වනෝද්‍යානවලින් එකක් වන යාල, අලි ඇතුන්, වලසුන්, කිඹුලන් සහ දුර්ලභ පක්ෂීන් නැරඹීමට කදිම තැනකි.',
        ta:
            'உலகில் சிறுத்தைகள் அதிகமாகக் காணப்படும் முக்கிய வனவிலங்கு சரணாலயம். யானைகள், கரடிகள், முதலைகள் மற்றும் பறவைகளை ஜீப் சபாரியில் காணலாம்.',
      ),
      rating: 4.9,
      reviewCount: 2890,
      tags: ['Safari', 'Leopard', 'Elephants', 'Nature'],
      highlights: [
        'Leopard Tracking',
        'Wild Elephants',
        'Sloth Bears',
        'Coastal Lagoons',
      ],
      bestTime: 'Feb - Jul',
      avgDailyBudgetUsd: 70,
      latitude: 6.3725,
      longitude: 81.5185,
      audioScript:
          'As dawn breaks across Yala Block One, keep your eyes on rocky outcrops and palu trees where the elusive Sri Lankan leopard rests after a cool night.',
      audioDuration: Duration(minutes: 3, seconds: 30),
      openingHours: '06:00 AM - 06:00 PM',
      entryFee: 'USD 25 + Safari Jeep',
    ),
    const DestinationModel(
      id: 'nuwara_eliya',
      name: TrilingualText(
        en: 'Nuwara Eliya Tea Country',
        si: 'නුවරඑළිය තේ උද්‍යාන',
        ta: 'நுவரெலியா தேயிலை மலை',
      ),
      province: 'Central Province',
      city: 'Nuwara Eliya',
      category: 'Hill Country',
      imageAsset: 'assets/images/nuwara_eliya.jpg',
      description: TrilingualText(
        en:
            'Cool highland retreat nicknamed Little England, surrounded by rolling Ceylon tea gardens, Gregory Lake, colonial bungalows, strawberry farms, and misty waterfalls.',
        si:
            'කුඩා එංගලන්තය ලෙස හඳුන්වන නුවරඑළිය සිසිල් දේශගුණය, ලෝක ප්‍රසිද්ධ සිලෝන් තේ වතු, ග්‍රෙගරි වැව සහ ස්ට්‍රෝබෙරි ගොවිපලවලින් පිරී පවතී.',
        ta:
            'குட்டி இங்கிலாந்து என அழைக்கப்படும் குளிரான மலைப்பிரதேசம். பச்சை தேயிலைத் தோட்டங்கள், கிரிகோரி ஏரி மற்றும் அருவிகள் நிறைந்த அமைதியான இடம்.',
      ),
      rating: 4.7,
      reviewCount: 2410,
      tags: ['Tea', 'Cool Weather', 'Lake', 'Waterfalls'],
      highlights: [
        'Tea Factory Tour',
        'Gregory Lake',
        'Hakgala Gardens',
        'Lover’s Leap',
      ],
      bestTime: 'Feb - May',
      avgDailyBudgetUsd: 40,
      latitude: 6.9497,
      longitude: 80.7891,
      audioScript:
          'At 1,868 meters above sea level, the cool mist of Nuwara Eliya nurtures the finest high-grown Ceylon tea in the world. Sample a warm cup overlooking endless emerald ridges.',
      audioDuration: Duration(minutes: 3, seconds: 10),
      openingHours: '08:00 AM - 05:30 PM',
      entryFee: 'Free (Tea factories from LKR 1,000)',
    ),
    const DestinationModel(
      id: 'anuradhapura',
      name: TrilingualText(
        en: 'Anuradhapura Sacred City',
        si: 'අනුරාධපුර පූජනීය නගරය',
        ta: 'அனுராதபுரம் புனித நகரம்',
      ),
      province: 'North Central Province',
      city: 'Anuradhapura',
      category: 'Heritage',
      imageAsset: 'assets/images/anuradhapura.jpg',
      description: TrilingualText(
        en:
            'Ancient royal capital of Sri Lanka spanning two millennia, home to towering white stupas like Ruwanwelisaya and the sacred Jaya Sri Maha Bodhi tree.',
        si:
            'වසර දෙදහසකට වැඩි ඉතිහාසයක් ඇති පෞරාණික රාජධානියයි. රුවන්වැලි මහා සෑය සහ ජය ශ්‍රී මහා බෝධීන් වහන්සේ මෙහි වැඳපුදා ගත හැකිය.',
        ta:
            'இரண்டாயிரம் ஆண்டுகளுக்கும் மேலான வரலாறு கொண்ட பண்டைய தலைநகரம். ருவன்வெலிசாய தூபி மற்றும் புனித ஸ்ரீ மகா போதி மரம் இங்கு உள்ளன.',
      ),
      rating: 4.8,
      reviewCount: 2210,
      tags: ['UNESCO', 'Stupa', 'Ancient', 'Sacred'],
      highlights: [
        'Ruwanwelisaya',
        'Jaya Sri Maha Bodhi',
        'Jetavanaramaya',
        'Isurumuniya',
      ],
      bestTime: 'Jan - Apr & Aug - Sep',
      avgDailyBudgetUsd: 35,
      latitude: 8.3500,
      longitude: 80.3964,
      audioScript:
          'Before you rises Ruwanwelisaya, the luminous ivory stupa completed by King Dutugemunu over two thousand years ago, still drawing pilgrims in serene white attire.',
      audioDuration: Duration(minutes: 4, seconds: 20),
      openingHours: '06:00 AM - 07:00 PM',
      entryFee: 'Free (Local) / USD 25 (Heritage Pass)',
    ),
    const DestinationModel(
      id: 'polonnaruwa',
      name: TrilingualText(
        en: 'Polonnaruwa Ancient Kingdom',
        si: 'පොළොන්නරුව පෞරාණික නගරය',
        ta: 'பொலன்னறுவை பண்டைய நகரம்',
      ),
      province: 'North Central Province',
      city: 'Polonnaruwa',
      category: 'Heritage',
      imageAsset: 'assets/images/polonnaruwa.jpg',
      description: TrilingualText(
        en:
            'Medieval capital showcasing masterfully carved stone architecture including the circular Vatadage, Gal Vihara granite Buddhas, and expansive Parakrama Samudra reservoir.',
        si:
            'වටදාගෙය, ගල් විහාරය සහ පරාක්‍රම සමුද්‍රය වැනි විශිෂ්ට ගල් කැටයම් හා වාරි කර්මාන්ත දැකිය හැකි මධ්‍යතන රාජධානියයි.',
        ta:
            'வட்டதாகே, கல் விகாரை மற்றும் பராக்கிரம சமுத்திரம் ஆகிய சிற்ப மற்றும் நீர்ப்பாசன அதிசயங்களைக் கொண்ட இடைக்கால தலைநகரம்.',
      ),
      rating: 4.8,
      reviewCount: 1940,
      tags: ['UNESCO', 'Cycling', 'Ruins', 'History'],
      highlights: [
        'Vatadage Relic House',
        'Gal Vihara Statues',
        'Royal Palace',
        'Parakrama Lake',
      ],
      bestTime: 'May - Sep',
      avgDailyBudgetUsd: 34,
      latitude: 7.9403,
      longitude: 81.0188,
      audioScript:
          'Rent a bicycle beneath shady tamarind trees to explore Polonnaruwa. At the Sacred Quadrangle, the circular Vatadage preserves some of the finest moonstones in South Asia.',
      audioDuration: Duration(minutes: 3, seconds: 45),
      openingHours: '07:00 AM - 05:30 PM',
      entryFee: 'Free (Local) / USD 25 (Foreign)',
    ),
    const DestinationModel(
      id: 'dambulla_cave',
      name: TrilingualText(
        en: 'Dambulla Cave Temple',
        si: 'දඹුල්ල රජමහා විහාරය',
        ta: 'தம்புள்ளை குகைக் கோவில்',
      ),
      province: 'Central Province',
      city: 'Dambulla',
      category: 'Culture',
      imageAsset: 'assets/images/dambulla_cave.jpg',
      description: TrilingualText(
        en:
            'Largest and best-preserved cave temple complex in Sri Lanka, filled with over 150 Buddha statues and sweeping ceiling murals painted directly onto natural rock.',
        si:
            'බුදු පිළිම 150 කට අධික සංඛ්‍යාවක් සහ විශිෂ්ට සිවිලිම් සිතුවම් වලින් සමන්විත ශ්‍රී ලංකාවේ විශාලතම ලෙන් විහාර සංකීර්ණයයි.',
        ta:
            '150-க்கும் மேற்பட்ட புத்தர் சிலைகளும் வண்ணமயமான குகை ஓவியங்களும் நிறைந்த இலங்கையின் மிகப்பெரிய குகைக் கோவில் வளாகம்.',
      ),
      rating: 4.8,
      reviewCount: 2560,
      tags: ['UNESCO', 'Caves', 'Murals', 'Golden Temple'],
      highlights: [
        'Five Sacred Caves',
        '2,100 m² Murals',
        'Reclining Buddha',
        'Panorama View',
      ],
      bestTime: 'Year-round',
      avgDailyBudgetUsd: 30,
      latitude: 7.8567,
      longitude: 80.6492,
      audioScript:
          'Above the sweeping plains of Matale, five sacred rock caverns glow softly in oil-lamp light. Centuries of artists painted intricate lotus patterns across every curve of the stone ceiling.',
      audioDuration: Duration(minutes: 3, seconds: 25),
      openingHours: '07:00 AM - 07:00 PM',
      entryFee: 'Free (Local) / LKR 2,000 (Foreign)',
    ),
    const DestinationModel(
      id: 'adams_peak',
      name: TrilingualText(
        en: 'Adam’s Peak (Sri Pada)',
        si: 'ශ්‍රී පාදය',
        ta: 'சிவனொளிபாத மலை',
      ),
      province: 'Sabaragamuwa Province',
      city: 'Nallathanniya',
      category: 'Hill Country',
      imageAsset: 'assets/images/adams_peak.jpg',
      description: TrilingualText(
        en:
            'Sacred 2,243-meter mountain revered by Buddhists, Hindus, Muslims, and Christians. Climb by lantern light overnight to witness an unforgettable sunrise and shadow pyramid.',
        si:
            'බෞද්ධ, හින්දු, ඉස්ලාම් හා ක්‍රිස්තියානි බැතිමතුන්ගේ පූජනීය වන්දනා ස්ථානයකි. පහන් ආලෝකයෙන් රාත්‍රී නැගීමෙන් අලුයම අසිරිමත් ඉර සේවය දැකගත හැකිය.',
        ta:
            'அனைத்து சமயத்தவர்களும் போற்றும் 2,243 மீட்டர் உயர புனித சிகரம். இரவில் ஏறி விடியற்காலை சூரிய உதயத்தைக் காண்பது மறக்க முடியாத அனுபவம்.',
      ),
      rating: 4.9,
      reviewCount: 2740,
      tags: ['Pilgrimage', 'Sunrise', 'Night Hike', 'Sacred'],
      highlights: [
        '5,500 Illuminated Steps',
        'Shadow of the Peak',
        'Sunrise Clouds',
        'Summit Bell',
      ],
      bestTime: 'Dec - May (Season)',
      avgDailyBudgetUsd: 28,
      latitude: 6.8096,
      longitude: 80.4994,
      audioScript:
          'Join pilgrims beneath a canopy of stars along the illuminated stairway to Sri Pada. As the first gold beam pierces the clouds, watch the mountain cast a crisp triangular shadow westward.',
      audioDuration: Duration(minutes: 3, seconds: 55),
      openingHours: 'Open 24 Hours (Dec-May)',
      entryFee: 'Free Entry',
    ),
    const DestinationModel(
      id: 'unawatuna_beach',
      name: TrilingualText(
        en: 'Unawatuna & Jungle Beach',
        si: 'උණවටුන සහ ජංගල් බීච්',
        ta: 'உனவத்துன கடற்கரை',
      ),
      province: 'Southern Province',
      city: 'Unawatuna',
      category: 'Beach',
      imageAsset: 'assets/images/unawatuna_beach.jpg',
      description: TrilingualText(
        en:
            'Sheltered turquoise horseshoe bay ideal for swimming, coral snorkeling, Japanese Peace Pagoda views, and relaxed palm-shaded dining minutes from Galle Fort.',
        si:
            'පිහිනීමට හා කොරල්පර නැරඹීමට සුදුසු සන්සුන් නිල් වෙරළ තීරයකි. සාම චෛත්‍යය සහ ජංගල් බීච් අසලින්ම පිහිටා ඇත.',
        ta:
            'நீச்சல் மற்றும் பவளப்பாறை ஸ்நோர்கெல்லிங்கிற்கு ஏற்ற அமைதியான நீலக் கடற்கரை. ஜப்பானிய அமைதி ஸ்தூபி அருகே அமைந்துள்ளது.',
      ),
      rating: 4.7,
      reviewCount: 2340,
      tags: ['Snorkeling', 'Family', 'Calm Water', 'Reef'],
      highlights: [
        'Coral Reef Swim',
        'Jungle Beach Cove',
        'Peace Pagoda',
        'Swing Palms',
      ],
      bestTime: 'Nov - Apr',
      avgDailyBudgetUsd: 44,
      latitude: 6.0097,
      longitude: 80.2484,
      audioScript:
          'Protected by an offshore coral reef, Unawatuna stays calm and sparkling even when neighboring bays turn lively. Walk up Rumassala headland for panoramic views toward Galle.',
      audioDuration: Duration(minutes: 2, seconds: 45),
      openingHours: 'Open 24 Hours',
      entryFee: 'Free Entry',
    ),
    const DestinationModel(
      id: 'horton_plains',
      name: TrilingualText(
        en: 'Horton Plains & World’s End',
        si: 'හෝර්ටන් තැන්න සහ ලෝකාන්තය',
        ta: 'ஹார்டன் சமவெளி & உலகின் முடிவு',
      ),
      province: 'Central Province',
      city: 'Nuwara Eliya',
      category: 'Wildlife',
      imageAsset: 'assets/images/horton_plains.jpg',
      description: TrilingualText(
        en:
            'High-altitude cloud forest plateau featuring the sheer 870-meter drop at World’s End, misty Baker’s Falls, wild sambar deer, and rare montane orchids.',
        si:
            'මීටර් 870 ක දැවැන්ත ප්‍රපාතය වන ලෝකාන්තය, බේකර්ස් ඇල්ල සහ ගෝනුන් දැකිය හැකි ඉහළ කඳුකර වළාකුළු වනාන්තරයකි.',
        ta:
            '870 மீட்டர் செங்குத்துப் பள்ளத்தாக்கான உலகின் முடிவு, பேக்கர்ஸ் நீர்வீழ்ச்சி மற்றும் காட்டு மான்கள் நிறைந்த மேகக்காடு.',
      ),
      rating: 4.8,
      reviewCount: 1980,
      tags: ['UNESCO', 'Trek', 'Cloud Forest', 'Misty'],
      highlights: [
        'World’s End Cliff',
        'Baker’s Falls',
        'Sambar Deer',
        'Chimney Pool',
      ],
      bestTime: 'Jan - Mar (Clear mornings)',
      avgDailyBudgetUsd: 46,
      latitude: 6.8096,
      longitude: 80.8020,
      isHiddenGem: true,
      audioScript:
          'Arrive before 9 AM at World’s End before billowing highland clouds drift upward. On crystal mornings, you can see tea estates far below and sometimes the distant southern coast.',
      audioDuration: Duration(minutes: 3, seconds: 15),
      openingHours: '06:00 AM - 06:00 PM',
      entryFee: 'LKR 100 (Local) / USD 28 (Foreign)',
    ),
    const DestinationModel(
      id: 'jaffna_nallur',
      name: TrilingualText(
        en: 'Nallur Kandaswamy Kovil',
        si: 'නල්ලූර් කන්දසාමි කෝවිල',
        ta: 'நல்லூர் கந்தசுவாமி கோவில்',
      ),
      province: 'Northern Province',
      city: 'Jaffna',
      category: 'Culture',
      imageAsset: 'assets/images/jaffna_nallur.jpg',
      description: TrilingualText(
        en:
            'Grand golden-red Dravidian Hindu temple symbolizing Jaffna’s cultural soul. Famous for intricate gopuram towers, serene bronze rituals, and the joyful annual Nallur Festival.',
        si:
            'යාපනයේ සංස්කෘතික හදවත බඳු රන්-රතු ද්‍රවිඩ ගෘහ නිර්මාණ ශිල්පයෙන් යුත් මහා හින්දු කෝවිලයි. වාර්ෂික නල්ලූර් උළෙල අතිශය විචිත්‍රවත්ය.',
        ta:
            'யாழ்ப்பாணத்தின் ஆன்மீக மற்றும் கலாச்சார அடையாளமான பொன்-சிவப்பு கோபுரம் கொண்ட வரலாற்றுச் சிறப்புமிக்க முருகன் கோவில்.',
      ),
      rating: 4.9,
      reviewCount: 2150,
      tags: ['Jaffna', 'Architecture', 'Festival', 'Sacred'],
      highlights: [
        'Golden Gopuram',
        'Evening Pooja',
        'Jaffna Food Trail',
        'Annual Festival',
      ],
      bestTime: 'May - Sep (Aug Festival)',
      avgDailyBudgetUsd: 32,
      latitude: 9.6745,
      longitude: 80.0294,
      isHiddenGem: true,
      audioScript:
          'Entering the vibrant courtyard of Nallur Kandaswamy Kovil, listen to the resonant bells and sacred Nadaswaram melodies celebrating centuries of northern Sri Lankan heritage.',
      audioDuration: Duration(minutes: 3, seconds: 20),
      openingHours: '04:30 AM - 08:30 PM',
      entryFee: 'Free Entry',
    ),
    const DestinationModel(
      id: 'trincomalee',
      name: TrilingualText(
        en: 'Nilaveli & Pigeon Island',
        si: 'නිලාවේලි සහ පරෙවි දූපත',
        ta: 'நிலாவெளி & புறாத் தீவு',
      ),
      province: 'Eastern Province',
      city: 'Trincomalee',
      category: 'Beach',
      imageAsset: 'assets/images/trincomalee.jpg',
      description: TrilingualText(
        en:
            'Pristine white-sand east coast bay leading by short boat ride to Pigeon Island Marine National Park — Sri Lanka’s best snorkeling hub for reef sharks and sea turtles.',
        si:
            'සුදු වැලි වෙරළ සහ කොරල්පර, මුහුදු කැස්බෑවුන් සමඟ කිමිදීමට හැකි පරෙවි දූපත් සාගර වනෝද්‍යානය පිහිටි නැගෙනහිර වෙරළ පාරාදීසයයි.',
        ta:
            'வெண்மணல் கடற்கரையும் பவளப்பாறைகள், கடல் ஆமைகள் நிறைந்த புறாத் தீவு கடல்சார் தேசிய பூங்காவும் கொண்ட கிழக்கிலங்கை சொர்க்கம்.',
      ),
      rating: 4.8,
      reviewCount: 1890,
      tags: ['Marine Park', 'Turtles', 'White Sand', 'East Coast'],
      highlights: [
        'Pigeon Island Reef',
        'Sea Turtles',
        'Koneswaram Temple',
        'Hot Springs',
      ],
      bestTime: 'May - Oct',
      avgDailyBudgetUsd: 38,
      latitude: 8.6989,
      longitude: 81.1965,
      isHiddenGem: true,
      audioScript:
          'While monsoon clouds brush the southwest coast between May and September, Nilaveli on Sri Lanka’s east coast sparkles with calm turquoise waters ideal for reef snorkeling.',
      audioDuration: Duration(minutes: 3, seconds: 0),
      openingHours: '08:00 AM - 05:00 PM',
      entryFee: 'Free Beach (Island pass ~USD 18)',
    ),
    const DestinationModel(
      id: 'pinnawala',
      name: TrilingualText(
        en: 'Pinnawala River Sanctuary',
        si: 'පින්නවල අලි සංරක්ෂණ මධ්‍යස්ථානය',
        ta: 'பின்னவல யானைகள் சரணாலயம்',
      ),
      province: 'Sabaragamuwa Province',
      city: 'Kegalle',
      category: 'Wildlife',
      imageAsset: 'assets/images/pinnawala.jpg',
      description: TrilingualText(
        en:
            'Scenic riverside elephant sanctuary where herds of majestic Sri Lankan elephants walk down village lanes to bathe peacefully in the Maha Oya river.',
        si:
            'මහ ඔයේ සාමකාමීව දිය නාන අලි ඇතුන් රංචු නැරඹිය හැකි සුන්දර ගංගා තීරයේ පිහිටි සංරක්ෂණ මධ්‍යස්ථානයයි.',
        ta:
            'மகா ஓயா நதியில் இலங்கை யானைகளின் கூட்டம் அமைதியாக நீராடுவதைக் காணக்கூடிய அழகான சரணாலயம்.',
      ),
      rating: 4.5,
      reviewCount: 2630,
      tags: ['Elephants', 'River', 'Family', 'Photography'],
      highlights: [
        'River Bathing',
        'Maha Oya Views',
        'Craft Paper Mill',
        'Village Stroll',
      ],
      bestTime: 'Year-round',
      avgDailyBudgetUsd: 32,
      latitude: 7.3007,
      longitude: 80.3872,
      audioScript:
          'Twice daily, elephants walk peacefully along the road to cool off inside the wide currents of the Maha Oya river framed by coconut palms and forested hills.',
      audioDuration: Duration(minutes: 2, seconds: 50),
      openingHours: '08:30 AM - 05:30 PM',
      entryFee: 'LKR 150 (Local) / USD 15 (Foreign)',
    ),
    const DestinationModel(
      id: 'srilankan_food',
      name: TrilingualText(
        en: 'Ceylon Rice & Curry Trail',
        si: 'ශ්‍රී ලාංකික බත් සහ ව්‍යංජන චාරිකාව',
        ta: 'இலங்கை சோறு & கறி உணவுப் பயணம்',
      ),
      province: 'Island-Wide',
      city: 'Colombo',
      category: 'Food',
      imageAsset: 'assets/images/srilankan_food.jpg',
      description: TrilingualText(
        en:
            'Discover authentic Sri Lankan cuisine served on fresh banana leaves — spiced dhal, jackfruit curry, coconut pol sambol, crispy egg hoppers, kottu roti, and Ceylon cinnamon tea.',
        si:
            'කෙසෙල් කොළයක පිළිගන්වන පරිප්පු, පොළොස්, පොල් සම්බෝල, බිත්තර ආප්ප, කොත්තු රොටි සහ කුරුඳු තේ රස බලන්න.',
        ta:
            'வாழை இலையில் பரிமாறப்படும் பருப்பு, பலாக்காய் கறி, தேங்காய் சம்பல், அப்பம், கொத்து ரொட்டி மற்றும் இலங்கை தேநீர் சுவையை அனுபவியுங்கள்.',
      ),
      rating: 4.9,
      reviewCount: 4120,
      tags: ['Street Food', 'Spices', 'Hoppers', 'Kottu'],
      highlights: [
        'Banana Leaf Rice & Curry',
        'Crispy Egg Hoppers',
        'Spicy Kottu Roti',
        'Ceylon Tea',
      ],
      bestTime: 'Year-round',
      avgDailyBudgetUsd: 18,
      latitude: 6.9271,
      longitude: 79.8612,
      isHiddenGem: true,
      audioScript:
          'No journey through Sri Lanka is complete without savoring rhythmic evening kottu roti, crisp golden hoppers at sunrise, and slow-simmered village curries fragrant with Ceylon cinnamon and cardamom.',
      audioDuration: Duration(minutes: 3, seconds: 5),
      openingHours: '07:00 AM - 10:30 PM',
      entryFee: 'Meals from LKR 450 / USD 2',
    ),
  ];

  static final List<TravelListing> listings = [
    const TravelListing(
      id: 'tr_1',
      type: SearchListingType.transport,
      title: 'Blue Hill-Country Train (Kandy → Ella)',
      city: 'Ella',
      provider: 'Sri Lanka Railways',
      priceUsd: 8,
      rating: 4.9,
      durationMinutes: 405,
      imageAsset: 'assets/images/ella_nine_arch.jpg',
      description:
          'World-famous scenic observation carriage gliding across misty tea hills, tunnels, and Nine Arch Bridge.',
      amenities: ['Observation Deck', 'Reserved Seat', 'Scenic Route'],
    ),
    const TravelListing(
      id: 'tr_2',
      type: SearchListingType.transport,
      title: 'Cinnamon Air Seaplane (Colombo → Sigiriya)',
      city: 'Dambulla',
      provider: 'Cinnamon Air',
      priceUsd: 185,
      rating: 4.8,
      durationMinutes: 35,
      imageAsset: 'assets/images/sigiriya.jpg',
      description:
          'Direct scenic water-landing flight overlooking the Cultural Triangle.',
      amenities: ['Aerial Views', '35 min Flight', 'Window Seat'],
    ),
    const TravelListing(
      id: 'tr_3',
      type: SearchListingType.transport,
      title: 'Southern Expressway Luxury Coach (Colombo → Galle)',
      city: 'Galle',
      provider: 'Express Ceylon',
      priceUsd: 5,
      rating: 4.5,
      durationMinutes: 110,
      imageAsset: 'assets/images/galle_fort.jpg',
      description:
          'Air-conditioned highway coach running every 20 minutes directly to Galle.',
      amenities: ['AC', 'Wi-Fi', 'USB Charging'],
    ),
    const TravelListing(
      id: 'tr_4',
      type: SearchListingType.transport,
      title: 'Yal Devi Express Train (Colombo → Jaffna)',
      city: 'Jaffna',
      provider: 'Sri Lanka Railways',
      priceUsd: 9,
      rating: 4.7,
      durationMinutes: 410,
      imageAsset: 'assets/images/jaffna_nallur.jpg',
      description:
          'Iconic northern rail journey through palmyra groves straight to Jaffna city.',
      amenities: ['AC First Class', 'Dining Car', 'Scenic'],
    ),
    const TravelListing(
      id: 'ht_1',
      type: SearchListingType.hotel,
      title: 'Emerald Ridge Eco Resort',
      city: 'Dambulla',
      provider: 'Serendib Stays',
      priceUsd: 78,
      rating: 4.8,
      imageAsset: 'assets/images/sigiriya.jpg',
      description:
          'Jungle-view villa minutes from Sigiriya Rock with infinity pool and village breakfast.',
      amenities: ['Pool', 'Free Breakfast', 'Lion Rock View'],
    ),
    const TravelListing(
      id: 'ht_2',
      type: SearchListingType.hotel,
      title: 'Misty Tea Bungalow',
      city: 'Ella',
      provider: 'Highland Retreats',
      priceUsd: 52,
      rating: 4.7,
      imageAsset: 'assets/images/nuwara_eliya.jpg',
      description:
          'Restored colonial tea planter bungalow overlooking Nine Arch Valley.',
      amenities: ['Tea Tasting', 'Fireplace', 'Valley View'],
    ),
    const TravelListing(
      id: 'ht_3',
      type: SearchListingType.hotel,
      title: 'Rampart Heritage Villa',
      city: 'Galle',
      provider: 'Dutch Fort Collection',
      priceUsd: 95,
      rating: 4.9,
      imageAsset: 'assets/images/galle_fort.jpg',
      description:
          'Restored courtyard boutique stay inside historic Galle Dutch Fort.',
      amenities: ['Historic Courtyard', 'Ocean Walk', 'Spa'],
    ),
    const TravelListing(
      id: 'ht_4',
      type: SearchListingType.hotel,
      title: 'Palm Cove Beach Cabanas',
      city: 'Mirissa',
      provider: 'South Coast Stays',
      priceUsd: 38,
      rating: 4.6,
      imageAsset: 'assets/images/mirissa_beach.jpg',
      description:
          'Steps from golden sand and Coconut Tree Hill with fresh seafood grill.',
      amenities: ['Beachfront', 'Surf Rental', 'Free Wi-Fi'],
    ),
    const TravelListing(
      id: 'ac_1',
      type: SearchListingType.activity,
      title: 'Yala Dawn Leopard Safari',
      city: 'Tissamaharama',
      provider: 'Wild Lanka Tours',
      priceUsd: 62,
      rating: 4.9,
      durationMinutes: 270,
      imageAsset: 'assets/images/yala_safari.jpg',
      description:
          'Guided 4x4 safari entering Block 1 at sunrise with naturalist tracker.',
      amenities: ['4x4 Jeep', 'Tracker', 'Breakfast Box'],
    ),
    const TravelListing(
      id: 'ac_2',
      type: SearchListingType.activity,
      title: 'Mirissa Blue Whale Expedition',
      city: 'Mirissa',
      provider: 'Oceanic Lanka',
      priceUsd: 38,
      rating: 4.7,
      durationMinutes: 240,
      imageAsset: 'assets/images/mirissa_beach.jpg',
      description:
          'Responsible morning boat tour observing blue whales and dolphins.',
      amenities: ['Marine Guide', 'Life Jackets', 'Refreshments'],
    ),
    const TravelListing(
      id: 'ac_3',
      type: SearchListingType.activity,
      title: 'Pigeon Island Reef Snorkel',
      city: 'Trincomalee',
      provider: 'East Reef Divers',
      priceUsd: 26,
      rating: 4.8,
      durationMinutes: 180,
      imageAsset: 'assets/images/trincomalee.jpg',
      description:
          'Boat transfer and guided snorkeling among turtles and tropical corals.',
      amenities: ['Mask & Fins', 'Boat Transfer', 'Safety Guide'],
    ),
    const TravelListing(
      id: 'ac_4',
      type: SearchListingType.activity,
      title: 'Authentic Rice & Curry Cooking Class',
      city: 'Colombo',
      provider: 'Ceylon Kitchen',
      priceUsd: 18,
      rating: 4.9,
      durationMinutes: 150,
      imageAsset: 'assets/images/srilankan_food.jpg',
      description:
          'Market visit and hands-on cooking of 6 village curries, hoppers, and pol sambol.',
      amenities: ['6 Dishes', 'Recipe Book', 'Tea Pairing'],
    ),
  ];

  static List<TripModel> initialTrips() => [
    TripModel(
      id: 'trip_cultural_hills',
      title: '7-Day Ceylon Heritage & Hills',
      description:
          'Classic Sri Lanka loop from Sigiriya and Kandy through Ella tea hills down to Galle Fort.',
      startDate: DateTime.now().add(const Duration(days: 10)),
      endDate: DateTime.now().add(const Duration(days: 16)),
      travelers: 2,
      budgetUsd: 680,
      status: 'planning',
      coverAsset: 'assets/images/ella_nine_arch.jpg',
      destinationIds: [
        'sigiriya',
        'kandy_temple',
        'nuwara_eliya',
        'ella_nine_arch',
        'galle_fort',
      ],
      itinerary: const [
        ItineraryItem(
          id: 'it_1',
          dayNumber: 1,
          title: 'Sunrise climb at Sigiriya Lion Rock',
          location: 'Dambulla',
          category: 'heritage',
          timeSlot: '06:00 AM',
          notes: 'Carry water and light shoes; arrive early to beat heat.',
        ),
        ItineraryItem(
          id: 'it_2',
          dayNumber: 2,
          title: 'Evening Thevava ritual at Temple of the Tooth',
          location: 'Kandy',
          category: 'heritage',
          timeSlot: '06:00 PM',
          notes: 'Dress modestly covering shoulders and knees.',
        ),
        ItineraryItem(
          id: 'it_3',
          dayNumber: 3,
          title: 'Scenic Blue Train Kandy to Ella',
          location: 'Ella',
          category: 'transport',
          timeSlot: '08:47 AM',
          notes: 'Sit on the right side for dramatic tea valley views.',
        ),
        ItineraryItem(
          id: 'it_4',
          dayNumber: 4,
          title: 'Nine Arch Bridge morning photo walk',
          location: 'Ella',
          category: 'activity',
          timeSlot: '09:15 AM',
          notes: 'Check local train schedule for bridge crossing.',
        ),
        ItineraryItem(
          id: 'it_5',
          dayNumber: 5,
          title: 'Sunset walk along Galle Dutch Fort ramparts',
          location: 'Galle',
          category: 'activity',
          timeSlot: '05:15 PM',
          notes: 'Try cinnamon gelato on Pedlar Street.',
        ),
      ],
      expenses: [
        ExpenseEntry(
          id: 'ex_1',
          title: 'Train Tickets (2 Reserved)',
          category: 'Transport',
          amountUsd: 16,
          date: DateTime.now(),
          notes: 'Kandy to Ella scenic class',
        ),
        ExpenseEntry(
          id: 'ex_2',
          title: 'Sigiriya Heritage Entry',
          category: 'Activities',
          amountUsd: 72,
          date: DateTime.now(),
          notes: '2 adult tickets',
        ),
        ExpenseEntry(
          id: 'ex_3',
          title: 'Banana Leaf Rice & Curry Dinner',
          category: 'Food',
          amountUsd: 12,
          date: DateTime.now(),
          notes: 'Village restaurant near Kandy',
        ),
      ],
      journal: [
        JournalEntry(
          id: 'jr_1',
          title: 'First taste of highland Ceylon tea',
          note:
              'Watching mist lift across Nuwara Eliya estates with a warm cup of BOPF tea was pure magic.',
          location: 'Nuwara Eliya',
          mood: 'Inspired',
          createdAt: DateTime.now(),
        ),
      ],
      checkedPackingItems: const [
        'Passport & ETA',
        'Comfortable walking shoes',
      ],
      updatedAt: DateTime.now(),
    ),
  ];

  static List<ReviewModel> initialReviews() => [
    ReviewModel(
      id: 'rev_1',
      destinationId: 'sigiriya',
      authorName: 'Kavindi Perera',
      rating: 5.0,
      comment:
          'Climb at 6:00 AM! Watching golden mist drift over the jungle from the summit is unforgettable.',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    ReviewModel(
      id: 'rev_2',
      destinationId: 'ella_nine_arch',
      authorName: 'Daniel Fernando',
      rating: 4.8,
      comment:
          'Took the blue train from Kandy and walked straight through the tea trails to the bridge.',
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    ReviewModel(
      id: 'rev_3',
      destinationId: 'jaffna_nallur',
      authorName: 'Tharshan Raj',
      rating: 5.0,
      comment:
          'Deeply peaceful evening pooja. Pair your visit with Jaffna crab curry or Rio ice cream!',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  static List<TripBuddyPost> initialBuddies() => const [
    TripBuddyPost(
      id: 'bd_1',
      name: 'Nethmi Silva',
      country: 'Sri Lanka',
      destination: 'Ella & Horton Plains',
      dates: 'Jan 12 - Jan 16',
      style: 'Adventure',
      contactNote:
          'Looking for 2 hikers to share a van from Nuwara Eliya at 5 AM.',
    ),
    TripBuddyPost(
      id: 'bd_2',
      name: 'Arjun Kumar',
      country: 'India',
      destination: 'Trincomalee & Pigeon Island',
      dates: 'Feb 04 - Feb 08',
      style: 'Beach & Snorkel',
      contactNote: 'Sharing boat charter to Pigeon Island reef.',
    ),
    TripBuddyPost(
      id: 'bd_3',
      name: 'Maya Jayawardena',
      country: 'United Kingdom',
      destination: 'Yala & Mirissa',
      dates: 'Feb 18 - Feb 23',
      style: 'Wildlife & Culture',
      contactNote: 'Booking a shared dawn safari jeep in Yala Block 1.',
    ),
  ];

  static List<LocalQuestion> initialQuestions() => [
    LocalQuestion(
      id: 'q_1',
      author: 'Samira R.',
      question:
          'Which side of the Kandy → Ella train has the best tea plantation views?',
      locationTag: 'Ella',
      answers: const [
        'Sit on the RIGHT side from Kandy to Nanu Oya, then switch to the LEFT side approaching Ella!',
        'Book 2nd or 3rd class reserved seats early—open windows are great for photography.',
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    LocalQuestion(
      id: 'q_2',
      author: 'Lucas W.',
      question: 'Is Mirissa or Trincomalee better for snorkeling in July?',
      locationTag: 'Trincomalee',
      answers: const [
        'Definitely Trincomalee / Nilaveli in July! East coast seas are calm and crystal clear from May to October.',
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static List<HiddenGemSubmission> initialHiddenGems() => [
    HiddenGemSubmission(
      id: 'hg_1',
      title: 'Diyaluma Upper Pools',
      district: 'Badulla',
      description:
          'Natural infinity pools perched above Sri Lanka’s second-highest waterfall with lush mountain panoramas.',
      submittedBy: 'Kasun D.',
      status: 'approved',
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    HiddenGemSubmission(
      id: 'hg_2',
      title: 'Delft Island Wild Ponies',
      district: 'Jaffna',
      description:
          'Remote coral island reachable by ferry featuring wild ponies, baobab trees, and Dutch coral walls.',
      submittedBy: 'Priya S.',
      status: 'pending',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static List<TravelReminder> initialReminders() => [
    TravelReminder(
      id: 'rem_1',
      title: 'Confirm Kandy → Ella train seat',
      destinationName: 'Ella',
      scheduledAt: DateTime.now().add(const Duration(days: 2)),
      note: 'Collect printed ticket at Kandy station counter 4.',
    ),
    TravelReminder(
      id: 'rem_2',
      title: 'Download offline Audio Guides',
      destinationName: 'Sigiriya',
      scheduledAt: DateTime.now().add(const Duration(days: 5)),
      note: 'Save Sigiriya & Polonnaruwa guides before heading to Habarana.',
    ),
  ];

  static DestinationModel? findById(String id) {
    try {
      return destinations.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
