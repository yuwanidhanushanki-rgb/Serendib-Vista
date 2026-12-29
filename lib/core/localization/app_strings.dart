import 'package:flutter/material.dart';

class AppStrings {
  final String langCode;

  const AppStrings(this.langCode);

  static AppStrings of(BuildContext context) {
    final code = Localizations.localeOf(context).languageCode;
    return AppStrings(code);
  }

  String _t(String en, String si, String ta) {
    switch (langCode) {
      case 'si':
        return si;
      case 'ta':
        return ta;
      default:
        return en;
    }
  }

  String get appName =>
      _t('Serendib Vista', 'සෙරෙන්ඩිබ් විස්ටා', 'செரண்டிப் விஸ்டா');
  String get tagline => _t(
    'Pearl of the Indian Ocean • Smart Travel Companion',
    'ඉන්දියානු සාගරයේ මුතු ඇටය • ස්මාර්ට් සංචාරක මගපෙන්වනය',
    'இந்து சமுத்திரத்தின் முத்து • ஸ்மார்ட் பயண வழிகாட்டி',
  );

  String get navExplore => _t('Explore', 'ගවේෂණය', 'ஆராய்க');
  String get navMap => _t('Map', 'සිතියම', 'வரைபடம்');
  String get navTrips => _t('Trips', 'සංචාර', 'பயணங்கள்');
  String get navAudio => _t('Audio', 'ශ්‍රව්‍ය', 'ஒலி');
  String get navCommunity => _t('Community', 'ප්‍රජාව', 'சமூகம்');
  String get navProfile => _t('Profile', 'පැතිකඩ', 'சுயவிவரம்');

  String get getStarted =>
      _t('Start Exploring', 'ගවේෂණය අරඹන්න', 'ஆராயத் தொடங்கு');
  String get next => _t('Next', 'ඊළඟ', 'அடுத்து');
  String get skip => _t('Skip', 'මඟ හරින්න', 'தவிர்');
  String get login => _t('Sign In', 'ඇතුල් වන්න', 'உள்நுழை');
  String get signup =>
      _t('Create Account', 'ගිණුමක් සාදන්න', 'கணக்கை உருவாக்கு');
  String get guestContinue => _t(
    'Continue as Guest (Offline Demo)',
    'ආගන්තුකයෙකු ලෙස ඉදිරියට යන්න',
    'விருந்தினராக தொடரவும்',
  );
  String get email => _t('Email Address', 'විද්‍යුත් තැපෑල', 'மின்னஞ்சல்');
  String get password => _t('Password', 'මුරපදය', 'கடவுச்சொல்');
  String get fullName => _t('Full Name', 'සම්පූර්ණ නම', 'முழுப் பெயர்');
  String get signOut => _t('Sign Out', 'ඉවත් වන්න', 'வெளியேறு');

  String get searchHint => _t(
    'Search Sigiriya, Ella, Galle, food...',
    'සීගිරිය, ඇල්ල, ගාල්ල, ආහාර සොයන්න...',
    'சிகிரியா, எல்ல, காலி, உணவு தேடுக...',
  );
  String get discoverSriLanka => _t(
    'Discover Sri Lanka',
    'ශ්‍රී ලංකාව සොයා යන්න',
    'இலங்கையை கண்டறியுங்கள்',
  );
  String get featuredDestinations =>
      _t('Featured Destinations', 'විශේෂිත ගමනාන්ත', 'சிறப்பு இடங்கள்');
  String get hiddenGems =>
      _t('Hidden Gems', 'සැඟවුණු මැණික්', 'மறைந்திருக்கும் அழகுகள்');
  String get quickTools => _t(
    'Smart Travel Tools',
    'ස්මාර්ට් සංචාරක මෙවලම්',
    'ஸ்மார்ட் பயணக் கருவிகள்',
  );
  String get allCategories => _t('All', 'සියල්ල', 'அனைத்தும்');
  String get heritage => _t('Heritage', 'උරුමය', 'பாரம்பரியம்');
  String get hillCountry => _t('Hill Country', 'කඳුකරය', 'மலையகம்');
  String get beach => _t('Beach', 'වෙරළ', 'கடற்கரை');
  String get wildlife => _t('Wildlife', 'වනජීවී', 'வனவிலங்கு');
  String get culture => _t('Culture', 'සංස්කෘතිය', 'கலாச்சாரம்');
  String get food => _t('Food', 'ආහාර', 'உணவு');

