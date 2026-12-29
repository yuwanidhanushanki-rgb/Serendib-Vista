import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/locale_provider.dart';
import '../constants/app_colors.dart';

class LanguageSwitchChip extends StatelessWidget {
  final bool compact;
  const LanguageSwitchChip({super.key, this.compact = true});

  @override
  Widget build(BuildContext context) {
    final locale = context.watch<LocaleProvider>();
    final label = switch (locale.langCode) {
      'si' => 'සිං',
      'ta' => 'தமி',
      _ => 'EN',
    };

    return PopupMenuButton<String>(
      tooltip: 'Switch Language / භාෂාව / மொழி',
      onSelected: locale.setLocale,
      itemBuilder:
          (_) => const [
            PopupMenuItem(value: 'en', child: Text('English (EN)')),
            PopupMenuItem(value: 'si', child: Text('සිංහල (SI)')),
            PopupMenuItem(value: 'ta', child: Text('தமிழ் (TA)')),
          ],
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 10 : 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: AppColors.saffron.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.saffron.withValues(alpha: 0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.translate_rounded,
              size: 15,
              color: AppColors.saffron,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppColors.saffron,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OfflineSyncBanner extends StatelessWidget {
  final bool isOnline;
  final bool isSyncing;
  final int pendingOps;
  final VoidCallback onSyncTap;
  final String onlineLabel;
  final String offlineLabel;

  const OfflineSyncBanner({
    super.key,
    required this.isOnline,
    required this.isSyncing,
    required this.pendingOps,
    required this.onSyncTap,
    required this.onlineLabel,
    required this.offlineLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bg =
        isOnline
            ? AppColors.success.withValues(alpha: 0.12)
            : AppColors.warning.withValues(alpha: 0.16);
    final fg = isOnline ? AppColors.success : AppColors.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: fg.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(
            isOnline ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
            color: fg,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              pendingOps > 0
                  ? '${isOnline ? onlineLabel : offlineLabel} • $pendingOps pending'
                  : (isOnline ? onlineLabel : offlineLabel),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: fg,
              ),
            ),
          ),
          TextButton(
            onPressed: isSyncing ? null : onSyncTap,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child:
                isSyncing
                    ? SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: fg,
                      ),
                    )
                    : Text(
                      'Sync',
                      style: TextStyle(fontWeight: FontWeight.w800, color: fg),
                    ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}
