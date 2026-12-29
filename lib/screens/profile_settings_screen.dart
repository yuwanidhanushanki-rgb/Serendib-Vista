import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/utils/validators.dart';
import '../core/widgets/custom_charts.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/theme_provider.dart';
import '../services/visa_checklist_service.dart';
import 'auth_screen.dart';

class ProfileSettingsScreen extends StatefulWidget {
  final int initialTab;
  const ProfileSettingsScreen({super.key, this.initialTab = 0});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  String _passportOrigin = 'United Kingdom';

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final app = context.watch<AppStateProvider>();
    final theme = context.watch<ThemeProvider>();
    final locale = context.watch<LocaleProvider>();

    final statsData = <String, double>{
      'Trips': app.trips.length.toDouble(),
      'Saved': app.favorites.length.toDouble(),
      'Audio': app.downloadedAudioIds.length.toDouble(),
      'Reviews': app.reviews.length.toDouble(),
      'Alerts': app.reminders.length.toDouble(),
    };

    return DefaultTabController(
      length: 3,
      initialIndex: widget.initialTab,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.navProfile),
          bottom: TabBar(
            tabs: [
              Tab(text: s.settings),
              Tab(text: s.toolVisa),
              Tab(text: s.toolStats),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: ListTile(
                    leading: const CircleAvatar(
                      radius: 26,
                      backgroundColor: AppColors.emerald,
                      child: Icon(Icons.person_rounded, color: Colors.white),
                    ),
                    title: Text(
                      app.userName,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(app.userEmail),
                    trailing: TextButton(
                      onPressed: () async {
                        await app.signOut();
                        if (!context.mounted) return;
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const AuthScreen()),
                          (_) => false,
                        );
                      },
                      child: Text(
                        s.signOut,
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(
                          Icons.translate_rounded,
                          color: AppColors.saffron,
                        ),
                        title: Text(s.language),
                        trailing: SegmentedButton<String>(
                          segments: const [
                            ButtonSegment(value: 'en', label: Text('EN')),
                            ButtonSegment(value: 'si', label: Text('සිං')),
                            ButtonSegment(value: 'ta', label: Text('தமி')),
                          ],
                          selected: {locale.langCode},
                          onSelectionChanged:
                              (sel) => locale.setLocale(sel.first),
                        ),
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        secondary: const Icon(
                          Icons.dark_mode_rounded,
                          color: AppColors.ocean,
                        ),
                        title: Text(s.darkMode),
                        value: theme.isDark,
                        onChanged: theme.setDark,
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        secondary: const Icon(
                          Icons.cloud_off_rounded,
                          color: AppColors.warning,
                        ),
                        title: Text(s.simulateOffline),
                        subtitle: Text(s.simulateOfflineSub),
                        value: app.simulateOffline,
                        onChanged: (_) => app.toggleSimulateOffline(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.toolReminders,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextButton.icon(
                      onPressed:
                          () => showDialog<void>(
                            context: context,
                            builder: (_) => const _ReminderDialog(),
                          ),
                      icon: const Icon(Icons.add_alert_rounded, size: 18),
                      label: Text(s.add),
                    ),
                  ],
                ),
                ...app.reminders.map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Card(
                      child: CheckboxListTile(
                        value: r.isCompleted,
                        onChanged: (_) => app.toggleReminder(r.id),
                        title: Text(
                          r.title,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            decoration:
                                r.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                          ),
                        ),
                        subtitle: Text('${r.destinationName} • ${r.note}'),
                        secondary: IconButton(
                          tooltip: s.delete,
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                          ),
                          onPressed: () => app.deleteReminder(r.id),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.etaTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          initialValue: _passportOrigin,
                          decoration: InputDecoration(
                            labelText: s.passportOrigin,
                          ),
                          items:
                              VisaChecklistService.supportedOrigins
                                  .map(
                                    (c) => DropdownMenuItem(
                                      value: c,
                                      child: Text(c),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (v) => setState(
                                () => _passportOrigin = v ?? 'United Kingdom',
                              ),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.emerald.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.info_outline_rounded,
                                color: AppColors.emerald,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  VisaChecklistService.checkRequirement(
                                    _passportOrigin,
                                  ),
                                  style: const TextStyle(
                                    height: 1.4,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.packingListTitle,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...VisaChecklistService.generatePackingList(const [
                          'Heritage',
                          'Hill Country',
                          'Beach',
                          'Wildlife',
                        ]).map(
                          (item) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.check_circle_outline_rounded,
                                  size: 18,
                                  color: AppColors.emerald,
                                ),
                                const SizedBox(width: 8),
                                Expanded(child: Text(item)),
                              ],
                            ),
                          ),
                        ),
                      ],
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.activityOverview,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        StatsBarChart(data: statsData),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.syncLogTitle,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: app.isSyncing ? null : () => app.syncNow(),
                      icon: const Icon(Icons.sync_rounded, size: 16),
                      label: Text(s.syncNow),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ...app.syncLogs.map(
                  (log) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Card(
                      child: ListTile(
                        dense: true,
                        leading: Chip(
                          label: Text(
                            log.level,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        title: Text(
                          log.message,
                          style: const TextStyle(fontSize: 12),
                        ),
                        subtitle: Text(
                          '${log.timestamp.hour.toString().padLeft(2, '0')}:${log.timestamp.minute.toString().padLeft(2, '0')}:${log.timestamp.second.toString().padLeft(2, '0')}',
                          style: const TextStyle(fontSize: 10),
                        ),
                      ),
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

class _ReminderDialog extends StatefulWidget {
  const _ReminderDialog();

  @override
  State<_ReminderDialog> createState() => _ReminderDialogState();
}

class _ReminderDialogState extends State<_ReminderDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _destCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _destCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.addReminder),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(labelText: s.reminderField),
              validator: (v) => requiredFieldValidator(v, s.reminderField),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _destCtrl,
              decoration: InputDecoration(labelText: s.destinationLabel),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _noteCtrl,
              decoration: InputDecoration(labelText: s.noteLabel),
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
          onPressed: () async {
            if (!_formKey.currentState!.validate()) return;
            await context.read<AppStateProvider>().addReminder(
              title: _titleCtrl.text.trim(),
              destinationName:
                  _destCtrl.text.trim().isEmpty
                      ? 'Sri Lanka'
                      : _destCtrl.text.trim(),
              scheduledAt: DateTime.now().add(const Duration(days: 1)),
              note: _noteCtrl.text.trim(),
            );
            if (!mounted) return;
            Navigator.pop(this.context);
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}