  String categoryLabel(String category) {
    switch (category) {
      case 'All':
        return allCategories;
      case 'Heritage':
        return heritage;
      case 'Hill Country':
        return hillCountry;
      case 'Beach':
        return beach;
      case 'Wildlife':
        return wildlife;
      case 'Culture':
        return culture;
      case 'Food':
        return food;
      case 'Transport':
        return transport;
      case 'Hotels':
      case 'Lodging':
        return hotels;
      case 'Activities':
        return activities;
      default:
        return category;
    }
  }

  String get toolAiPlanner =>
      _t('AI Planner', 'AI සැලසුම්කරු', 'AI திட்டமிடுபவர்');
  String get toolBudget =>
      _t('Budget & Search', 'අයවැය සහ සෙවුම', 'பட்ஜெட் & தேடல்');
  String get toolVisa =>
      _t('ETA & Packing', 'වීසා සහ ඇසුරුම්', 'விசா & பட்டியல்');
  String get toolCurrency => _t('LKR Rates', 'මුදල් අනුපාත', 'நாணய மாற்று');
  String get toolStats => _t('Stats & Logs', 'දත්ත සහ සටහන්', 'புள்ளிவிவரம்');
  String get toolReminders => _t('Reminders', 'සිහිකැඳවීම්', 'நினைவூட்டல்கள்');
  String get toolAdmin => _t('Moderation', 'පාලන පුවරුව', 'மேலாண்மை');

  String get onlineMode => _t(
    'Online • Cloud Synced',
    'සබැඳි • වලාකුළු සමමුහුර්තයි',
    'ஆன்லைன் • ஒத்திசைக்கப்பட்டது',
  );
  String get offlineMode => _t(
    'Offline Mode • Local Cache',
    'නොබැඳි • දේශීය ගබඩාව',
    'ஆஃப்லைன் • உள்ளூர் சேமிப்பு',
  );
  String get syncNow =>
      _t('Sync Now', 'දැන් සමමුහුර්ත කරන්න', 'இப்போது ஒத்திசை');
  String get syncedSuccess => _t(
    'Data synced successfully!',
    'දත්ත සාර්ථකව සමමුහුර්ත විය!',
    'தரவு வெற்றிகரமாக ஒத்திசைக்கப்பட்டது!',
  );
  String get simulateOffline => _t(
    'Simulate Offline Mode',
    'නොබැඳි මාදිලිය පරීක්ෂා කරන්න',
    'ஆஃப்லைன் பயன்முறை சோதனை',
  );
  String get simulateOfflineSub => _t(
    'Test local cache & sync queue',
    'දේශීය ගබඩාව සහ පෝලිම පරීක්ෂා කරන්න',
    'உள்ளூர் சேமிப்பை சோதிக்கவும்',
  );

  String get highlights => _t('Highlights', 'විශේෂාංග', 'சிறப்பம்சங்கள்');
  String get bestTime => _t('Best Time', 'සුදුසුම කාලය', 'சிறந்த காலம்');
  String get openingHours =>
      _t('Opening Hours', 'විවෘත වේලාවන්', 'திறக்கும் நேரம்');
  String get entryFee => _t('Entry Fee', 'ප්‍රවේශ ගාස්තු', 'நுழைவுக் கட்டணம்');
  String get avgDailyBudget =>
      _t('Daily Budget', 'දෛනික අයවැය', 'தினசரி பட்ஜெட்');
  String get audioGuide =>
      _t('Audio Guide', 'ශ්‍රව්‍ය මාර්ගෝපදේශය', 'ஒலி வழிகாட்டி');
  String get downloadOffline =>
      _t('Save Offline', 'නොබැඳි ලෙස සුරකින්න', 'ஆஃப்லைனில் சேமி');
  String get savedOffline => _t(
    'Saved Offline',
    'නොබැඳි ලෙස සුරකින ලදි',
    'ஆஃப்லைனில் சேமிக்கப்பட்டது',
  );
  String get addToTrip =>
      _t('Add to Trip', 'සංචාරයට එක් කරන්න', 'பயணத்தில் சேர்');
  String get reviews =>
      _t('Traveler Reviews', 'සංචාරක අදහස්', 'பயணி விமர்சனங்கள்');
  String get writeReview =>
      _t('Write a Review', 'අදහසක් ලියන්න', 'விமர்சனம் எழுதுக');
  String get firstReviewHint => _t(
    'Be the first traveler to share a tip!',
    'මුල්ම සංචාරක අදහස එක් කරන්න!',
    'முதல் பயண குறிப்பை பகிரவும்!',
  );
  String get share => _t('Share', 'බෙදාගන්න', 'பகிர்');
  String get favorite => _t('Saved', 'සුරකින්න', 'சேமிக்கப்பட்டது');
  String get directions => _t('Open Map', 'සිතියම අරින්න', 'வரைபடம் திற');

