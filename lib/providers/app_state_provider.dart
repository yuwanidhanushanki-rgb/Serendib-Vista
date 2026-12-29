import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../data/local_database.dart';
import '../data/sri_lanka_seed_data.dart';
import '../models/community.dart';
import '../models/destination.dart';
import '../models/trip.dart';
import '../services/audio_tour_service.dart';
import '../services/sync_service.dart';

class AppStateProvider extends ChangeNotifier {
  final LocalDatabase _db = LocalDatabase();
  late final SyncService _syncService = SyncService(_db);
  final _uuid = const Uuid();

  bool _initialized = false;
  bool get initialized => _initialized;

  String? _userName;
  String? _userEmail;
  bool get isLoggedIn => _userEmail != null;
  String get userName => _userName ?? 'Explorer';
  String get userEmail => _userEmail ?? 'guest@serendibvista.lk';

  final List<DestinationModel> destinations = SriLankaSeedData.destinations;
  final List<TravelListing> listings = SriLankaSeedData.listings;
  List<TripModel> _trips = [];
  Set<String> _favorites = {};
  List<ReviewModel> _reviews = [];
  List<TravelReminder> _reminders = [];
  List<TripBuddyPost> _buddies = [];
  List<LocalQuestion> _questions = [];
  List<HiddenGemSubmission> _hiddenGems = [];
  Set<String> _downloadedAudioIds = {};

  bool _isOnline = true;
  bool _simulateOffline = false;
  bool _isSyncing = false;
  DateTime? _lastSyncedAt;
  List<String> _pendingOps = [];
  final List<SyncLogEntry> _syncLogs = [];

  AudioPlaybackState _audioState = const AudioPlaybackState();
  Timer? _audioTimer;

  List<TripModel> get trips => List.unmodifiable(_trips);
  Set<String> get favorites => Set.unmodifiable(_favorites);
  List<ReviewModel> get reviews => List.unmodifiable(_reviews);
  List<TravelReminder> get reminders => List.unmodifiable(_reminders);
  List<TripBuddyPost> get buddies => List.unmodifiable(_buddies);
  List<LocalQuestion> get questions => List.unmodifiable(_questions);
  List<HiddenGemSubmission> get hiddenGems => List.unmodifiable(_hiddenGems);
  Set<String> get downloadedAudioIds => Set.unmodifiable(_downloadedAudioIds);

  bool get isOnline => _isOnline && !_simulateOffline;
  bool get simulateOffline => _simulateOffline;
  bool get isSyncing => _isSyncing;
  DateTime? get lastSyncedAt => _lastSyncedAt;
  int get pendingOpsCount => _pendingOps.length;
  List<SyncLogEntry> get syncLogs => List.unmodifiable(_syncLogs);
  AudioPlaybackState get audioState => _audioState;

  Future<void> initialize() async {
    if (_initialized) return;
    _trips = await _db.loadTrips();
    _favorites = await _db.loadFavorites();
    _reviews = await _db.loadReviews();
    _reminders = await _db.loadReminders();
    _buddies = await _db.loadBuddies();
    _questions = await _db.loadQuestions();
    _hiddenGems = await _db.loadHiddenGems();
    _downloadedAudioIds = await _db.loadDownloadedAudioIds();
    _lastSyncedAt = await _db.loadLastSyncedAt();
    _pendingOps = await _db.loadPendingOps();
    final savedUser = await _db.loadUser();
    if (savedUser != null) {
      _userName = savedUser.name;
      _userEmail = savedUser.email;
    }
    _syncLogs.add(
      SyncLogEntry(
        timestamp: DateTime.now(),
        level: 'INFO',
        message:
            'Loaded ${destinations.length} Sri Lanka destinations & ${_trips.length} local trip(s).',
      ),
    );
    _initialized = true;
    notifyListeners();
  }

  Future<void> signIn(String name, String email) async {
    _userName = name.trim().isEmpty ? 'Sri Lanka Explorer' : name.trim();
    _userEmail = email.trim();
    await _db.saveUser(_userName!, _userEmail!);
    _addLog('INFO', 'Signed in as $_userName ($_userEmail).');
    notifyListeners();
  }

  Future<void> signOut() async {
    _userName = null;
    _userEmail = null;
    await _db.clearUser();
    _addLog('INFO', 'Signed out cleanly.');
    notifyListeners();
  }

  void toggleSimulateOffline() {
    _simulateOffline = !_simulateOffline;
    _addLog(
      _simulateOffline ? 'WARN' : 'INFO',
      _simulateOffline
          ? 'Offline simulation enabled — using local cache & queue.'
          : 'Offline simulation disabled — live sync ready.',
    );
    notifyListeners();
  }

