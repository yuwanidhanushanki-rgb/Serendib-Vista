import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class BudgetDonutChart extends StatelessWidget {
  final Map<String, double> segments;
  final String centerLabel;
  final String centerValue;
  final double size;

  const BudgetDonutChart({
    super.key,
    required this.segments,
    required this.centerLabel,
    required this.centerValue,
    this.size = 156,
  });

  static const List<Color> palette = [
    AppColors.emerald,
    AppColors.saffron,
    AppColors.ocean,
    AppColors.terracotta,
    Color(0xFF6B5B95),
    Color(0xFF7B8E89),
  ];

  @override
  Widget build(BuildContext context) {
    final entries = segments.entries.where((e) => e.value > 0).toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _DonutPainter(entries.map((e) => e.value).toList()),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    centerValue,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    centerLabel,
                    style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          children: [
            for (var i = 0; i < entries.length; i++)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: palette[i % palette.length],
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${entries[i].key} (\$${entries[i].value.toStringAsFixed(0)})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  _DonutPainter(this.values);

  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold(0.0, (a, b) => a + b);
    final rect = Offset.zero & size;
    final strokeWidth = size.width * 0.14;
    final arcRect = rect.deflate(strokeWidth / 2);

    if (total <= 0) {
      canvas.drawArc(
        arcRect,
        0,
        math.pi * 2,
        false,
        Paint()
          ..color = AppColors.borderLight
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth,
      );
      return;
    }

    var start = -math.pi / 2;
    for (var i = 0; i < values.length; i++) {
      final sweep = (values[i] / total) * math.pi * 2;
      canvas.drawArc(
        arcRect,
        start,
        sweep - 0.03,
        false,
        Paint()
          ..color =
              BudgetDonutChart.palette[i % BudgetDonutChart.palette.length]
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..strokeCap = StrokeCap.butt,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    if (oldDelegate.values.length != values.length) return true;
    for (var i = 0; i < values.length; i++) {
      if (oldDelegate.values[i] != values[i]) return true;
    }
    return false;
  }
}

class StatsBarChart extends StatelessWidget {
  final Map<String, double> data;
  final double height;

  const StatsBarChart({super.key, required this.data, this.height = 150});

  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList();
    final maxVal =
        entries.isEmpty
            ? 1.0
            : entries
                .map((e) => e.value)
                .reduce((a, b) => a > b ? a : b)
                .clamp(1.0, double.infinity);

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < entries.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      entries[i].value.toStringAsFixed(0),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor: (entries[i].value / maxVal).clamp(
                            0.08,
                            1.0,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color:
                                  BudgetDonutChart.palette[i %
                                      BudgetDonutChart.palette.length],
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      entries[i].key,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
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
