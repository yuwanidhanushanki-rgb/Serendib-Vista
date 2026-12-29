import 'package:equatable/equatable.dart';

class ItineraryItem extends Equatable {
  final String id;
  final int dayNumber;
  final String title;
  final String? location;
  final String category;
  final String timeSlot;
  final String notes;
  final bool isDone;

  const ItineraryItem({
    required this.id,
    required this.dayNumber,
    required this.title,
    this.location,
    this.category = 'activity',
    this.timeSlot = '09:00 AM',
    this.notes = '',
    this.isDone = false,
  });

  ItineraryItem copyWith({
    String? title,
    String? location,
    String? category,
    String? timeSlot,
    String? notes,
    bool? isDone,
  }) => ItineraryItem(
    id: id,
    dayNumber: dayNumber,
    title: title ?? this.title,
    location: location ?? this.location,
    category: category ?? this.category,
    timeSlot: timeSlot ?? this.timeSlot,
    notes: notes ?? this.notes,
    isDone: isDone ?? this.isDone,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'dayNumber': dayNumber,
    'title': title,
    'location': location,
    'category': category,
    'timeSlot': timeSlot,
    'notes': notes,
    'isDone': isDone,
  };

  factory ItineraryItem.fromJson(Map<String, dynamic> json) => ItineraryItem(
    id: json['id'] as String? ?? '',
    dayNumber: json['dayNumber'] as int? ?? 1,
    title: json['title'] as String? ?? '',
    location: json['location'] as String?,
    category: json['category'] as String? ?? 'activity',
    timeSlot: json['timeSlot'] as String? ?? '09:00 AM',
    notes: json['notes'] as String? ?? '',
    isDone: json['isDone'] as bool? ?? false,
  );

  @override
  List<Object?> get props => [
    id,
    dayNumber,
    title,
    location,
    category,
    timeSlot,
    notes,
    isDone,
  ];
}

class ExpenseEntry extends Equatable {
  final String id;
  final String title;
  final String category;
  final double amountUsd;
  final DateTime date;
  final String notes;

  const ExpenseEntry({
    required this.id,
    required this.title,
    required this.category,
    required this.amountUsd,
    required this.date,
    this.notes = '',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'category': category,
    'amountUsd': amountUsd,
    'date': date.toIso8601String(),
    'notes': notes,
  };

  factory ExpenseEntry.fromJson(Map<String, dynamic> json) => ExpenseEntry(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    category: json['category'] as String? ?? 'Other',
    amountUsd: (json['amountUsd'] as num?)?.toDouble() ?? 0,
    date: DateTime.tryParse(json['date'] as String? ?? '') ?? DateTime.now(),
    notes: json['notes'] as String? ?? '',
  );

  @override
  List<Object?> get props => [id, title, category, amountUsd, date, notes];
}

class JournalEntry extends Equatable {
  final String id;
  final String title;
  final String note;
  final String location;
  final String mood;
  final DateTime createdAt;

  const JournalEntry({
    required this.id,
    required this.title,
    required this.note,
    required this.location,
    this.mood = 'Amazing',
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'note': note,
    'location': location,
    'mood': mood,
    'createdAt': createdAt.toIso8601String(),
  };

  factory JournalEntry.fromJson(Map<String, dynamic> json) => JournalEntry(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    note: json['note'] as String? ?? '',
    location: json['location'] as String? ?? '',
    mood: json['mood'] as String? ?? 'Amazing',
    createdAt:
        DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
  );

  @override
  List<Object?> get props => [id, title, note, location, mood, createdAt];
}

class TripModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final int travelers;
  final double budgetUsd;
  final String status;
  final String coverAsset;
  final List<String> destinationIds;
  final List<ItineraryItem> itinerary;
  final List<ExpenseEntry> expenses;
  final List<JournalEntry> journal;
  final List<String> checkedPackingItems;
  final bool pendingSync;
  final DateTime updatedAt;

  const TripModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.startDate,
    required this.endDate,
    this.travelers = 2,
    this.budgetUsd = 500,
    this.status = 'planning',
    this.coverAsset = 'assets/images/sigiriya.jpg',
    this.destinationIds = const [],
    this.itinerary = const [],
    this.expenses = const [],
    this.journal = const [],
    this.checkedPackingItems = const [],
    this.pendingSync = false,
    required this.updatedAt,
  });

  int get numberOfDays => endDate.difference(startDate).inDays + 1;
  double get totalSpentUsd => expenses.fold(0.0, (s, e) => s + e.amountUsd);
  double get remainingUsd => budgetUsd - totalSpentUsd;

  TripModel copyWith({
    String? title,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    int? travelers,
    double? budgetUsd,
    String? status,
    String? coverAsset,
    List<String>? destinationIds,
    List<ItineraryItem>? itinerary,
    List<ExpenseEntry>? expenses,
    List<JournalEntry>? journal,
    List<String>? checkedPackingItems,
    bool? pendingSync,
    DateTime? updatedAt,
  }) => TripModel(
    id: id,
    title: title ?? this.title,
    description: description ?? this.description,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    travelers: travelers ?? this.travelers,
    budgetUsd: budgetUsd ?? this.budgetUsd,
    status: status ?? this.status,
    coverAsset: coverAsset ?? this.coverAsset,
    destinationIds: destinationIds ?? this.destinationIds,
    itinerary: itinerary ?? this.itinerary,
    expenses: expenses ?? this.expenses,
    journal: journal ?? this.journal,
    checkedPackingItems: checkedPackingItems ?? this.checkedPackingItems,
    pendingSync: pendingSync ?? this.pendingSync,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate.toIso8601String(),
    'travelers': travelers,
    'budgetUsd': budgetUsd,
    'status': status,
    'coverAsset': coverAsset,
    'destinationIds': destinationIds,
    'itinerary': itinerary.map((e) => e.toJson()).toList(),
    'expenses': expenses.map((e) => e.toJson()).toList(),
    'journal': journal.map((e) => e.toJson()).toList(),
    'checkedPackingItems': checkedPackingItems,
    'pendingSync': pendingSync,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    description: json['description'] as String? ?? '',
    startDate:
        DateTime.tryParse(json['startDate'] as String? ?? '') ?? DateTime.now(),
    endDate:
        DateTime.tryParse(json['endDate'] as String? ?? '') ??
        DateTime.now().add(const Duration(days: 3)),
    travelers: json['travelers'] as int? ?? 2,
    budgetUsd: (json['budgetUsd'] as num?)?.toDouble() ?? 500,
    status: json['status'] as String? ?? 'planning',
    coverAsset: json['coverAsset'] as String? ?? 'assets/images/sigiriya.jpg',
    destinationIds: List<String>.from(json['destinationIds'] as List? ?? []),
    itinerary:
        (json['itinerary'] as List? ?? [])
            .map((e) => ItineraryItem.fromJson(e as Map<String, dynamic>))
            .toList(),
    expenses:
        (json['expenses'] as List? ?? [])
            .map((e) => ExpenseEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
    journal:
        (json['journal'] as List? ?? [])
            .map((e) => JournalEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
    checkedPackingItems: List<String>.from(
      json['checkedPackingItems'] as List? ?? [],
    ),
    pendingSync: json['pendingSync'] as bool? ?? false,
    updatedAt:
        DateTime.tryParse(json['updatedAt'] as String? ?? '') ?? DateTime.now(),
  );

  @override
  List<Object?> get props => [
    id,
    title,
    startDate,
    endDate,
    travelers,
    budgetUsd,
    status,
    destinationIds,
    itinerary,
    expenses,
    journal,
    checkedPackingItems,
    pendingSync,
    updatedAt,
  ];
}
