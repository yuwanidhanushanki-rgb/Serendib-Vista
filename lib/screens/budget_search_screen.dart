import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/custom_charts.dart';
import '../models/destination.dart';
import '../providers/app_state_provider.dart';
import '../services/budget_optimizer.dart';
import '../services/currency_service.dart';

class BudgetSearchScreen extends StatefulWidget {
  final int initialTab;
  const BudgetSearchScreen({super.key, this.initialTab = 0});

  @override
  State<BudgetSearchScreen> createState() => _BudgetSearchScreenState();
}

class _BudgetSearchScreenState extends State<BudgetSearchScreen> {
  SearchListingType? _filterType;
  final Set<String> _pickedIds = {};

  double _budget = 650;
  int _days = 6;
  int _travelers = 2;

  final _amountCtrl = TextEditingController(text: '100');
  String _fromCur = 'USD';
  String _toCur = 'LKR';
  CurrencyResult? _convResult;
  bool _converting = false;

  @override
  void initState() {
    super.initState();
    _convert();
  }

  Future<void> _convert() async {
    final amt = double.tryParse(_amountCtrl.text.trim()) ?? 0;
    setState(() => _converting = true);
    final res = await CurrencyService.convert(amt, _fromCur, _toCur);
    if (!mounted) return;
    setState(() {
      _convResult = res;
      _converting = false;
    });
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final app = context.watch<AppStateProvider>();
    final deals = BudgetOptimizer.detectDeals(app.listings);
    final filteredListings =
        app.listings
            .where((l) => _filterType == null || l.type == _filterType)
            .toList();
    final selectedListings =
        app.listings.where((l) => _pickedIds.contains(l.id)).toList();
    final breakdown = BudgetOptimizer.optimize(
      totalBudgetUsd: _budget,
      days: _days,
      travelers: _travelers,
      selectedListings: selectedListings,
    );
    final tips = BudgetOptimizer.recommendations(breakdown);

    return DefaultTabController(
      length: 3,
      initialIndex: widget.initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.toolBudget),
          bottom: TabBar(
            tabs: [
              Tab(text: s.tabSearchDeals),
              Tab(text: s.tabOptimizer),
              Tab(text: s.tabRates),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (deals.isNotEmpty) ...[
                  Text(
                    s.dealsDetected,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 92,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: deals.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (_, i) {
                        final deal = deals[i];
                        return Container(
                          width: 240,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [AppColors.emerald, AppColors.ocean],
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${deal.title} • Save ${deal.savingsPercentage.toStringAsFixed(0)}%',
                                style: const TextStyle(
                                  color: AppColors.saffronLight,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                deal.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: Text(s.allCategories),
                      selected: _filterType == null,
                      onSelected: (_) => setState(() => _filterType = null),
                    ),
                    FilterChip(
                      label: Text(s.transport),
                      selected: _filterType == SearchListingType.transport,
                      onSelected:
                          (_) => setState(
                            () => _filterType = SearchListingType.transport,
                          ),
                    ),
                    FilterChip(
                      label: Text(s.hotels),
                      selected: _filterType == SearchListingType.hotel,
                      onSelected:
                          (_) => setState(
                            () => _filterType = SearchListingType.hotel,
                          ),
                    ),
                    FilterChip(
                      label: Text(s.activities),
                      selected: _filterType == SearchListingType.activity,
                      onSelected:
                          (_) => setState(
                            () => _filterType = SearchListingType.activity,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...filteredListings.map((l) {
                  final picked = _pickedIds.contains(l.id);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            l.imageAsset,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (_, _, _) => Container(
                                  width: 60,
                                  height: 60,
                                  color: AppColors.emerald,
                                ),
                          ),
                        ),
                        title: Text(
                          l.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          '${l.provider} • ${l.city} • ★ ${l.rating}',
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '\$${l.priceUsd.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            InkWell(
                              onTap:
                                  () => setState(() {
                                    if (picked) {
                                      _pickedIds.remove(l.id);
                                    } else {
                                      _pickedIds.add(l.id);
                                    }
                                  }),
                              child: Icon(
                                picked
                                    ? Icons.check_circle_rounded
                                    : Icons.add_circle_outline_rounded,
                                color: AppColors.emerald,
                                size: 22,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),

            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        BudgetDonutChart(
                          segments: {
                            'Stay': breakdown.hotelCost,
                            'Transport': breakdown.transportCost,
                            'Activities': breakdown.activitiesCost,
                            'Food': breakdown.foodEstimate,
                            'Reserve': breakdown.contingency,
                          },
                          centerValue:
                              '\$${breakdown.totalAllocated.toStringAsFixed(0)}',
                          centerLabel: 'of \$${_budget.toStringAsFixed(0)}',
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              '${s.totalBudget}: ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: Slider(
                                value: _budget,
                                min: 200,
                                max: 3000,
                                divisions: 28,
                                onChanged: (v) => setState(() => _budget = v),
                              ),
                            ),
                            Text(
                              '\$${_budget.toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              '${s.daysLabel}: ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: Slider(
                                value: _days.toDouble(),
                                min: 2,
                                max: 21,
                                divisions: 19,
                                onChanged:
                                    (v) => setState(() => _days = v.toInt()),
                              ),
                            ),
                            Text(
                              '${_days}d',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              '${s.travelers}: ',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Expanded(
                              child: Slider(
                                value: _travelers.toDouble(),
                                min: 1,
                                max: 8,
                                divisions: 7,
                                onChanged:
                                    (v) =>
                                        setState(() => _travelers = v.toInt()),
                              ),
                            ),
                            Text(
                              '$_travelers',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...tips.map(
                  (t) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.lightbulb_outline_rounded,
                          color: AppColors.saffron,
                        ),
                        title: Text(t, style: const TextStyle(fontSize: 13)),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _amountCtrl,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(labelText: s.amountLabel),
                          onChanged: (_) => _convert(),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _fromCur,
                                decoration: InputDecoration(
                                  labelText: s.fromLabel,
                                ),
                                items:
                                    CurrencyService.supportedCurrencies
                                        .map(
                                          (c) => DropdownMenuItem(
                                            value: c,
                                            child: Text(c),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (v) {
                                  setState(() => _fromCur = v ?? 'USD');
                                  _convert();
                                },
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  final tmp = _fromCur;
                                  _fromCur = _toCur;
                                  _toCur = tmp;
                                });
                                _convert();
                              },
                              icon: const Icon(Icons.swap_horiz_rounded),
                            ),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _toCur,
                                decoration: InputDecoration(
                                  labelText: s.toLabel,
                                ),
                                items:
                                    CurrencyService.supportedCurrencies
                                        .map(
                                          (c) => DropdownMenuItem(
                                            value: c,
                                            child: Text(c),
                                          ),
                                        )
                                        .toList(),
                                onChanged: (v) {
                                  setState(() => _toCur = v ?? 'LKR');
                                  _convert();
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: AppColors.emerald.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: [
                              if (_converting)
                                const CircularProgressIndicator()
                              else if (_convResult != null) ...[
                                Text(
                                  '${_convResult!.converted.toStringAsFixed(2)} $_toCur',
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.emerald,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '1 $_fromCur = ${_convResult!.rate.toStringAsFixed(3)} $_toCur • ${_convResult!.isLive ? 'Live API' : 'Offline Reference Rate'}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: _convert,
                          icon: const Icon(Icons.refresh_rounded),
                          label: Text(s.refreshRate),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
