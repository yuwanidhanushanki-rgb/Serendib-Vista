import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serendib_vista/core/localization/app_strings.dart';
import 'package:serendib_vista/core/utils/validators.dart';
import 'package:serendib_vista/data/sri_lanka_seed_data.dart';
import 'package:serendib_vista/models/destination.dart';
import 'package:serendib_vista/services/ai_planner_service.dart';
import 'package:serendib_vista/services/budget_optimizer.dart';
import 'package:serendib_vista/services/currency_service.dart';
import 'package:serendib_vista/services/visa_checklist_service.dart';
import 'package:serendib_vista/core/widgets/serendib_logo.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Seed Data & Assets', () {
    test('contains at least 15 unique Sri Lanka destination images', () {
      final assets = {
        SriLankaSeedData.heroImageAsset,
        ...SriLankaSeedData.destinations.map((d) => d.imageAsset),
      };
      expect(assets.length, greaterThanOrEqualTo(15));
    });

    test('every destination image asset is bundled and loadable', () async {
      final assets = {
        SriLankaSeedData.heroImageAsset,
        ...SriLankaSeedData.destinations.map((d) => d.imageAsset),
      };
      for (final asset in assets) {
        await rootBundle.load(asset);
      }
    });

    test('every destination has English, Sinhala, and Tamil names', () {
      for (final d in SriLankaSeedData.destinations) {
        expect(d.name.en.trim(), isNotEmpty);
        expect(d.name.si.trim(), isNotEmpty);
        expect(d.name.ta.trim(), isNotEmpty);
      }
    });
  });

  group('Trilingual AppStrings', () {
    test('switches cleanly between en, si, and ta', () {
      expect(const AppStrings('en').navExplore, 'Explore');
      expect(const AppStrings('si').navExplore, 'ගවේෂණය');
      expect(const AppStrings('ta').navExplore, 'ஆராய்க');
      expect(const AppStrings('si').voiceFallbackNotice, contains('සිංහල'));
      expect(const AppStrings('ta').aiInputHint, contains('எல்ல'));
    });
  });

  group('Validators (Tripline)', () {
    test('strongPasswordValidator enforces rules', () {
      expect(strongPasswordValidator(''), isNotNull);
      expect(strongPasswordValidator('short1A'), isNotNull);
      expect(strongPasswordValidator('lowercase1'), isNotNull);
      expect(strongPasswordValidator('NoDigitsHere'), isNotNull);
      expect(strongPasswordValidator('Lanka2026'), isNull);
    });

    test('emailValidator checks format', () {
      expect(emailValidator('bad-email'), isNotNull);
      expect(emailValidator('traveler@serendib.lk'), isNull);
    });
  });

  group('Budget Optimizer & Deals (TripPilot)', () {
    test('optimizes budget across categories accurately', () {
      final b = BudgetOptimizer.optimize(
        totalBudgetUsd: 1000,
        days: 5,
        travelers: 2,
      );
      expect(b.totalAllocated, closeTo(1000, 0.01));
      expect(b.remaining, closeTo(0, 0.01));
    });

    test('detects deals from Sri Lanka listings', () {
      final deals = BudgetOptimizer.detectDeals(SriLankaSeedData.listings);
      expect(deals, isNotEmpty);
      expect(
        deals.any((d) => d.type == SearchListingType.transport.name),
        isTrue,
      );
    });
  });

  group('AI Planner, ETA & Offline Currency', () {
    test('generates a multi-day Sri Lanka blueprint trip', () {
      final trip = AiPlannerService.generateBlueprintTrip(
        style: 'Budget',
        days: 5,
        travelers: 2,
      );
      expect(trip.itinerary.length, 5);
      expect(trip.budgetUsd, greaterThan(0));
      expect(trip.pendingSync, isTrue);
    });

    test(
      'assistant quick prompts and replies follow the selected language',
      () {
        expect(
          AiPlannerService.quickPromptsFor('si').first,
          contains('සංචාරයක්'),
        );
        expect(
          AiPlannerService.answerQuestion('train', 'ta'),
          contains('கண்டி'),
        );
      },
    );

    test('checks Sri Lanka domestic vs foreign ETA rules', () {
      expect(
        VisaChecklistService.checkRequirement('Sri Lanka'),
        contains('NIC'),
      );
      expect(
        VisaChecklistService.checkRequirement('United Kingdom'),
        contains('ETA'),
      );
    });

    test(
      'offline currency conversion converts USD to LKR accurately',
      () async {
        final res = await CurrencyService.convert(10, 'USD', 'LKR');
        expect(res.converted, greaterThan(2500));
        expect(res.isLive, isFalse);
      },
    );
  });

  testWidgets('SerendibLogo renders custom crest with wordmark', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(child: SerendibLogo(size: 64, showWordmark: true)),
        ),
      ),
    );
    expect(find.text('Serendib Vista'), findsOneWidget);
  });
}
