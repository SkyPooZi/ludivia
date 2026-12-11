import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_section_title.dart';
import '../../../../../../common/common_skew_chip.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../config/router.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../domain/entities/stats_range.dart';
import '../../../../domain/entities/statistics_entity.dart';
import '../bloc/statistics/statistics_bloc.dart';
import '../shimmer/statistics_shimmer.dart';
import '../widget/hours_bar_chart.dart';
import '../widget/shelf_distribution.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<StatisticsBloc>().add(const StatisticsEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatisticsBloc, StatisticsState>(
      builder: (context, state) {
        final bloc = context.read<StatisticsBloc>();
        return Scaffold(
          body: Column(
            children: [
              SlantedHeader(
                title: 'STATISTIK',
                slant: 24,
                bottom: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (final r in StatsRange.values)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: SkewChip(
                            label: r.label,
                            selected: state.range == r,
                            style: SkewChipStyle.outlined,
                            onYellow: true,
                            onTap: () =>
                                bloc.add(StatisticsEvent.rangeChanged(r)),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: switch (state) {
                  StatisticsError(:final failure) => EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: 'Gagal memuat statistik',
                    message: failure.message,
                    actionLabel: 'Coba lagi',
                    onAction: () => bloc.add(const StatisticsEvent.started()),
                  ),
                  StatisticsLoaded(:final stats) => _Body(stats: stats),
                  _ => const StatisticsShimmer(),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.stats});

  final StatisticsEntity stats;

  String _comparison() {
    final diff = stats.totalMinutes - stats.previousMinutes;
    final label = stats.range.previousLabel;
    if (stats.previousMinutes == 0 && stats.totalMinutes == 0) {
      return 'belum ada sesi tercatat';
    }
    if (diff == 0) return 'sama seperti $label';
    final hours = FormattedService.hoursNumber(diff.abs());
    return diff > 0
        ? 'naik $hours jam dari $label'
        : 'turun $hours jam dari $label';
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;

    return ListView(
      padding: const EdgeInsets.only(bottom: 48),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    FormattedService.hoursNumber(stats.totalMinutes),
                    style: tsDisplayBlack(cs.onSurface, 54),
                  ),
                  const SizedBox(width: 8),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text('JAM', style: tsDisplayBlack(cs.onSurface, 30)),
                  ),
                ],
              ),
              Text(_comparison(), style: tsBodyRegular(colors.muted, 13)),
              const SizedBox(height: 4),
              Text(
                'Total seluruh waktu: ${FormattedService.hoursLabel(stats.allTimeMinutes)}',
                style: tsCaption(colors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: HoursBarChart(stats: stats),
        ),
        const SizedBox(height: 26),
        SectionTitle(
          'Isi rak',
          trailing: Text(
            '${stats.totalGames} game',
            style: tsBodyRegular(colors.muted, 13),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: ShelfDistribution(stats: stats),
        ),
        if (stats.unplayedOnSale > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Text(
              '${stats.unplayedOnSale} game dibeli saat diskon tapi belum dimainkan.',
              style: tsBodyRegular(colors.muted, 12.5),
            ),
          ),
        const SizedBox(height: 26),
        const SectionTitle('Paling sering dimainkan'),
        if (stats.topGames.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Catat sesi bermain untuk melihat peringkat game.',
              style: tsBodyRegular(colors.muted, 13),
            ),
          )
        else
          for (var i = 0; i < stats.topGames.length; i++)
            InkWell(
              onTap: () => context.push(
                Routes.gameDetailLocation(stats.topGames[i].gameId),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 9,
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: 26,
                      child: Text(
                        '${i + 1}',
                        style: tsDisplayBlack(context.accentText, 18),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        stats.topGames[i].title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tsBodyMedium(cs.onSurface, 15),
                      ),
                    ),
                    Text(
                      FormattedService.hoursCompact(stats.topGames[i].minutes),
                      style: tsHeadingExtraBold(cs.onSurface, 15),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }
}
