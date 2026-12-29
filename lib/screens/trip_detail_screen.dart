import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/utils/validators.dart';
import '../core/widgets/custom_charts.dart';
import '../data/sri_lanka_seed_data.dart';
import '../models/trip.dart';
import '../providers/app_state_provider.dart';
import '../services/visa_checklist_service.dart';

class TripDetailScreen extends StatefulWidget {
  final String tripId;
  const TripDetailScreen({super.key, required this.tripId});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  static const _uuid = Uuid();

  Future<void> _openItineraryDialog(
    TripModel trip, {
    ItineraryItem? existing,
  }) async {
    final result = await showDialog<ItineraryItem>(
      context: context,
      builder:
          (_) =>
              _ItineraryDialog(tripDays: trip.numberOfDays, existing: existing),
    );
    if (result == null || !mounted) return;
    final app = context.read<AppStateProvider>();
    final updated =
        existing == null
            ? [...trip.itinerary, result]
            : trip.itinerary
                .map((x) => x.id == existing.id ? result : x)
                .toList();
    await app.updateTrip(trip.copyWith(itinerary: updated));
  }

  Future<void> _openExpenseDialog(
    TripModel trip, {
    ExpenseEntry? existing,
  }) async {
    final result = await showDialog<ExpenseEntry>(
      context: context,
      builder: (_) => _ExpenseDialog(existing: existing),
    );
    if (result == null || !mounted) return;
    final app = context.read<AppStateProvider>();
    final updated =
        existing == null
            ? [result, ...trip.expenses]
            : trip.expenses
                .map((x) => x.id == existing.id ? result : x)
                .toList();
    await app.updateTrip(trip.copyWith(expenses: updated));
  }

