import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/utils/validators.dart';
import '../core/widgets/common_widgets.dart';
import '../models/trip.dart';
import '../providers/app_state_provider.dart';
import 'ai_assistant_screen.dart';
import 'trip_detail_screen.dart';

class TripPlannerScreen extends StatelessWidget {
  const TripPlannerScreen({super.key});

  Future<void> _showTripDialog(
    BuildContext context, {
    TripModel? existing,
  }) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _TripFormDialog(existing: existing),
    );
  }

  void _showQrDialog(BuildContext context, TripModel trip) {
    final s = AppStrings.of(context);
    final payload = jsonEncode({
      'app': 'SerendibVista',
      'title': trip.title,
      'days': trip.numberOfDays,
      'budgetUsd': trip.budgetUsd,
      'stops': trip.destinationIds,
    });

    showDialog<void>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: Text(s.qrExport),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: QrImageView(
                    data: payload,
                    size: 190,
                    backgroundColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  trip.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${trip.numberOfDays} days • ${trip.destinationIds.length} stops • \$${trip.budgetUsd.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
            actions: [
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(s.close),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final app = context.watch<AppStateProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(s.myTrips),
        actions: [
          IconButton(
            tooltip: s.toolAiPlanner,
            icon: const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.saffron,
            ),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AiAssistantScreen()),
                ),
          ),
          const LanguageSwitchChip(),
          const SizedBox(width: 10),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.emerald,
        foregroundColor: Colors.white,
        onPressed: () => _showTripDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(s.newTrip),
      ),
      body:
          app.trips.isEmpty
              ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.luggage_outlined,
                        size: 64,
                        color: AppColors.emerald,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        s.myTrips,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(s.noResults, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed:
                            () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const AiAssistantScreen(),
                              ),
                            ),
                        icon: const Icon(Icons.auto_awesome_rounded),
                        label: Text(s.toolAiPlanner),
                      ),
                    ],
                  ),
                ),
              )
              : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                itemCount: app.trips.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final t = app.trips[i];
                  final pct =
                      t.budgetUsd > 0
                          ? (t.totalSpentUsd / t.budgetUsd).clamp(0.0, 1.0)
                          : 0.0;
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => TripDetailScreen(tripId: t.id),
                            ),
                          ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 135,
                            width: double.infinity,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  t.coverAsset,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (_, _, _) =>
                                          Container(color: AppColors.emerald),
                                ),
                                const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        Colors.black87,
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color:
                                          t.pendingSync
                                              ? AppColors.warning
                                              : AppColors.success,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Text(
                                      t.pendingSync
                                          ? 'LOCAL PENDING'
                                          : 'SYNCED',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 14,
                                  right: 14,
                                  bottom: 12,
                                  child: Text(
                                    t.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 19,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${t.numberOfDays} days • ${t.travelers} travelers • ${t.itinerary.length} activities • ${t.journal.length} notes',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                LinearProgressIndicator(
                                  value: pct,
                                  minHeight: 7,
                                  borderRadius: BorderRadius.circular(8),
                                  color:
                                      pct > 0.9
                                          ? AppColors.error
                                          : AppColors.emerald,
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text(
                                      'Spent \$${t.totalSpentUsd.toStringAsFixed(0)} / \$${t.budgetUsd.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const Spacer(),
                                    IconButton(
                                      tooltip: s.qrExport,
                                      icon: const Icon(
                                        Icons.qr_code_2_rounded,
                                        size: 20,
                                      ),
                                      onPressed:
                                          () => _showQrDialog(context, t),
                                    ),
                                    IconButton(
                                      tooltip: s.editTrip,
                                      icon: const Icon(
                                        Icons.edit_outlined,
                                        size: 20,
                                      ),
                                      onPressed:
                                          () => _showTripDialog(
                                            context,
                                            existing: t,
                                          ),
                                    ),
                                    IconButton(
                                      tooltip: s.deleteTrip,
                                      icon: const Icon(
                                        Icons.delete_outline_rounded,
                                        size: 20,
                                        color: AppColors.error,
                                      ),
                                      onPressed: () => app.deleteTrip(t.id),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
    );
  }
}

class _TripFormDialog extends StatefulWidget {
  final TripModel? existing;
  const _TripFormDialog({this.existing});

  @override
  State<_TripFormDialog> createState() => _TripFormDialogState();
}

class _TripFormDialogState extends State<_TripFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _budgetCtrl;
  late final TextEditingController _travelersCtrl;
  late int _days;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _descCtrl = TextEditingController(text: e?.description ?? '');
    _budgetCtrl = TextEditingController(
      text: (e?.budgetUsd ?? 500).toStringAsFixed(0),
    );
    _travelersCtrl = TextEditingController(
      text: (e?.travelers ?? 2).toString(),
    );
    _days = (e?.numberOfDays ?? 5).clamp(1, 21);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _budgetCtrl.dispose();
    _travelersCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final existing = widget.existing;

    return AlertDialog(
      title: Text(existing == null ? s.newTrip : s.editTrip),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Trip Title'),
                validator: (v) => requiredFieldValidator(v, 'Trip title'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Notes / Description',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _budgetCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Budget (USD)',
                      ),
                      validator: (v) => positiveNumberValidator(v, 'Budget'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: _travelersCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Travelers'),
                      validator: (v) => positiveNumberValidator(v, 'Travelers'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    '${s.daysLabel}: ',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Expanded(
                    child: Slider(
                      value: _days.toDouble(),
                      min: 1,
                      max: 21,
                      divisions: 20,
                      label: '$_days days',
                      onChanged: (v) => setState(() => _days = v.toInt()),
                    ),
                  ),
                  Text(
                    '${_days}d',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            final app = context.read<AppStateProvider>();
            final budget = double.tryParse(_budgetCtrl.text.trim()) ?? 500;
            final travelers = (int.tryParse(_travelersCtrl.text.trim()) ?? 2)
                .clamp(1, 50);

            if (existing == null) {
              await app.createTrip(
                title: _titleCtrl.text.trim(),
                description: _descCtrl.text.trim(),
                startDate: DateTime.now().add(const Duration(days: 7)),
                endDate: DateTime.now().add(Duration(days: 7 + _days - 1)),
                travelers: travelers,
                budgetUsd: budget,
              );
            } else {
              final clampedItinerary =
                  existing.itinerary
                      .map(
                        (item) =>
                            item.dayNumber > _days
                                ? ItineraryItem(
                                  id: item.id,
                                  dayNumber: _days,
                                  title: item.title,
                                  location: item.location,
                                  category: item.category,
                                  timeSlot: item.timeSlot,
                                  notes: item.notes,
                                  isDone: item.isDone,
                                )
                                : item,
                      )
                      .toList();

              await app.updateTrip(
                existing.copyWith(
                  title: _titleCtrl.text.trim(),
                  description: _descCtrl.text.trim(),
                  endDate: existing.startDate.add(Duration(days: _days - 1)),
                  travelers: travelers,
                  budgetUsd: budget,
                  itinerary: clampedItinerary,
                ),
              );
            }
            if (!mounted) return;
            Navigator.pop(this.context);
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}