  String get myTrips =>
      _t('My Sri Lanka Trips', 'මගේ ශ්‍රී ලංකා සංචාර', 'எனது இலங்கை பயணங்கள்');
  String get newTrip => _t('New Trip', 'නව සංචාරය', 'புதிய பயணம்');
  String get editTrip => _t('Edit Trip', 'සංචාරය සංස්කරණය', 'பயணத்தை திருத்து');
  String get deleteTrip => _t('Delete Trip', 'සංචාරය මකන්න', 'பயணத்தை நீக்கு');
  String get itinerary => _t('Itinerary', 'කාලසටහන', 'பயண அட்டவணை');
  String get expenses => _t('Expenses', 'වියදම්', 'செலவுகள்');
  String get journal => _t('Journal', 'සටහන් පොත', 'பயண குறிப்பேடு');
  String get packing => _t('Packing', 'ඇසුරුම්', 'பொருட்கள்');
  String get qrExport => _t('QR Share', 'QR බෙදාගැනීම', 'QR பகிர்வு');
  String get addActivity =>
      _t('Add Activity', 'ක්‍රියාකාරකමක් එක් කරන්න', 'செயல்பாட்டைச் சேர்');
  String get editActivity =>
      _t('Edit Activity', 'ක්‍රියාකාරකම සංස්කරණය', 'செயல்பாட்டைத் திருத்து');
  String get logExpense =>
      _t('Log Expense', 'වියදමක් එක් කරන්න', 'செலவைப் பதிவு செய்');
  String get editExpense =>
      _t('Edit Expense', 'වියදම සංස්කරණය', 'செலவைத் திருத்து');
  String get addJournal =>
      _t('Add Journal Memory', 'සටහනක් එක් කරන්න', 'நினைவு குறிப்பு சேர்');
  String get editJournal =>
      _t('Edit Journal Memory', 'සටහන සංස්කරණය', 'நினைவு குறிப்பைத் திருத்து');

  String get tabSearchDeals =>
      _t('Search & Deals', 'සෙවුම සහ දීමනා', 'தேடல் & சலுகை');
  String get tabOptimizer => _t('Optimizer', 'ප්‍රශස්තකරණය', 'மேம்படுத்தி');
  String get tabRates => _t('LKR Rates', 'රුපියල් අනුපාත', 'LKR மாற்று');
  String get styleLabel => _t('Style', 'වර්ගය', 'வகை');
  String get daysLabel => _t('Days', 'දින', 'நாட்கள்');
  String get paxLabel => _t('Pax', 'සංඛ්‍යාව', 'பயணிகள்');
  String get amountLabel => _t('Amount', 'මුදල', 'தொகை');
  String get fromLabel => _t('From', 'සිට', 'இருந்து');
  String get toLabel => _t('To', 'දක්වා', 'வரை');
  String get generateTripBtn => _t(
    'Generate & Save Offline Trip',
    'නොබැඳි සංචාරය සාදන්න',
    'ஆஃப்லைன் பயணம் உருவாக்கு',
  );
  String get dealsDetected => _t(
    'Detected Travel Deals',
    'හඳුනාගත් සංචාරක දීමනා',
    'கண்டறியப்பட்ட பயணச் சலுகைகள்',
  );
  String get transport => _t('Transport', 'ප්‍රවාහනය', 'போக்குவரத்து');
  String get hotels => _t('Hotels', 'හෝටල්', 'ஹோட்டல்கள்');
  String get activities => _t('Activities', 'ක්‍රියාකාරකම්', 'செயல்பாடுகள்');
  String get totalBudget => _t('Total Budget', 'මුළු අයවැය', 'மொத்த பட்ஜெட்');
  String get travelers => _t('Travelers', 'සංචාරකයන්', 'பயணிகள்');
  String get refreshRate =>
      _t('Refresh Rate', 'අනුපාතය යාවත්කාලීන කරන්න', 'விகிதத்தைப் புதுப்பி');