  Future<({bool isOnline, int flushedOps})> syncNow() async {
    _isSyncing = true;
    notifyListeners();
    final result = await _syncService.syncAll(
      simulateOffline: _simulateOffline,
    );
    _isOnline = result.isOnline;
    if (result.isOnline) {
      _lastSyncedAt = result.syncedAt;
      _pendingOps = [];
      _trips = _trips.map((t) => t.copyWith(pendingSync: false)).toList();
      await _db.saveTrips(_trips);
    }
    _syncLogs.insertAll(0, result.logs);
    _isSyncing = false;
    notifyListeners();
    return (isOnline: result.isOnline, flushedOps: result.flushedOps);
  }

  Future<void> _queueOp(String description) async {
    _pendingOps.add('${DateTime.now().toIso8601String()}::$description');
    await _db.savePendingOps(_pendingOps);
    _addLog('SYNC', 'Queued offline op: $description');
  }

  void _addLog(String level, String message) {
    _syncLogs.insert(
      0,
      SyncLogEntry(timestamp: DateTime.now(), level: level, message: message),
    );
    if (_syncLogs.length > 50) _syncLogs.removeLast();
  }

  bool isFavorite(String destinationId) => _favorites.contains(destinationId);

  Future<void> toggleFavorite(String destinationId) async {
    if (_favorites.contains(destinationId)) {
      _favorites.remove(destinationId);
    } else {
      _favorites.add(destinationId);
    }
    await _db.saveFavorites(_favorites);
    await _queueOp('toggleFavorite:$destinationId');
    notifyListeners();
  }

  Future<TripModel> createTrip({
    required String title,
    String description = '',
    required DateTime startDate,
    required DateTime endDate,
    int travelers = 2,
    double budgetUsd = 500,
    String coverAsset = 'assets/images/sigiriya.jpg',
    List<String> destinationIds = const [],
  }) async {
    final trip = TripModel(
      id: _uuid.v4(),
      title: title.trim(),
      description: description.trim(),
      startDate: startDate,
      endDate: endDate,
      travelers: travelers,
      budgetUsd: budgetUsd,
      coverAsset: coverAsset,
      destinationIds: destinationIds,
      pendingSync: true,
      updatedAt: DateTime.now(),
    );
    _trips = [trip, ..._trips];
    await _db.saveTrips(_trips);
    await _queueOp('createTrip:${trip.id}');
    notifyListeners();
    return trip;
  }

  Future<void> addExistingTrip(TripModel trip) async {
    _trips = [trip, ..._trips];
    await _db.saveTrips(_trips);
    await _queueOp('addTrip:${trip.id}');
    notifyListeners();
  }

  Future<void> updateTrip(TripModel updated) async {
    _trips =
        _trips
            .map(
              (t) =>
                  t.id == updated.id
                      ? updated.copyWith(
                        pendingSync: true,
                        updatedAt: DateTime.now(),
                      )
                      : t,
            )
            .toList();
    await _db.saveTrips(_trips);
    await _queueOp('updateTrip:${updated.id}');
    notifyListeners();
  }

  Future<void> deleteTrip(String tripId) async {
    _trips = _trips.where((t) => t.id != tripId).toList();
    await _db.saveTrips(_trips);
    await _queueOp('deleteTrip:$tripId');
    notifyListeners();
  }

  Future<void> addDestinationToTrip(
    String tripId,
    DestinationModel dest,
  ) async {
    final idx = _trips.indexWhere((t) => t.id == tripId);
    if (idx == -1) return;
    final trip = _trips[idx];
    final ids = {...trip.destinationIds, dest.id}.toList();
    final day = (trip.itinerary.length + 1).clamp(1, trip.numberOfDays);
    final newItem = ItineraryItem(
      id: _uuid.v4(),
      dayNumber: day,
      title: 'Visit ${dest.name.en}',
      location: dest.city,
      category: dest.category == 'Food' ? 'meal' : 'activity',
      timeSlot: '09:00 AM',
      notes: 'Best time: ${dest.bestTime}',
    );
    await updateTrip(
      trip.copyWith(
        destinationIds: ids,
        itinerary: [...trip.itinerary, newItem],
        coverAsset: trip.coverAsset.isEmpty ? dest.imageAsset : trip.coverAsset,
      ),
    );
  }

  List<ReviewModel> reviewsFor(String destinationId) =>
      _reviews.where((r) => r.destinationId == destinationId).toList();

  Future<void> addReview({
    required String destinationId,
    required double rating,
    required String comment,
  }) async {
    final review = ReviewModel(
      id: _uuid.v4(),
      destinationId: destinationId,
      authorName: userName,
      rating: rating,
      comment: comment.trim(),
      createdAt: DateTime.now(),
    );
    _reviews = [review, ..._reviews];
    await _db.saveReviews(_reviews);
    await _queueOp('addReview:$destinationId');
    notifyListeners();
  }

  Future<void> deleteReview(String reviewId) async {
    _reviews = _reviews.where((r) => r.id != reviewId).toList();
    await _db.saveReviews(_reviews);
    notifyListeners();
  }

