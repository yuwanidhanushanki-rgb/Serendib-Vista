import 'package:equatable/equatable.dart';

class ReviewModel extends Equatable {
  final String id;
  final String destinationId;
  final String authorName;
  final double rating;
  final String comment;
  final DateTime createdAt;

  const ReviewModel({
    required this.id,
    required this.destinationId,
    required this.authorName,
    required this.rating,
    required this.comment,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'destinationId': destinationId,
    'authorName': authorName,
    'rating': rating,
    'comment': comment,
    'createdAt': createdAt.toIso8601String(),
  };

  factory ReviewModel.fromJson(Map<String, dynamic> json) => ReviewModel(
    id: json['id'] as String? ?? '',
    destinationId: json['destinationId'] as String? ?? '',
    authorName: json['authorName'] as String? ?? 'Traveler',
    rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
    comment: json['comment'] as String? ?? '',
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  @override
  List<Object?> get props => [
    id,
    destinationId,
    authorName,
    rating,
    comment,
    createdAt,
  ];
}

class TravelReminder extends Equatable {
  final String id;
  final String title;
  final String destinationName;
  final DateTime scheduledAt;
  final bool isCompleted;
  final String note;

  const TravelReminder({
    required this.id,
    required this.title,
    required this.destinationName,
    required this.scheduledAt,
    this.isCompleted = false,
    this.note = '',
  });

  TravelReminder copyWith({bool? isCompleted, String? title, String? note}) =>
      TravelReminder(
        id: id,
        title: title ?? this.title,
        destinationName: destinationName,
        scheduledAt: scheduledAt,
        isCompleted: isCompleted ?? this.isCompleted,
        note: note ?? this.note,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'destinationName': destinationName,
    'scheduledAt': scheduledAt.toIso8601String(),
    'isCompleted': isCompleted,
    'note': note,
  };

  factory TravelReminder.fromJson(Map<String, dynamic> json) => TravelReminder(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    destinationName: json['destinationName'] as String? ?? '',
    scheduledAt:
        DateTime.tryParse(json['scheduledAt'] as String? ?? '') ??
        DateTime.now(),
    isCompleted: json['isCompleted'] as bool? ?? false,
    note: json['note'] as String? ?? '',
  );

  @override
  List<Object?> get props => [
    id,
    title,
    destinationName,
    scheduledAt,
    isCompleted,
    note,
  ];
}

class TripBuddyPost extends Equatable {
  final String id;
  final String name;
  final String country;
  final String destination;
  final String dates;
  final String style;
  final String contactNote;

  const TripBuddyPost({
    required this.id,
    required this.name,
    required this.country,
    required this.destination,
    required this.dates,
    required this.style,
    required this.contactNote,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'country': country,
    'destination': destination,
    'dates': dates,
    'style': style,
    'contactNote': contactNote,
  };

  factory TripBuddyPost.fromJson(Map<String, dynamic> json) => TripBuddyPost(
    id: json['id'] as String? ?? '',
    name: json['name'] as String? ?? '',
    country: json['country'] as String? ?? '',
    destination: json['destination'] as String? ?? '',
    dates: json['dates'] as String? ?? '',
    style: json['style'] as String? ?? 'Adventure',
    contactNote: json['contactNote'] as String? ?? '',
  );

  @override
  List<Object?> get props => [id, name, destination, dates];
}

class LocalQuestion extends Equatable {
  final String id;
  final String author;
  final String question;
  final String locationTag;
  final List<String> answers;
  final DateTime createdAt;

  const LocalQuestion({
    required this.id,
    required this.author,
    required this.question,
    required this.locationTag,
    this.answers = const [],
    required this.createdAt,
  });

  LocalQuestion copyWith({List<String>? answers}) => LocalQuestion(
    id: id,
    author: author,
    question: question,
    locationTag: locationTag,
    answers: answers ?? this.answers,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'author': author,
    'question': question,
    'locationTag': locationTag,
    'answers': answers,
    'createdAt': createdAt.toIso8601String(),
  };

  factory LocalQuestion.fromJson(Map<String, dynamic> json) => LocalQuestion(
    id: json['id'] as String? ?? '',
    author: json['author'] as String? ?? '',
    question: json['question'] as String? ?? '',
    locationTag: json['locationTag'] as String? ?? 'Sri Lanka',
    answers: List<String>.from(json['answers'] as List? ?? []),
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  @override
  List<Object?> get props => [id, author, question, locationTag, answers];
}

class HiddenGemSubmission extends Equatable {
  final String id;
  final String title;
  final String district;
  final String description;
  final String submittedBy;
  final String status;
  final DateTime createdAt;

  const HiddenGemSubmission({
    required this.id,
    required this.title,
    required this.district,
    required this.description,
    required this.submittedBy,
    this.status = 'pending',
    required this.createdAt,
  });

  HiddenGemSubmission copyWith({String? status}) => HiddenGemSubmission(
    id: id,
    title: title,
    district: district,
    description: description,
    submittedBy: submittedBy,
    status: status ?? this.status,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'district': district,
    'description': description,
    'submittedBy': submittedBy,
    'status': status,
    'createdAt': createdAt.toIso8601String(),
  };

  factory HiddenGemSubmission.fromJson(Map<String, dynamic> json) =>
      HiddenGemSubmission(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        district: json['district'] as String? ?? '',
        description: json['description'] as String? ?? '',
        submittedBy: json['submittedBy'] as String? ?? 'Explorer',
        status: json['status'] as String? ?? 'pending',
        createdAt:
            DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );

  @override
  List<Object?> get props => [id, title, district, status];
}

class AudioPlaybackState extends Equatable {
  final String? guideId;
  final bool isPlaying;
  final bool isLoading;
  final Duration position;
  final Duration duration;
  final String? errorMessage;

  const AudioPlaybackState({
    this.guideId,
    this.isPlaying = false,
    this.isLoading = false,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.errorMessage,
  });

  bool get isReady => !isLoading && duration > Duration.zero;

  AudioPlaybackState copyWith({
    String? guideId,
    bool? isPlaying,
    bool? isLoading,
    Duration? position,
    Duration? duration,
    String? errorMessage,
  }) => AudioPlaybackState(
    guideId: guideId ?? this.guideId,
    isPlaying: isPlaying ?? this.isPlaying,
    isLoading: isLoading ?? this.isLoading,
    position: position ?? this.position,
    duration: duration ?? this.duration,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [
    guideId,
    isPlaying,
    isLoading,
    position,
    duration,
    errorMessage,
  ];
}

class SyncLogEntry extends Equatable {
  final DateTime timestamp;
  final String level;
  final String message;

  const SyncLogEntry({
    required this.timestamp,
    required this.level,
    required this.message,
  });

  @override
  List<Object?> get props => [timestamp, level, message];
}
