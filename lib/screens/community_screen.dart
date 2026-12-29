import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/utils/validators.dart';
import '../core/widgets/common_widgets.dart';
import '../models/community.dart';
import '../providers/app_state_provider.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final app = context.watch<AppStateProvider>();

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(s.navCommunity),
          actions: const [LanguageSwitchChip(), SizedBox(width: 12)],
          bottom: TabBar(
            tabs: [
              Tab(text: s.tabBuddies),
              Tab(text: s.tabAskLocals),
              Tab(text: s.tabGems),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ElevatedButton.icon(
                  onPressed:
                      () => showDialog<void>(
                        context: context,
                        builder: (_) => const _BuddyDialog(),
                      ),
                  icon: const Icon(Icons.person_add_alt_1_rounded),
                  label: Text(s.findBuddy),
                ),
                const SizedBox(height: 12),
                ...app.buddies.map(
                  (b) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.ocean.withValues(
                            alpha: 0.16,
                          ),
                          child: Text(
                            b.name.isNotEmpty ? b.name[0].toUpperCase() : 'B',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.ocean,
                            ),
                          ),
                        ),
                        title: Text(
                          '${b.name} • ${b.country}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '📍 ${b.destination} (${b.dates})\n${b.contactNote}',
                        ),
                        isThreeLine: true,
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
                  onPressed:
                      () => showDialog<void>(
                        context: context,
                        builder: (_) => const _AskQuestionDialog(),
                      ),
                  icon: const Icon(Icons.help_outline_rounded),
                  label: Text(s.askQuestion),
                ),
                const SizedBox(height: 12),
                ...app.questions.map(
                  (q) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Chip(
                                  label: Text(
                                    q.locationTag,
                                    style: const TextStyle(fontSize: 11),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  q.author,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.question,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Divider(height: 18),
                            ...q.answers.map(
                              (a) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(
                                  '• $a',
                                  style: const TextStyle(fontSize: 13),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed:
                                    () => showDialog<void>(
                                      context: context,
                                      builder:
                                          (_) =>
                                              _AnswerDialog(questionId: q.id),
                                    ),
                                child: Text(s.reply),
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
                  onPressed:
                      () => showDialog<void>(
                        context: context,
                        builder: (_) => const _HiddenGemDialog(),
                      ),
                  icon: const Icon(Icons.diamond_outlined),
                  label: Text(s.submitGem),
                ),
                const SizedBox(height: 12),
                ...app.hiddenGems.map(
                  (g) => Padding(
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
                                    g.title,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Chip(
                                  label: Text(
                                    g.status.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  backgroundColor:
                                      g.status == 'approved'
                                          ? AppColors.success.withValues(
                                            alpha: 0.16,
                                          )
                                          : g.status == 'rejected'
                                          ? AppColors.error.withValues(
                                            alpha: 0.16,
                                          )
                                          : AppColors.warning.withValues(
                                            alpha: 0.18,
                                          ),
                                ),
                              ],
                            ),
                            Text(
                              '📍 ${g.district} • by ${g.submittedBy}',
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(height: 6),
                            Text(g.description),
                            if (g.status == 'pending') ...[
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed:
                                        () => app.moderateGem(g.id, 'rejected'),
                                    child: const Text(
                                      'Reject',
                                      style: TextStyle(color: AppColors.error),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  ElevatedButton(
                                    onPressed:
                                        () => app.moderateGem(g.id, 'approved'),
                                    child: const Text('Approve (Mod)'),
                                  ),
                                ],
                              ),
                            ],
                          ],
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

class _BuddyDialog extends StatefulWidget {
  const _BuddyDialog();

  @override
  State<_BuddyDialog> createState() => _BuddyDialogState();
}

class _BuddyDialogState extends State<_BuddyDialog> {
  final _formKey = GlobalKey<FormState>();
  final _destCtrl = TextEditingController();
  final _datesCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _destCtrl.dispose();
    _datesCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.findBuddy),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _destCtrl,
              decoration: InputDecoration(labelText: s.destinationLabel),
              validator: (v) => requiredFieldValidator(v, s.destinationLabel),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _datesCtrl,
              decoration: InputDecoration(labelText: s.datesHint),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _noteCtrl,
              maxLines: 2,
              decoration: InputDecoration(labelText: s.planContactNote),
              validator: (v) => requiredFieldValidator(v, s.planContactNote),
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
            final app = context.read<AppStateProvider>();
            await app.addBuddyPost(
              TripBuddyPost(
                id: const Uuid().v4(),
                name: app.userName,
                country: 'Sri Lanka',
                destination: _destCtrl.text.trim(),
                dates:
                    _datesCtrl.text.trim().isEmpty
                        ? 'Flexible'
                        : _datesCtrl.text.trim(),
                style: 'Flexible',
                contactNote: _noteCtrl.text.trim(),
              ),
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

class _AskQuestionDialog extends StatefulWidget {
  const _AskQuestionDialog();

  @override
  State<_AskQuestionDialog> createState() => _AskQuestionDialogState();
}

class _AskQuestionDialogState extends State<_AskQuestionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _qCtrl = TextEditingController();
  final _locCtrl = TextEditingController();

  @override
  void dispose() {
    _qCtrl.dispose();
    _locCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.askQuestion),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _locCtrl,
              decoration: InputDecoration(labelText: s.locationTag),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _qCtrl,
              maxLines: 3,
              decoration: InputDecoration(labelText: s.yourQuestion),
              validator: (v) => requiredFieldValidator(v, s.yourQuestion),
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
            await context.read<AppStateProvider>().addQuestion(
              _qCtrl.text.trim(),
              _locCtrl.text.trim(),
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

class _AnswerDialog extends StatefulWidget {
  final String questionId;
  const _AnswerDialog({required this.questionId});

  @override
  State<_AnswerDialog> createState() => _AnswerDialogState();
}

class _AnswerDialogState extends State<_AnswerDialog> {
  final _formKey = GlobalKey<FormState>();
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.addAnswer),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _ctrl,
          maxLines: 2,
          decoration: InputDecoration(hintText: s.shareLocalTip),
          validator: (v) => requiredFieldValidator(v, s.reply),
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
            await context.read<AppStateProvider>().answerQuestion(
              widget.questionId,
              _ctrl.text.trim(),
            );
            if (!mounted) return;
            Navigator.pop(this.context);
          },
          child: Text(s.reply),
        ),
      ],
    );
  }
}

class _HiddenGemDialog extends StatefulWidget {
  const _HiddenGemDialog();

  @override
  State<_HiddenGemDialog> createState() => _HiddenGemDialogState();
}

class _HiddenGemDialogState extends State<_HiddenGemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _distCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _distCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.submitGem),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _titleCtrl,
              decoration: InputDecoration(labelText: s.spotName),
              validator: (v) => requiredFieldValidator(v, s.spotName),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _distCtrl,
              decoration: InputDecoration(labelText: s.district),
              validator: (v) => requiredFieldValidator(v, s.district),
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: InputDecoration(labelText: s.whyVisit),
              validator: (v) => requiredFieldValidator(v, s.descriptionLabel),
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
            final messenger = ScaffoldMessenger.of(context);
            await context.read<AppStateProvider>().submitHiddenGem(
              title: _titleCtrl.text.trim(),
              district: _distCtrl.text.trim(),
              description: _descCtrl.text.trim(),
            );
            if (!mounted) return;
            Navigator.pop(this.context);
            messenger.showSnackBar(
              SnackBar(content: Text(s.submittedModeration)),
            );
          },
          child: Text(s.save),
        ),
      ],
    );
  }
}
