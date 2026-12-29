import 'package:equatable/equatable.dart';

class TrilingualText extends Equatable {
  final String en;
  final String si;
  final String ta;

  const TrilingualText({required this.en, required this.si, required this.ta});

  String of(String langCode) {
    switch (langCode) {
      case 'si':
        return si;
      case 'ta':
        return ta;
      default:
        return en;
    }
  }

  Map<String, dynamic> toJson() => {'en': en, 'si': si, 'ta': ta};

  factory TrilingualText.fromJson(Map<String, dynamic> json) => TrilingualText(
    en: json['en'] as String? ?? '',
    si: json['si'] as String? ?? json['en'] as String? ?? '',
    ta: json['ta'] as String? ?? json['en'] as String? ?? '',
  );

  @override
  List<Object?> get props => [en, si, ta];
}

class DestinationModel extends Equatable {
  final String id;
  final TrilingualText name;
  final String province;
  final String city;
  final String category;
  final String imageAsset;
  final TrilingualText description;
  final double rating;
  final int reviewCount;
  final List<String> tags;
  final List<String> highlights;
  final String bestTime;
  final double avgDailyBudgetUsd;
  final double latitude;
  final double longitude;
  final String audioScript;
  final Duration audioDuration;
  final bool isHiddenGem;
  final String openingHours;
  final String entryFee;

  const DestinationModel({
    required this.id,
    required this.name,
    required this.province,
    required this.city,
    required this.category,
    required this.imageAsset,
    required this.description,
    required this.rating,
    this.reviewCount = 0,
    this.tags = const [],
    this.highlights = const [],
    this.bestTime = '',
    this.avgDailyBudgetUsd = 45,
    required this.latitude,
    required this.longitude,
    this.audioScript = '',
    this.audioDuration = const Duration(minutes: 3, seconds: 15),
    this.isHiddenGem = false,
    this.openingHours = '06:00 AM - 06:00 PM',
    this.entryFee = 'LKR 1,500 / USD 15',
  });

  @override
  List<Object?> get props => [id, city, category, rating, isHiddenGem];
}

enum SearchListingType { transport, hotel, activity }

class TravelListing extends Equatable {
  final String id;
  final SearchListingType type;
  final String title;
  final String city;
  final String provider;
  final double priceUsd;
  final double rating;
  final int durationMinutes;
  final String imageAsset;
  final String description;
  final List<String> amenities;

  const TravelListing({
    required this.id,
    required this.type,
    required this.title,
    required this.city,
    required this.provider,
    required this.priceUsd,
    required this.rating,
    this.durationMinutes = 0,
    required this.imageAsset,
    required this.description,
    this.amenities = const [],
  });

  @override
  List<Object?> get props => [id, type, title, city, priceUsd, rating];
}
