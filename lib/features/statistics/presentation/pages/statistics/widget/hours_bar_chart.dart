import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../domain/entities/stats_range.dart';
import '../../../../domain/entities/statistics_entity.dart';

class HoursBarChart extends StatelessWidget {
  const HoursBarChart({super.key, required this.stats, this.now});

  final StatisticsEntity stats;
  final DateTime? now;

  bool _isCurrent(StatsBucket b, DateTime today) {
    if (stats.range == StatsRange.year) {
      return b.start.year == today.year && b.start.month == today.month;
    }
    return b.start.year == today.year &&
        b.start.month == today.month &&
        b.start.day == today.day;
  }

  String _label(int index, StatsBucket b) {
    switch (stats.range) {
      case StatsRange.week:
        return DateFormat(
          'E',
          FormattedService.locale,
        ).format(b.start).toUpperCase();
      case StatsRange.month:
        return (index % 5 == 0 || index == stats.buckets.length - 1)
            ? '${b.start.day}'
            : '';
      case StatsRange.year:
        return DateFormat(
          'MMM',
          FormattedService.locale,
        ).format(b.start).toUpperCase().substring(0, 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final today = now ?? DateTime.now();
    final buckets = stats.buckets;
    final maxMinutes = stats.maxBucketMinutes;
    final peakIndex = maxMinutes == 0
        ? -1
        : buckets.indexWhere((b) => b.minutes == maxMinutes);
    final ceiling = maxMinutes == 0 ? 60.0 : maxMinutes * 1.25;
    final rodWidth = switch (stats.range) {
      StatsRange.week => 26.0,
      StatsRange.month => 6.0,
      StatsRange.year => 16.0,
    };
    final barColor = Theme.of(context).brightness == Brightness.dark
        ? ColorsResources.offWhite
        : ColorsResources.black;

    final groups = <BarChartGroupData>[];
    for (var i = 0; i < buckets.length; i++) {
      final b = buckets[i];
      final isPeak = i == peakIndex;
      final emptyCurrent = b.minutes == 0 && _isCurrent(b, today);

      groups.add(
        BarChartGroupData(
          x: i,
          showingTooltipIndicators: isPeak ? [0] : [],
          barRods: [
            BarChartRodData(
              toY: emptyCurrent ? ceiling * 0.25 : b.minutes.toDouble(),
              width: rodWidth,
              borderRadius: BorderRadius.zero,
              color: emptyCurrent
                  ? Colors.transparent
                  : (isPeak ? ColorsResources.yellow : barColor),
              borderSide: emptyCurrent
                  ? const BorderSide(color: ColorsResources.yellow, width: 2)
                  : BorderSide.none,
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 190,
      child: BarChart(
        BarChartData(
          maxY: ceiling,
          minY: 0,
          alignment: BarChartAlignment.spaceAround,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(
            show: true,
            border: Border(bottom: BorderSide(color: colors.line, width: 1.5)),
          ),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  if (i < 0 || i >= buckets.length) {
                    return const SizedBox.shrink();
                  }
                  final current = _isCurrent(buckets[i], today);
                  return SideTitleWidget(
                    meta: meta,
                    space: 8,
                    child: Text(
                      _label(i, buckets[i]),
                      style: tsHeadingExtraBold(
                        current ? ColorsResources.yellow : colors.muted,
                        stats.range == StatsRange.week ? 11 : 10,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          barTouchData: BarTouchData(
            enabled: false,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => Colors.transparent,
              tooltipPadding: EdgeInsets.zero,
              tooltipMargin: 4,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  FormattedService.hoursCompact(buckets[groupIndex].minutes),
                  tsHeadingExtraBold(
                    ColorsResources.yellow,
                    12,
                  ).copyWith(color: context.accentText),
                );
              },
            ),
          ),
          barGroups: groups,
        ),
      ),
    );
  }
}
