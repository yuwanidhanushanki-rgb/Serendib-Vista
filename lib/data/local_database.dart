import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/community.dart';
import '../models/trip.dart';
import 'sri_lanka_seed_data.dart';

class LocalDatabase {
  static const _kTrips = 'sv_trips_v1';
  static const _kFavorites = 'sv_favorites_v1';
  static const _kReviews = 'sv_reviews_v1';
  static const _kReminders = 'sv_reminders_v1';
  static const _kBuddies = 'sv_buddies_v1';
  static const _kQuestions = 'sv_questions_v1';
  static const _kHiddenGems = 'sv_hidden_gems_v1';
  static const _kDownloadedAudio = 'sv_downloaded_audio_v1';
  static const _kLastSynced = 'sv_last_synced_v1';
  static const _kPendingOps = 'sv_pending_ops_v1';
  static const _kUserName = 'sv_user_name_v1';
  static const _kUserEmail = 'sv_user_email_v1';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<List<TripModel>> loadTrips() async {
    final p = await _prefs;
    final raw = p.getString(_kTrips);
    if (raw == null) return SriLankaSeedData.initialTrips();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => TripModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialTrips();
    }
  }

  Future<void> saveTrips(List<TripModel> trips) async {
    final p = await _prefs;
    await p.setString(
      _kTrips,
      jsonEncode(trips.map((e) => e.toJson()).toList()),
    );
  }

  Future<Set<String>> loadFavorites() async {
    final p = await _prefs;
    return (p.getStringList(_kFavorites) ?? ['sigiriya', 'ella_nine_arch'])
        .toSet();
  }

  Future<void> saveFavorites(Set<String> ids) async {
    final p = await _prefs;
    await p.setStringList(_kFavorites, ids.toList());
  }

  Future<List<ReviewModel>> loadReviews() async {
    final p = await _prefs;
    final raw = p.getString(_kReviews);
    if (raw == null) return SriLankaSeedData.initialReviews();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => ReviewModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialReviews();
    }
  }

  Future<void> saveReviews(List<ReviewModel> reviews) async {
    final p = await _prefs;
    await p.setString(
      _kReviews,
      jsonEncode(reviews.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<TravelReminder>> loadReminders() async {
    final p = await _prefs;
    final raw = p.getString(_kReminders);
    if (raw == null) return SriLankaSeedData.initialReminders();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => TravelReminder.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialReminders();
    }
  }

  Future<void> saveReminders(List<TravelReminder> items) async {
    final p = await _prefs;
    await p.setString(
      _kReminders,
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<TripBuddyPost>> loadBuddies() async {
    final p = await _prefs;
    final raw = p.getString(_kBuddies);
    if (raw == null) return SriLankaSeedData.initialBuddies();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => TripBuddyPost.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialBuddies();
    }
  }

  Future<void> saveBuddies(List<TripBuddyPost> items) async {
    final p = await _prefs;
    await p.setString(
      _kBuddies,
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<LocalQuestion>> loadQuestions() async {
    final p = await _prefs;
    final raw = p.getString(_kQuestions);
    if (raw == null) return SriLankaSeedData.initialQuestions();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => LocalQuestion.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialQuestions();
    }
  }

  Future<void> saveQuestions(List<LocalQuestion> items) async {
    final p = await _prefs;
    await p.setString(
      _kQuestions,
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  Future<List<HiddenGemSubmission>> loadHiddenGems() async {
    final p = await _prefs;
    final raw = p.getString(_kHiddenGems);
    if (raw == null) return SriLankaSeedData.initialHiddenGems();
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => HiddenGemSubmission.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return SriLankaSeedData.initialHiddenGems();
    }
  }

  Future<void> saveHiddenGems(List<HiddenGemSubmission> items) async {
    final p = await _prefs;
    await p.setString(
      _kHiddenGems,
      jsonEncode(items.map((e) => e.toJson()).toList()),
    );
  }

  Future<Set<String>> loadDownloadedAudioIds() async {
    final p = await _prefs;
    return (p.getStringList(_kDownloadedAudio) ?? ['sigiriya', 'kandy_temple'])
        .toSet();
  }

  Future<void> saveDownloadedAudioIds(Set<String> ids) async {
    final p = await _prefs;
    await p.setStringList(_kDownloadedAudio, ids.toList());
  }

  Future<DateTime?> loadLastSyncedAt() async {
    final p = await _prefs;
    final raw = p.getString(_kLastSynced);
    return raw == null ? null : DateTime.tryParse(raw);
  }

  Future<void> saveLastSyncedAt(DateTime time) async {
    final p = await _prefs;
    await p.setString(_kLastSynced, time.toIso8601String());
  }

  Future<List<String>> loadPendingOps() async {
    final p = await _prefs;
    return p.getStringList(_kPendingOps) ?? [];
  }

  Future<void> savePendingOps(List<String> ops) async {
    final p = await _prefs;
    await p.setStringList(_kPendingOps, ops);
  }

  Future<({String name, String email})?> loadUser() async {
    final p = await _prefs;
    final email = p.getString(_kUserEmail);
    if (email == null) return null;
    return (name: p.getString(_kUserName) ?? 'Explorer', email: email);
  }

  Future<void> saveUser(String name, String email) async {
    final p = await _prefs;
    await p.setString(_kUserName, name);
    await p.setString(_kUserEmail, email);
  }

  Future<void> clearUser() async {
    final p = await _prefs;
    await p.remove(_kUserName);
    await p.remove(_kUserEmail);
  }
}