  Future<void> _openJournalDialog(
    TripModel trip, {
    JournalEntry? existing,
  }) async {
    final result = await showDialog<JournalEntry>(
      context: context,
      builder: (_) => _JournalDialog(existing: existing),
    );
    if (result == null || !mounted) return;
    final app = context.read<AppStateProvider>();
    final updated =
        existing == null
            ? [result, ...trip.journal]
            : trip.journal
                .map((x) => x.id == existing.id ? result : x)
                .toList();
    await app.updateTrip(trip.copyWith(journal: updated));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final app = context.watch<AppStateProvider>();
    final trip = app.trips.where((t) => t.id == widget.tripId).firstOrNull;
    if (trip == null) {
      return Scaffold(
        appBar: AppBar(title: Text(s.navTrips)),
        body: Center(child: Text(s.noResults)),
      );
    }

    final categories =
        trip.destinationIds
            .map((id) => SriLankaSeedData.findById(id)?.category)
            .whereType<String>()
            .toList();
    final packingList = VisaChecklistService.generatePackingList(categories);

    final byCategory = <String, double>{};
    for (final e in trip.expenses) {
      byCategory[e.category] = (byCategory[e.category] ?? 0) + e.amountUsd;
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(trip.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          bottom: TabBar(
            tabs: [
              Tab(text: s.itinerary),
              Tab(text: s.expenses),
              Tab(text: s.journal),
              Tab(text: s.packing),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ElevatedButton.icon(
                  onPressed: () => _openItineraryDialog(trip),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(s.addActivity),
                ),
                const SizedBox(height: 12),
                ...trip.itinerary.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: CheckboxListTile(
                        value: item.isDone,
                        onChanged: (v) async {
                          final updated =
                              trip.itinerary
                                  .map(
                                    (x) =>
                                        x.id == item.id
                                            ? x.copyWith(isDone: v ?? false)
                                            : x,
                                  )
                                  .toList();
                          await app.updateTrip(
                            trip.copyWith(itinerary: updated),
                          );
                        },
                        title: Text(
                          '${s.dayLabel(item.dayNumber)}: ${item.title}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration:
                                item.isDone ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(
                          '${item.timeSlot} • ${item.location ?? 'Sri Lanka'}\n${item.notes}',
                          style: const TextStyle(fontSize: 12),
                        ),
                        secondary: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: s.edit,
                              icon: const Icon(Icons.edit_outlined, size: 19),
                              onPressed:
                                  () => _openItineraryDialog(
                                    trip,
                                    existing: item,
                                  ),
                            ),
                            IconButton(
                              tooltip: s.delete,
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 19,
                              ),
                              onPressed:
                                  () => app.updateTrip(
                                    trip.copyWith(
                                      itinerary:
                                          trip.itinerary
                                              .where((x) => x.id != item.id)
                                              .toList(),
                                    ),
                                  ),
                            ),
                          ],
                        ),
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
                    padding: const EdgeInsets.all(16),
                    child: BudgetDonutChart(
                      segments:
                          byCategory.isEmpty
                              ? {'Remaining': trip.budgetUsd}
                              : byCategory,
                      centerValue: '\$${trip.totalSpentUsd.toStringAsFixed(0)}',
                      centerLabel: 'of \$${trip.budgetUsd.toStringAsFixed(0)}',
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => _openExpenseDialog(trip),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(s.logExpense),
                ),
                const SizedBox(height: 12),
                ...trip.expenses.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.saffron.withValues(
                            alpha: 0.16,
                          ),
                          child: const Icon(
                            Icons.receipt_long_rounded,
                            color: AppColors.saffron,
                          ),
                        ),
                        title: Text(
                          e.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '${e.category} • ~LKR ${(e.amountUsd * 298.5).toStringAsFixed(0)}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '\$${e.amountUsd.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            IconButton(
                              tooltip: s.edit,
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              onPressed:
                                  () => _openExpenseDialog(trip, existing: e),
                            ),
                            IconButton(
                              tooltip: s.delete,
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 18,
                              ),
                              onPressed:
                                  () => app.updateTrip(
                                    trip.copyWith(
                                      expenses:
                                          trip.expenses
                                              .where((x) => x.id != e.id)
                                              .toList(),
                                    ),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ElevatedButton.icon(
                  onPressed: () => _openJournalDialog(trip),
                  icon: const Icon(Icons.edit_note_rounded),
                  label: Text(s.addJournal),
                ),
                const SizedBox(height: 12),
                ...trip.journal.map(
                  (j) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    j.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  tooltip: s.edit,
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    size: 18,
                                  ),
                                  onPressed:
                                      () =>
                                          _openJournalDialog(trip, existing: j),
                                ),
                                IconButton(
                                  tooltip: s.delete,
                                  icon: const Icon(
                                    Icons.delete_outline_rounded,
                                    size: 18,
                                  ),
                                  onPressed:
                                      () => app.updateTrip(
                                        trip.copyWith(
                                          journal:
                                              trip.journal
                                                  .where((x) => x.id != j.id)
                                                  .toList(),
                                        ),
                                      ),
                                ),
                              ],
                            ),
                            Text(
                              '📍 ${j.location}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.emerald,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(j.note, style: const TextStyle(height: 1.45)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: packingList.length,
              itemBuilder: (_, i) {
                final item = packingList[i];
                final checked = trip.checkedPackingItems.contains(item);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: CheckboxListTile(
                      value: checked,
                      title: Text(
                        item,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration:
                              checked ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      onChanged: (v) async {
                        final set = trip.checkedPackingItems.toSet();
                        if (v == true) {
                          set.add(item);
                        } else {
                          set.remove(item);
                        }
                        await app.updateTrip(
                          trip.copyWith(checkedPackingItems: set.toList()),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ItineraryDialog extends StatefulWidget {
  final int tripDays;
  final ItineraryItem? existing;
  const _ItineraryDialog({required this.tripDays, this.existing});

  @override
  State<_ItineraryDialog> createState() => _ItineraryDialogState();
}

class _ItineraryDialogState extends State<_ItineraryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _locCtrl;
  late final TextEditingController _notesCtrl;
  late int _day;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _locCtrl = TextEditingController(text: widget.existing?.location ?? '');
    _notesCtrl = TextEditingController(text: widget.existing?.notes ?? '');
    _day = (widget.existing?.dayNumber ?? 1).clamp(
      1,
      widget.tripDays.clamp(1, 30),
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(widget.existing == null ? s.addActivity : s.editActivity),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(labelText: s.activityTitle),
              validator: (v) => requiredFieldValidator(v, 'Title'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _locCtrl,
              decoration: InputDecoration(labelText: s.locationLabel),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _notesCtrl,
              decoration: InputDecoration(labelText: s.notesLabel),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<int>(
              initialValue: _day,
              decoration: InputDecoration(labelText: s.daysLabel),
              items: List.generate(
                widget.tripDays.clamp(1, 30),
                (i) => DropdownMenuItem(
                  value: i + 1,
                  child: Text(s.dayLabel(i + 1)),
                ),
              ),
              onChanged: (v) => setState(() => _day = v ?? 1),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              ItineraryItem(
                id: widget.existing?.id ?? _TripDetailScreenState._uuid.v4(),
                dayNumber: _day,
                title: _titleCtrl.text.trim(),
                location: _locCtrl.text.trim(),
                notes: _notesCtrl.text.trim(),
                isDone: widget.existing?.isDone ?? false,
                timeSlot: widget.existing?.timeSlot ?? '09:00 AM',
                category: widget.existing?.category ?? 'activity',
              ),
            );
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}

class _ExpenseDialog extends StatefulWidget {
  final ExpenseEntry? existing;
  const _ExpenseDialog({this.existing});

  @override
  State<_ExpenseDialog> createState() => _ExpenseDialogState();
}

class _ExpenseDialogState extends State<_ExpenseDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _amountCtrl;
  late String _category;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _amountCtrl = TextEditingController(
      text:
          widget.existing != null
              ? widget.existing!.amountUsd.toStringAsFixed(2)
              : '',
    );
    _category = widget.existing?.category ?? 'Food';
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(widget.existing == null ? s.logExpense : s.editExpense),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(labelText: s.descriptionLabel),
              validator: (v) => requiredFieldValidator(v, 'Description'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(labelText: '${s.amountLabel} (USD)'),
              validator: (v) => positiveNumberValidator(v, s.amountLabel),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: InputDecoration(labelText: s.categoryLabelText),
              items:
                  const ['Food', 'Transport', 'Lodging', 'Activities', 'Other']
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(s.categoryLabel(c)),
                        ),
                      )
                      .toList(),
              onChanged: (v) => setState(() => _category = v ?? 'Food'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              ExpenseEntry(
                id: widget.existing?.id ?? _TripDetailScreenState._uuid.v4(),
                title: _titleCtrl.text.trim(),
                category: _category,
                amountUsd: double.parse(_amountCtrl.text.trim()),
                date: widget.existing?.date ?? DateTime.now(),
              ),
            );
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}

class _JournalDialog extends StatefulWidget {
  final JournalEntry? existing;
  const _JournalDialog({this.existing});

  @override
  State<_JournalDialog> createState() => _JournalDialogState();
}

class _JournalDialogState extends State<_JournalDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _locCtrl;
  late final TextEditingController _noteCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _locCtrl = TextEditingController(text: widget.existing?.location ?? '');
    _noteCtrl = TextEditingController(text: widget.existing?.note ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(widget.existing == null ? s.addJournal : s.editJournal),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(labelText: s.memoryTitle),
              validator: (v) => requiredFieldValidator(v, 'Title'),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _locCtrl,
              decoration: InputDecoration(labelText: s.locationLabel),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _noteCtrl,
              maxLines: 3,
              decoration: InputDecoration(labelText: s.travelStory),
              validator: (v) => requiredFieldValidator(v, 'Story'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              JournalEntry(
                id: widget.existing?.id ?? _TripDetailScreenState._uuid.v4(),
                title: _titleCtrl.text.trim(),
                location:
                    _locCtrl.text.trim().isEmpty
                        ? 'Sri Lanka'
                        : _locCtrl.text.trim(),
                note: _noteCtrl.text.trim(),
                createdAt: widget.existing?.createdAt ?? DateTime.now(),
              ),
            );
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}
