import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/widgets/common_widgets.dart';
import '../models/destination.dart';
import '../providers/app_state_provider.dart';
import '../providers/locale_provider.dart';
import 'destination_detail_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final _mapCtrl = MapController();
  DestinationModel? _selected;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final lang = context.watch<LocaleProvider>().langCode;
    final app = context.watch<AppStateProvider>();
    final active = _selected ?? app.destinations.first;

    return Scaffold(
      appBar: AppBar(
        title: Text('${s.navMap} — Sri Lanka'),
        actions: const [LanguageSwitchChip(), SizedBox(width: 12)],
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapCtrl,
            options: const MapOptions(
              initialCenter: LatLng(7.8731, 80.7718),
              initialZoom: 7.3,
              minZoom: 6.0,
              maxZoom: 15.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'lk.serendib.serendib_vista',
              ),
              MarkerLayer(
                markers:
                    app.destinations.map((d) {
                      final isSel = active.id == d.id;
                      return Marker(
                        point: LatLng(d.latitude, d.longitude),
                        width: isSel ? 46 : 36,
                        height: isSel ? 46 : 36,
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _selected = d);
                            _mapCtrl.move(LatLng(d.latitude, d.longitude), 9.2);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color:
                                  isSel ? AppColors.saffron : AppColors.emerald,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2.5,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.black38,
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              _categoryIcon(d.category),
                              color: Colors.white,
                              size: isSel ? 22 : 17,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Card(
              elevation: 4,
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) => DestinationDetailScreen(destination: active),
                      ),
                    ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          active.imageAsset,
                          width: 82,
                          height: 82,
                          fit: BoxFit.cover,
                          errorBuilder:
                              (_, _, _) => Container(
                                width: 82,
                                height: 82,
                                color: AppColors.emerald,
                              ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              active.name.of(lang),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${active.city} • ${active.province}',
                              style: TextStyle(
                                fontSize: 12,
                                color:
                                    Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  color: AppColors.saffron,
                                  size: 16,
                                ),
                                Text(
                                  ' ${active.rating}  •  \$${active.avgDailyBudgetUsd.toStringAsFixed(0)}/day',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right_rounded),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static IconData _categoryIcon(String category) {
    switch (category) {
      case 'Heritage':
        return Icons.account_balance_rounded;
      case 'Hill Country':
        return Icons.terrain_rounded;
      case 'Beach':
        return Icons.beach_access_rounded;
      case 'Wildlife':
        return Icons.pets_rounded;
      case 'Culture':
        return Icons.temple_buddhist_rounded;
      case 'Food':
        return Icons.restaurant_rounded;
      default:
        return Icons.place_rounded;
    }
  }
}