  String get tabBuddies => _t('Buddies', 'සගයන්', 'நண்பர்கள்');
  String get tabAskLocals =>
      _t('Ask Locals', 'ප්‍රශ්න අසන්න', 'உள்ளூர் கேள்விகள்');
  String get tabGems => _t('Hidden Gems', 'සැඟවුණු තැන්', 'மறைந்த இடங்கள்');
  String get findBuddy =>
      _t('Find a Travel Buddy', 'සංචාරක සගයෙකු සොයන්න', 'பயண நண்பரை தேடு');
  String get askQuestion => _t(
    'Ask Sri Lankan Locals',
    'ශ්‍රී ලාංකිකයන්ගෙන් අසන්න',
    'இலங்கை மக்களிடம் கேளுங்கள்',
  );
  String get submitGem => _t(
    'Submit Hidden Gem',
    'සැඟවුණු තැනක් යෝජනා කරන්න',
    'மறைந்த இடத்தை சமர்ப்பி',
  );
  String get addAnswer => _t('Add Answer', 'පිළිතුරක් එක් කරන්න', 'பதில் சேர்');
  String get reply => _t('Reply', 'පිළිතුරු', 'பதிலளி');
  String get destinationLabel => _t('Destination', 'ගමනාන්තය', 'இலக்கு');
  String get createTripFirst => _t(
    'Create a trip in the Trips tab first.',
    'පළමුව සංචාර පටිත්තෙන් සංචාරයක් සාදන්න.',
    'முதலில் பயணங்கள் தாவலில் ஒரு பயணத்தை உருவாக்கவும்.',
  );
  String get datesHint => _t(
    'Dates (e.g. Jan 10-14)',
    'දින (උදා. ජනවාරි 10-14)',
    'தேதிகள் (எ.கா. ஜன. 10-14)',
  );
  String get planContactNote => _t(
    'Plan / Contact Note',
    'සැලැස්ම / සම්බන්ධතා සටහන',
    'திட்டம் / தொடர்புக் குறிப்பு',
  );
  String get locationTag => _t(
    'Location Tag (e.g. Kandy)',
    'ස්ථානය (උදා. මහනුවර)',
    'இடம் (எ.கா. கண்டி)',
  );
  String get yourQuestion =>
      _t('Your question...', 'ඔබේ ප්‍රශ්නය...', 'உங்கள் கேள்வி...');
  String get shareLocalTip => _t(
    'Share a helpful local tip...',
    'ප්‍රයෝජනවත් දේශීය උපදෙසක් බෙදාගන්න...',
    'பயனுள்ள உள்ளூர் குறிப்பைப் பகிரவும்...',
  );
  String get spotName => _t('Spot Name', 'ස්ථානයේ නම', 'இடத்தின் பெயர்');
  String get district => _t('District', 'දිස්ත්‍රික්කය', 'மாவட்டம்');
  String get whyVisit =>
      _t('Why visit?', 'පැමිණිය යුත්තේ ඇයි?', 'ஏன் பார்க்க வேண்டும்?');
  String get submittedModeration => _t(
    'Submitted for moderation!',
    'සමාලෝචනය සඳහා යොමු කළා!',
    'மதிப்பாய்வுக்கு சமர்ப்பிக்கப்பட்டது!',
  );

  String get passportOrigin => _t(
    'Passport Origin Country',
    'විදේශ ගමන් බලපත්‍ර රට',
    'கடவுச்சீட்டு நாடு',
  );
  String get addReminder =>
      _t('Add Travel Reminder', 'සිහිකැඳවීමක් එක් කරන්න', 'நினைவூட்டல் சேர்');
  String get reminderField => _t('Reminder', 'සිහිකැඳවීම', 'நினைவூட்டல்');
  String get noteLabel => _t('Note', 'සටහන', 'குறிப்பு');
  String get etaTitle => _t(
    'Sri Lanka ETA / Visa Assistant',
    'ශ්‍රී ලංකා ETA / වීසා සහායක',
    'இலங்கை ETA / விசா உதவியாளர்',
  );

