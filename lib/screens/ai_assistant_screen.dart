import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';
import '../services/ai_planner_service.dart';
import 'trip_detail_screen.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final _msgCtrl = TextEditingController();
  late final List<({bool isUser, String text})> _messages;

  String _style = 'Budget';
  int _days = 5;
  int _travelers = 2;

  @override
  void initState() {
    super.initState();
    _messages = [
      (
        isUser: false,
        text: AppStrings(context.read<LocaleProvider>().langCode).aiIntro,
      ),
    ];
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  void _send(String prompt) {
    final text = prompt.trim();
    if (text.isEmpty) return;
    final lang = context.read<LocaleProvider>().langCode;
    final reply = AiPlannerService.answerQuestion(text, lang);
    setState(() {
      _messages.add((isUser: true, text: text));
      _messages.add((isUser: false, text: reply));
      _msgCtrl.clear();
    });
  }

  Future<void> _generateTrip() async {
    final app = context.read<AppStateProvider>();
    final trip = AiPlannerService.generateBlueprintTrip(
      style: _style,
      days: _days,
      travelers: _travelers,
    );
    await app.addExistingTrip(trip);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.of(context).tripSaved(trip.title))),
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TripDetailScreen(tripId: trip.id)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final lang = context.watch<LocaleProvider>().langCode;
    return Scaffold(
      appBar: AppBar(title: Text(s.toolAiPlanner)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: AppColors.saffron,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          s.aiBlueprintTitle,
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _style,
                            decoration: InputDecoration(
                              labelText: s.styleLabel,
                              isDense: true,
                            ),
                            items:
                                const [
                                      'Budget',
                                      'Heritage & Culture',
                                      'Beach & Relax',
                                      'Wildlife & Nature',
                                      'Adventure',
                                      'Luxury',
                                      'Family',
                                    ]
                                    .map(
                                      (st) => DropdownMenuItem(
                                        value: st,
                                        child: Text(
                                          st,
                                          style: const TextStyle(fontSize: 13),
                                        ),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (v) => setState(() => _style = v ?? 'Budget'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        SizedBox(
                          width: 90,
                          child: DropdownButtonFormField<int>(
                            initialValue: _days,
                            decoration: InputDecoration(
                              labelText: s.daysLabel,
                              isDense: true,
                            ),
                            items:
                                [3, 4, 5, 6, 7, 10]
                                    .map(
                                      (d) => DropdownMenuItem(
                                        value: d,
                                        child: Text('${d}d'),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (v) => setState(() => _days = v ?? 5),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 80,
                          child: DropdownButtonFormField<int>(
                            initialValue: _travelers,
                            decoration: InputDecoration(
                              labelText: s.paxLabel,
                              isDense: true,
                            ),
                            items:
                                [1, 2, 3, 4, 6]
                                    .map(
                                      (d) => DropdownMenuItem(
                                        value: d,
                                        child: Text('$d'),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (v) => setState(() => _travelers = v ?? 2),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      onPressed: _generateTrip,
                      icon: const Icon(Icons.bolt_rounded, size: 18),
                      label: Text(s.generateTripBtn),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: AiPlannerService.quickPromptsFor(lang).length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final prompt = AiPlannerService.quickPromptsFor(lang)[i];
                return ActionChip(
                  label: Text(prompt, style: const TextStyle(fontSize: 12)),
                  onPressed: () => _send(prompt),
                );
              },
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (_, i) {
                final m = _messages[i];
                return Align(
                  alignment:
                      m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.8,
                    ),
                    decoration: BoxDecoration(
                      color:
                          m.isUser
                              ? AppColors.emerald
                              : Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: m.isUser ? Colors.white : null,
                        height: 1.4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _msgCtrl,
                      onSubmitted: _send,
                      decoration: InputDecoration(
                        hintText: s.aiInputHint,
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: () => _send(_msgCtrl.text),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