  Future<void> addReminder({
    required String title,
    required String destinationName,
    required DateTime scheduledAt,
    String note = '',
  }) async {
    final item = TravelReminder(
      id: _uuid.v4(),
      title: title.trim(),
      destinationName: destinationName.trim(),
      scheduledAt: scheduledAt,
      note: note.trim(),
    );
    _reminders = [item, ..._reminders];
    await _db.saveReminders(_reminders);
    await _queueOp('addReminder:${item.id}');
    notifyListeners();
  }

  Future<void> toggleReminder(String id) async {
    _reminders =
        _reminders
            .map(
              (r) => r.id == id ? r.copyWith(isCompleted: !r.isCompleted) : r,
            )
            .toList();
    await _db.saveReminders(_reminders);
    notifyListeners();
  }

  Future<void> deleteReminder(String id) async {
    _reminders = _reminders.where((r) => r.id != id).toList();
    await _db.saveReminders(_reminders);
    notifyListeners();
  }

  Future<void> addBuddyPost(TripBuddyPost post) async {
    _buddies = [post, ..._buddies];
    await _db.saveBuddies(_buddies);
    await _queueOp('addBuddy:${post.id}');
    notifyListeners();
  }

  Future<void> addQuestion(String question, String locationTag) async {
    final q = LocalQuestion(
      id: _uuid.v4(),
      author: userName,
      question: question.trim(),
      locationTag:
          locationTag.trim().isEmpty ? 'Sri Lanka' : locationTag.trim(),
      createdAt: DateTime.now(),
    );
    _questions = [q, ..._questions];
    await _db.saveQuestions(_questions);
    await _queueOp('addQuestion:${q.id}');
    notifyListeners();
  }

  Future<void> answerQuestion(String questionId, String answer) async {
    _questions =
        _questions
            .map(
              (q) =>
                  q.id == questionId
                      ? q.copyWith(answers: [...q.answers, answer.trim()])
                      : q,
            )
            .toList();
    await _db.saveQuestions(_questions);
    notifyListeners();
  }

  Future<void> submitHiddenGem({
    required String title,
    required String district,
    required String description,
  }) async {
    final gem = HiddenGemSubmission(
      id: _uuid.v4(),
      title: title.trim(),
      district: district.trim(),
      description: description.trim(),
      submittedBy: userName,
      createdAt: DateTime.now(),
    );
    _hiddenGems = [gem, ..._hiddenGems];
    await _db.saveHiddenGems(_hiddenGems);
    await _queueOp('submitGem:${gem.id}');
    notifyListeners();
  }

  Future<void> moderateGem(String id, String status) async {
    _hiddenGems =
        _hiddenGems
            .map((g) => g.id == id ? g.copyWith(status: status) : g)
            .toList();
    await _db.saveHiddenGems(_hiddenGems);
    _addLog('INFO', 'Moderation updated gem $id -> $status');
    notifyListeners();
  }

  bool isAudioDownloaded(String destId) => _downloadedAudioIds.contains(destId);

  Future<void> toggleAudioDownload(String destId) async {
    if (_downloadedAudioIds.contains(destId)) {
      _downloadedAudioIds.remove(destId);
      _addLog('INFO', 'Removed offline audio cache for $destId');
    } else {
      _downloadedAudioIds.add(destId);
      _addLog('SYNC', 'Downloaded audio guide $destId for offline playback');
    }
    await _db.saveDownloadedAudioIds(_downloadedAudioIds);
    notifyListeners();
  }

  Future<bool> playAudioGuide(DestinationModel dest, String langCode) async {
    if (_audioState.guideId == dest.id && _audioState.isPlaying) {
      await pauseAudioGuide();
      return true;
    }

    _audioTimer?.cancel();
    final script =
        langCode == 'en'
            ? dest.audioScript
            : '${dest.name.of(langCode)}. ${dest.description.of(langCode)}';
    _audioState = AudioPlaybackState(
      guideId: dest.id,
      isPlaying: true,
      position: Duration.zero,
      duration: dest.audioDuration,
    );
    notifyListeners();

    final speech = AudioTourService.speak(script, langCode: langCode);

    _audioTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final next = _audioState.position + const Duration(seconds: 1);
      if (next >= _audioState.duration) {
        timer.cancel();
        _audioState = _audioState.copyWith(
          isPlaying: false,
          position: _audioState.duration,
        );
        AudioTourService.stop();
      } else {
        _audioState = _audioState.copyWith(position: next);
      }
      notifyListeners();
    });
    return speech;
  }

  Future<void> pauseAudioGuide() async {
    _audioTimer?.cancel();
    await AudioTourService.stop();
    _audioState = _audioState.copyWith(isPlaying: false);
    notifyListeners();
  }

  void seekAudioGuide(Duration position) {
    final clamped =
        position < Duration.zero
            ? Duration.zero
            : (position > _audioState.duration
                ? _audioState.duration
                : position);
    _audioState = _audioState.copyWith(position: clamped);
    notifyListeners();
  }

  @override
  void dispose() {
    _audioTimer?.cancel();
    AudioTourService.stop();
    super.dispose();
  }
}
