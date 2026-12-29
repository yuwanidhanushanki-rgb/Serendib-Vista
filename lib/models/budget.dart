import 'package:equatable/equatable.dart';

class TripBudgetBreakdown extends Equatable {
  final double totalBudget;
  final double transportCost;
  final double hotelCost;
  final double activitiesCost;
  final double foodEstimate;
  final double contingency;

  const TripBudgetBreakdown({
    required this.totalBudget,
    required this.transportCost,
    required this.hotelCost,
    required this.activitiesCost,
    required this.foodEstimate,
    required this.contingency,
  });

  double get totalAllocated =>
      transportCost + hotelCost + activitiesCost + foodEstimate + contingency;

  double get remaining => totalBudget - totalAllocated;

  double get percentageUsed =>
      totalBudget > 0 ? (totalAllocated / totalBudget) * 100 : 0;

  @override
  List<Object?> get props => [
    totalBudget,
    transportCost,
    hotelCost,
    activitiesCost,
    foodEstimate,
    contingency,
  ];
}

class DealInfo extends Equatable {
  final String title;
  final String description;
  final double savingsUsd;
  final double savingsPercentage;
  final String type;
  final int daysUntilExpiry;

  const DealInfo({
    required this.title,
    required this.description,
    required this.savingsUsd,
    required this.savingsPercentage,
    required this.type,
    required this.daysUntilExpiry,
  });

  @override
  List<Object?> get props => [
    title,
    description,
    savingsUsd,
    savingsPercentage,
    type,
  ];
}
