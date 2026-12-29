import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/common_widgets.dart';
import '../core/widgets/destination_card.dart';
import '../core/widgets/serendib_logo.dart';
import '../data/sri_lanka_seed_data.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';
import '../services/weather_service.dart';
import 'ai_assistant_screen.dart';
import 'budget_search_screen.dart';
import 'destination_detail_screen.dart';
import 'profile_settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String _selectedCategory = 'All';
  WeatherInfo? _colomboWeather;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    final w = await WeatherService.getCurrentWeather(
      6.9271,
      79.8612,
      cityHint: 'Colombo',
    );
    if (mounted) setState(() => _colomboWeather = w);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final lang = context.watch<LocaleProvider>().langCode;
    final app = context.watch<AppStateProvider>();
    final query = _searchCtrl.text.trim().toLowerCase();

    final filtered =
        app.destinations.where((d) {
          final matchesCat =
              _selectedCategory == 'All' || d.category == _selectedCategory;
          if (!matchesCat) return false;
          if (query.isEmpty) return true;
          return d.name.en.toLowerCase().contains(query) ||
              d.name.si.toLowerCase().contains(query) ||
              d.name.ta.toLowerCase().contains(query) ||
              d.city.toLowerCase().contains(query) ||
              d.province.toLowerCase().contains(query) ||
              d.tags.any((t) => t.toLowerCase().contains(query));
        }).toList();

    final hiddenGems = app.destinations.where((d) => d.isHiddenGem).toList();

    return Scaffold(
      appBar: AppBar(
        title: const SerendibLogo(size: 34, showWordmark: true),
        actions: [
          const LanguageSwitchChip(),
          const SizedBox(width: 6),
          IconButton(
            tooltip: s.navProfile,
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.emerald.withValues(alpha: 0.14),
              child: const Icon(
                Icons.person_rounded,
                size: 19,
                color: AppColors.emerald,
              ),
            ),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfileSettingsScreen(),
                  ),
                ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          OfflineSyncBanner(
            isOnline: app.isOnline,
            isSyncing: app.isSyncing,
            pendingOps: app.pendingOpsCount,
            onlineLabel: s.onlineMode,
            offlineLabel: s.offlineMode,
            onSyncTap: () async {
              final res = await app.syncNow();
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    res.isOnline
                        ? '${s.syncedSuccess} (${res.flushedOps} pushed)'
                        : s.offlineMode,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 14),

          SizedBox(
            height: 185,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    SriLankaSeedData.heroImageAsset,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, _, _) => Container(color: AppColors.emerald),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.emeraldDark.withValues(alpha: 0.85),
                          Colors.black.withValues(alpha: 0.25),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.saffron.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            _colomboWeather == null
                                ? 'Colombo • 28°C Tropical'
                                : 'Colombo • ${_colomboWeather!.tempC.toStringAsFixed(0)}°C ${_colomboWeather!.description}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          s.discoverSriLanka,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Ayubowan • ආයුබෝවන් • வணக்கம்',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.92),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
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

          TextField(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: s.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon:
                  query.isNotEmpty
                      ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() {});
                        },
                      )
                      : null,
            ),
          ),
          const SizedBox(height: 16),

          SectionHeader(title: s.quickTools),
          const SizedBox(height: 8),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.92,
            children: [
              _QuickToolTile(
                icon: Icons.auto_awesome_rounded,
                label: s.toolAiPlanner,
                color: AppColors.emerald,
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AiAssistantScreen(),
                      ),
                    ),
              ),
              _QuickToolTile(
                icon: Icons.account_balance_wallet_rounded,
                label: s.toolBudget,
                color: AppColors.saffron,
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BudgetSearchScreen(),
                      ),
                    ),
              ),
              _QuickToolTile(
                icon: Icons.currency_exchange_rounded,
                label: s.toolCurrency,
                color: AppColors.ocean,
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BudgetSearchScreen(initialTab: 2),
                      ),
                    ),
              ),
              _QuickToolTile(
                icon: Icons.assignment_turned_in_rounded,
                label: s.toolVisa,
                color: AppColors.terracotta,
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) => const ProfileSettingsScreen(initialTab: 1),
                      ),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: SriLankaSeedData.categories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = SriLankaSeedData.categories[i];
                final selected = _selectedCategory == cat;
                return ChoiceChip(
                  label: Text(s.categoryLabel(cat)),
                  selected: selected,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : null,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          SectionHeader(
            title: '${s.featuredDestinations} (${filtered.length})',
          ),
          const SizedBox(height: 10),
          if (filtered.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: Text(s.noResults)),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 340,
                mainAxisExtent: 215,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (_, i) {
                final dest = filtered[i];
                return SerendibDestinationCard(
                  destination: dest,
                  langCode: lang,
                  isFavorite: app.isFavorite(dest.id),
                  isAudioOffline: app.isAudioDownloaded(dest.id),
                  onToggleFavorite: () => app.toggleFavorite(dest.id),
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => DestinationDetailScreen(destination: dest),
                        ),
                      ),
                );
              },
            ),
          const SizedBox(height: 22),

          SectionHeader(title: s.hiddenGems),
          const SizedBox(height: 10),
          SizedBox(
            height: 185,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: hiddenGems.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final dest = hiddenGems[i];
                return SerendibDestinationCard(
                  destination: dest,
                  langCode: lang,
                  width: 245,
                  height: 185,
                  isFavorite: app.isFavorite(dest.id),
                  isAudioOffline: app.isAudioDownloaded(dest.id),
                  onToggleFavorite: () => app.toggleFavorite(dest.id),
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => DestinationDetailScreen(destination: dest),
                        ),
                      ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickToolTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickToolTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
