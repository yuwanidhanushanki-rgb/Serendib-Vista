import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/playback_card.dart';
import '../models/destination.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';
import '../services/local_pulse_service.dart';
import '../services/weather_service.dart';

class DestinationDetailScreen extends StatefulWidget {
  final DestinationModel destination;
  const DestinationDetailScreen({super.key, required this.destination});

  @override
  State<DestinationDetailScreen> createState() =>
      _DestinationDetailScreenState();
}

class _DestinationDetailScreenState extends State<DestinationDetailScreen> {
  WeatherInfo? _weather;
  AirPulse? _air;

  Future<bool> _playAudioGuide(
    AppStateProvider app,
    DestinationModel destination,
    String langCode,
  ) async {
    final hasVoice = await app.playAudioGuide(destination, langCode);
    if (!mounted || hasVoice) return hasVoice;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.of(context).voiceFallbackNotice)),
    );
    return false;
  }

  @override
  void initState() {
    super.initState();
    _fetchLive();
  }

  Future<void> _fetchLive() async {
    final d = widget.destination;
    final results = await Future.wait([
      WeatherService.getCurrentWeather(
        d.latitude,
        d.longitude,
        cityHint: d.city,
      ),
      LocalPulseService.getSafetySnapshot(d.latitude, d.longitude),
    ]);
    if (!mounted) return;
    setState(() {
      _weather = results[0] as WeatherInfo;
      _air = results[1] as AirPulse;
    });
  }

  Future<void> _openMaps() async {
    final d = widget.destination;
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${d.latitude},${d.longitude}',
    );
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _showAddToTripSheet(BuildContext context, AppStateProvider app) {
    final s = AppStrings.of(context);
    showModalBottomSheet<void>(
      context: context,
      builder:
          (_) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    s.addToTrip,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  if (app.trips.isEmpty)
                    Text(AppStrings.of(context).createTripFirst)
                  else
                    ...app.trips.map(
                      (t) => ListTile(
                        leading: const Icon(
                          Icons.luggage_rounded,
                          color: AppColors.emerald,
                        ),
                        title: Text(
                          t.title,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: Text(
                          '${t.numberOfDays} days • \$${t.budgetUsd.toStringAsFixed(0)}',
                        ),
                        onTap: () async {
                          await app.addDestinationToTrip(
                            t.id,
                            widget.destination,
                          );
                          if (!context.mounted) return;
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Added to "${t.title}"!')),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
    );
  }

  void _showReviewDialog(BuildContext context, AppStateProvider app) {
    showDialog<void>(
      context: context,
      builder: (_) => _ReviewDialog(destinationId: widget.destination.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    final s = AppStrings.of(context);
    final lang = context.watch<LocaleProvider>().langCode;
    final app = context.watch<AppStateProvider>();
    final isFav = app.isFavorite(d.id);
    final isOffline = app.isAudioDownloaded(d.id);
    final destReviews = app.reviewsFor(d.id);
    final isThisAudio = app.audioState.guideId == d.id;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            actions: [
              IconButton(
                tooltip: s.favorite,
                icon: CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: Icon(
                    isFav
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFav ? const Color(0xFFFF6B6B) : Colors.white,
                  ),
                ),
                onPressed: () => app.toggleFavorite(d.id),
              ),
              IconButton(
                tooltip: s.share,
                icon: const CircleAvatar(
                  backgroundColor: Colors.black45,
                  child: Icon(Icons.share_rounded, color: Colors.white),
                ),
                onPressed:
                    () => Share.share(
                      '${d.name.of(lang)} (${d.city}, Sri Lanka)\n\n${d.description.of(lang)}\n\nShared via Serendib Vista',
                    ),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                d.name.of(lang),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  shadows: [Shadow(color: Colors.black87, blurRadius: 8)],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    d.imageAsset,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, _, _) => Container(color: AppColors.emeraldDark),
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black87],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList.list(
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _InfoPill(
                      Icons.location_on_rounded,
                      '${d.city}, ${d.province}',
                      AppColors.emerald,
                    ),
                    _InfoPill(
                      Icons.star_rounded,
                      '${d.rating} (${d.reviewCount})',
                      AppColors.saffron,
                    ),
                    _InfoPill(
                      Icons.thermostat_rounded,
                      _weather == null
                          ? 'Loading...'
                          : '${_weather!.tempC.toStringAsFixed(0)}°C ${_weather!.description}',
                      AppColors.ocean,
                    ),
                    _InfoPill(
                      Icons.air_rounded,
                      _air == null
                          ? 'AQI...'
                          : 'AQI ${_air!.aqi} • ${_air!.label}',
                      AppColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                Text(
                  d.description.of(lang),
                  style: const TextStyle(fontSize: 15, height: 1.55),
                ),
                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _showAddToTripSheet(context, app),
                        icon: const Icon(Icons.add_circle_outline_rounded),
                        label: Text(s.addToTrip),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _openMaps,
                        icon: const Icon(Icons.directions_rounded),
                        label: Text(s.directions),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),

                Text(
                  s.audioGuide,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                AudioGuidePlaybackCard(
                  title: d.name.of(lang),
                  subtitle:
                      isOffline ? s.savedOffline : 'Tap icon to cache offline',
                  playerState:
                      isThisAudio
                          ? app.audioState
                          : app.audioState.copyWith(
                            isPlaying: false,
                            position: Duration.zero,
                            duration: d.audioDuration,
                          ),
                  isDownloaded: isOffline,
                  onTogglePlayPause: () => _playAudioGuide(app, d, lang),
                  onToggleDownload: () => app.toggleAudioDownload(d.id),
                  onSeek: (pos) async {
                    if (!isThisAudio) {
                      await _playAudioGuide(app, d, lang);
                    }
                    app.seekAudioGuide(pos);
                  },
                ),
                const SizedBox(height: 18),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _DetailRow(
                          Icons.calendar_month_rounded,
                          s.bestTime,
                          d.bestTime,
                        ),
                        const Divider(height: 18),
                        _DetailRow(
                          Icons.schedule_rounded,
                          s.openingHours,
                          d.openingHours,
                        ),
                        const Divider(height: 18),
                        _DetailRow(
                          Icons.confirmation_num_rounded,
                          s.entryFee,
                          d.entryFee,
                        ),
                        const Divider(height: 18),
                        _DetailRow(
                          Icons.payments_rounded,
                          s.avgDailyBudget,
                          '\$${d.avgDailyBudgetUsd.toStringAsFixed(0)} / day (~LKR ${(d.avgDailyBudgetUsd * 298.5).toStringAsFixed(0)})',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                Text(
                  s.highlights,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      d.highlights
                          .map(
                            (h) => Chip(
                              avatar: const Icon(
                                Icons.check_circle_rounded,
                                size: 16,
                                color: AppColors.emerald,
                              ),
                              label: Text(h),
                            ),
                          )
                          .toList(),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${s.reviews} (${destReviews.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => _showReviewDialog(context, app),
                      icon: const Icon(Icons.rate_review_outlined, size: 18),
                      label: Text(s.writeReview),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                if (destReviews.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(s.firstReviewHint),
                    ),
                  )
                else
                  ...destReviews.map(
                    (r) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.emerald.withValues(
                              alpha: 0.14,
                            ),
                            child: Text(
                              r.authorName.isNotEmpty
                                  ? r.authorName[0].toUpperCase()
                                  : 'T',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.emerald,
                              ),
                            ),
                          ),
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  r.authorName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.star_rounded,
                                color: AppColors.saffron,
                                size: 16,
                              ),
                              Text(
                                r.rating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(r.comment),
                          ),
                          trailing:
                              r.authorName == app.userName
                                  ? IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                      size: 18,
                                    ),
                                    onPressed: () => app.deleteReview(r.id),
                                  )
                                  : null,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _InfoPill(this.icon, this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _DetailRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.emerald, size: 20),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}

class _ReviewDialog extends StatefulWidget {
  final String destinationId;
  const _ReviewDialog({required this.destinationId});

  @override
  State<_ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<_ReviewDialog> {
  final _commentCtrl = TextEditingController();
  double _rating = 5.0;

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return AlertDialog(
      title: Text(s.writeReview),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
              (i) => IconButton(
                icon: Icon(
                  i < _rating ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: AppColors.saffron,
                ),
                onPressed: () => setState(() => _rating = i + 1.0),
              ),
            ),
          ),
          TextField(
            controller: _commentCtrl,
            maxLines: 3,
            decoration: InputDecoration(hintText: s.firstReviewHint),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.cancel),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_commentCtrl.text.trim().isEmpty) return;
            await context.read<AppStateProvider>().addReview(
              destinationId: widget.destinationId,
              rating: _rating,
              comment: _commentCtrl.text.trim(),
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
