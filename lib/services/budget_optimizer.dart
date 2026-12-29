import '../models/budget.dart';
import '../models/destination.dart';

class BudgetOptimizer {
  BudgetOptimizer._();

  static TripBudgetBreakdown optimize({
    required double totalBudgetUsd,
    required int days,
    required int travelers,
    List<TravelListing> selectedListings = const [],
  }) {
    final transportEst = totalBudgetUsd * 0.22;
    final hotelEst = totalBudgetUsd * 0.36;
    final activitiesEst = totalBudgetUsd * 0.18;
    final foodEst = totalBudgetUsd * 0.18;
    final contingency = totalBudgetUsd * 0.06;

    double actualTransport = 0;
    double actualHotel = 0;
    double actualActivity = 0;

    for (final l in selectedListings) {
      switch (l.type) {
        case SearchListingType.transport:
          actualTransport += l.priceUsd * travelers;
        case SearchListingType.hotel:
          actualHotel += l.priceUsd * days;
        case SearchListingType.activity:
          actualActivity += l.priceUsd * travelers;
      }
    }

    return TripBudgetBreakdown(
      totalBudget: totalBudgetUsd,
      transportCost: actualTransport > 0 ? actualTransport : transportEst,
      hotelCost: actualHotel > 0 ? actualHotel : hotelEst,
      activitiesCost: actualActivity > 0 ? actualActivity : activitiesEst,
      foodEstimate: foodEst,
      contingency: contingency,
    );
  }

  static List<DealInfo> detectDeals(List<TravelListing> listings) {
    final deals = <DealInfo>[];
    for (final type in SearchListingType.values) {
      final group = listings.where((l) => l.type == type).toList();
      if (group.isEmpty) continue;
      final avg = group.fold(0.0, (s, l) => s + l.priceUsd) / group.length;
      final cheapest = group.reduce((a, b) => a.priceUsd < b.priceUsd ? a : b);
      final savings = avg - cheapest.priceUsd;
      final pct = avg > 0 ? (savings / avg) * 100 : 0.0;
      if (pct >= 15) {
        deals.add(
          DealInfo(
            title:
                'Best ${type.name[0].toUpperCase()}${type.name.substring(1)} Value',
            description:
                '${cheapest.title} — \$${cheapest.priceUsd.toStringAsFixed(0)}',
            savingsUsd: savings,
            savingsPercentage: pct,
            type: type.name,
            daysUntilExpiry: 5,
          ),
        );
      }
    }
    return deals;
  }

  static List<String> recommendations(TripBudgetBreakdown b) {
    final tips = <String>[];
    if (b.remaining < 0) {
      tips.add(
        'Over budget by \$${(-b.remaining).toStringAsFixed(0)}. Try scenic public trains and homestays.',
      );
    } else if (b.remaining < b.totalBudget * 0.08) {
      tips.add(
        'Tight buffer remaining — pre-book Kandy→Ella train tickets early.',
      );
    } else {
      tips.add(
        'Healthy balance! You have \$${b.remaining.toStringAsFixed(0)} for shopping & local dining.',
      );
    }
    if (b.hotelCost > b.totalBudget * 0.42) {
      tips.add(
        'Accommodation exceeds 42% of budget. Eco-cabanas can save ~25%.',
      );
    }
    tips.add(
      'Tip: Local rice & curry meals cost \$2–\$4 while offering authentic flavor.',
    );
    return tips;
  }
}
