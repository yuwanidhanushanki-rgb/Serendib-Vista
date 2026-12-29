import 'package:flutter/material.dart';
import '../../models/community.dart';
import '../constants/app_colors.dart';

class AudioGuidePlaybackCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final AudioPlaybackState playerState;
  final bool isDownloaded;
  final VoidCallback onTogglePlayPause;
  final VoidCallback? onToggleDownload;
  final ValueChanged<Duration> onSeek;

  const AudioGuidePlaybackCard({
    super.key,
    required this.title,
    this.subtitle = 'Offline Narration • EN / සිං / தமி',
    required this.playerState,
    this.isDownloaded = false,
    required this.onTogglePlayPause,
    this.onToggleDownload,
    required this.onSeek,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final durationMs = playerState.duration.inMilliseconds;
    final posMs =
        durationMs > 0
            ? playerState.position.inMilliseconds.clamp(0, durationMs)
            : 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                if (onToggleDownload != null)
                  IconButton.filledTonal(
                    onPressed: onToggleDownload,
                    tooltip: isDownloaded ? 'Saved Offline' : 'Save Offline',
                    icon: Icon(
                      isDownloaded
                          ? Icons.offline_pin_rounded
                          : Icons.download_for_offline_outlined,
                      color: isDownloaded ? AppColors.success : cs.primary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                InkWell(
                  onTap: onTogglePlayPause,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: cs.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      playerState.isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: cs.onPrimary,
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _fmt(playerState.position),
                            style: TextStyle(
                              fontSize: 11,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            _fmt(playerState.duration),
                            style: TextStyle(
                              fontSize: 11,
                              color: cs.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          trackHeight: 3.5,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 6,
                          ),
                        ),
                        child: Slider(
                          value: posMs.toDouble(),
                          max: durationMs > 0 ? durationMs.toDouble() : 1.0,
                          onChanged:
                              durationMs > 0
                                  ? (v) =>
                                      onSeek(Duration(milliseconds: v.toInt()))
                                  : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static String _fmt(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}