  String get aiBlueprintTitle => _t(
    'AI Sri Lanka Trip Blueprint',
    'AI ශ්‍රී ලංකා සංචාර සැලැස්ම',
    'AI இலங்கை பயணத் திட்டம்',
  );
  String get aiIntro => _t(
    'Ayubowan! I am your Serendib Vista AI Guide. Ask me about Sri Lanka trains, beaches, monsoons, food, or generate a full trip blueprint above!',
    'ආයුබෝවන්! මම ඔබේ Serendib Vista AI මාර්ගෝපදේශකයා. ශ්‍රී ලංකාවේ දුම්රිය, වෙරළ, මෝසම්, ආහාර ගැන අසන්න හෝ ඉහළින් සංචාර සැලැස්මක් සාදන්න!',
    'வணக்கம்! நான் உங்கள் Serendib Vista AI வழிகாட்டி. இலங்கை ரயில்கள், கடற்கரைகள், பருவமழை, உணவு பற்றி கேளுங்கள் அல்லது மேலே பயணத் திட்டத்தை உருவாக்குங்கள்!',
  );
  String get aiInputHint => _t(
    'Ask about Ella, Yala, food, weather...',
    'ඇල්ල, යාල, ආහාර, කාලගුණය ගැන අසන්න...',
    'எல்ல, யால, உணவு, வானிலை பற்றி கேளுங்கள்...',
  );
  String tripSaved(String title) => _t(
    'Saved "$title" to My Trips!',
    '"$title" මගේ සංචාර වෙත සුරැකුණා!',
    '"$title" எனது பயணங்களில் சேமிக்கப்பட்டது!',
  );
  String get activityTitle =>
      _t('Activity Title', 'ක්‍රියාකාරකමේ නම', 'செயல்பாட்டின் பெயர்');
  String get locationLabel =>
      _t('City / Location', 'නගරය / ස්ථානය', 'நகரம் / இடம்');
  String get notesLabel => _t('Notes', 'සටහන්', 'குறிப்புகள்');
  String get descriptionLabel => _t('Description', 'විස්තරය', 'விவரம்');
  String get categoryLabelText => _t('Category', 'වර්ගය', 'வகை');
  String dayLabel(int day) => _t('Day $day', '$day වන දිනය', '$dayஆம் நாள்');
  String get memoryTitle => _t('Memory Title', 'මතකයේ නම', 'நினைவின் தலைப்பு');
  String get travelStory => _t('Travel Story', 'සංචාරක කතාව', 'பயணக் கதை');
  String get voiceFallbackNotice => _t(
    'A Sinhala or Tamil voice is not installed. Narration may use the device default voice.',
    'සිංහල හෝ දෙමළ හඬක් ස්ථාපනය කර නැත. උපාංගයේ පෙරනිමි හඬ භාවිත විය හැක.',
    'சிங்களம் அல்லது தமிழ் குரல் நிறுவப்படவில்லை. சாதனத்தின் இயல்புநிலைக் குரல் பயன்படுத்தப்படலாம்.',
  );
  String get syncLogTitle => _t(
    'Sync & Network Log',
    'සමමුහුර්ත සහ ජාල සටහන්',
    'ஒத்திசைவு மற்றும் பிணையப் பதிவு',
  );
  String get packingListTitle => _t(
    'Essential Island Packing List',
    'දිවයිනේ සංචාරයට අත්‍යවශ්‍ය දෑ',
    'தீவுப் பயணத்திற்கான அத்தியாவசியப் பட்டியல்',
  );
  String get activityOverview => _t(
    'Travel Activity Overview',
    'සංචාරක ක්‍රියාකාරකම් සාරාංශය',
    'பயணச் செயல்பாடுகளின் கண்ணோட்டம்',
  );

  String get save => _t('Save', 'සුරකින්න', 'சேமி');
  String get cancel => _t('Cancel', 'අවලංගු', 'ரத்து');
  String get delete => _t('Delete', 'මකන්න', 'நீக்கு');
  String get edit => _t('Edit', 'සංස්කරණය', 'திருத்து');
  String get close => _t('Close', 'වසන්න', 'மூடு');
  String get add => _t('Add', 'එක් කරන්න', 'சேர்');
  String get language => _t('Language', 'භාෂාව', 'மொழி');
  String get darkMode => _t('Dark Theme', 'අඳුරු තේමාව', 'இருண்ட தீம்');
  String get settings => _t('Settings', 'සැකසුම්', 'அமைப்புகள்');
  String get noResults => _t(
    'No matching results found',
    'ගැළපෙන ප්‍රතිඵල හමු නොවීය',
    'பொருந்தும் முடிவுகள் இல்லை',
  );
}
