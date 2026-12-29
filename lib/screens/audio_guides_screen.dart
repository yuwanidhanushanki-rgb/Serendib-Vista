import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/common_widgets.dart';
import '../core/widgets/playback_card.dart';
import '../models/destination.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';

class AudioGuidesScreen extends StatefulWidget {
  const AudioGuidesScreen({super.key});

  @override
  State<AudioGuidesScreen> createState() => _AudioGuidesScreenState();
}

class _AudioGuidesScreenState extends State<AudioGuidesScreen> {
  bool _onlyDownloaded = false;

  Future<void> _playGuide(
    AppStateProvider app,
    DestinationModel destination,
    String langCode,
  ) async {
    final hasVoice = await app.playAudioGuide(destination, langCode);
    if (!mounted || hasVoice) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.of(context).voiceFallbackNotice)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final lang = context.watch<LocaleProvider>().langCode;
    final app = context.watch<AppStateProvider>();

    final guides =
        app.destinations
            .where((d) => !_onlyDownloaded || app.isAudioDownloaded(d.id))
            .toList();

    final currentDest =
        app.audioState.guideId == null
            ? null
            : app.destinations
                .where((d) => d.id == app.audioState.guideId)
                .firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Text(s.audioGuide),
        actions: const [LanguageSwitchChip(), SizedBox(width: 12)],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          if (currentDest != null) ...[
            AudioGuidePlaybackCard(
              title: currentDest.name.of(lang),
              subtitle: 'Now Playing • ${currentDest.city}',
              playerState: app.audioState,
              isDownloaded: app.isAudioDownloaded(currentDest.id),
              onTogglePlayPause: () => _playGuide(app, currentDest, lang),
              onToggleDownload: () => app.toggleAudioDownload(currentDest.id),
              onSeek: app.seekAudioGuide,
            ),
            const SizedBox(height: 14),
          ],
          Row(
            children: [
              FilterChip(
                label: Text('${s.allCategories} (${app.destinations.length})'),
                selected: !_onlyDownloaded,
                onSelected: (_) => setState(() => _onlyDownloaded = false),
              ),
              const SizedBox(width: 8),
              FilterChip(
                avatar: const Icon(Icons.offline_pin_rounded, size: 16),
                label: Text(
                  '${s.savedOffline} (${app.downloadedAudioIds.length})',
                ),
                selected: _onlyDownloaded,
                onSelected: (_) => setState(() => _onlyDownloaded = true),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (guides.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: Text(s.noResults)),
              ),
            )
          else
            ...guides.map((d) {
              final isDownloaded = app.isAudioDownloaded(d.id);
              final isPlaying =
                  app.audioState.guideId == d.id && app.audioState.isPlaying;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        d.imageAsset,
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
                      d.name.of(lang),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      '${d.city} • ${d.audioDuration.inMinutes}:${(d.audioDuration.inSeconds % 60).toString().padLeft(2, '0')} • ${isDownloaded ? s.savedOffline : 'Online'}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip:
                              isDownloaded ? s.savedOffline : s.downloadOffline,
                          icon: Icon(
                            isDownloaded
                                ? Icons.offline_pin_rounded
                                : Icons.download_for_offline_outlined,
                            color: isDownloaded ? AppColors.success : null,
                          ),
                          onPressed: () => app.toggleAudioDownload(d.id),
                        ),
                        IconButton.filled(
                          icon: Icon(
                            isPlaying
                                ? Icons.pause_rounded
                                : Icons.play_arrow_rounded,
                          ),
                          onPressed: () => _playGuide(app, d, lang),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
