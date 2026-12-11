import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_section_title.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../config/router.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../game/domain/entities/game_entity.dart';
import '../../../../domain/entities/backlog_entity.dart';
import '../../../../../../common/common_game_cover.dart';
import '../bloc/backlog/backlog_bloc.dart';
import '../shimmer/backlog_shimmer.dart';
import '../widget/tonight_pick_card.dart';

class BacklogScreen extends StatefulWidget {
  const BacklogScreen({super.key});

  @override
  State<BacklogScreen> createState() => _BacklogScreenState();
}

class _BacklogScreenState extends State<BacklogScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<BacklogBloc>().add(const BacklogEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BacklogBloc, BacklogState>(
      listenWhen: (a, b) =>
          b is BacklogLoaded &&
          (a is! BacklogLoaded ||
              a.startedToken != b.startedToken ||
              a.feedbackId != b.feedbackId),
      listener: (context, state) {
        if (state is! BacklogLoaded) return;
        final id = state.startedGameId;
        if (id != null) context.push(Routes.gameDetailLocation(id));
        if (state.feedback != null) {
          SnackBarError.showError(context, state.feedback!);
        }
      },
      builder: (context, state) {
        final bloc = context.read<BacklogBloc>();
        final backlog = state is BacklogLoaded
            ? state.backlog
            : BacklogEntity.empty;
        return Scaffold(
          body: Column(
            children: [
              SlantedHeader(
                title: 'BACKLOG',
                subtitle: '${backlog.totalCount} game menunggu dimainkan',
              ),
              Expanded(
                child: switch (state) {
                  BacklogError(:final failure) => EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: 'Gagal memuat backlog',
                    message: failure.message,
                    actionLabel: 'Coba lagi',
                    onAction: () => bloc.add(const BacklogEvent.started()),
                  ),
                  BacklogLoaded() when backlog.pick == null => EmptyState(
                    icon: Icons.celebration_outlined,
                    title: 'Backlog kosong',
                    message: 'Semua game sudah dimainkan. Tambahkan game baru kalau ada diskon menggoda.',
                    actionLabel: 'Tambah game',
                    onAction: () => context.push(Routes.gameFormLocation()),
                  ),
                  final BacklogLoaded s => _Body(state: s),
                  _ => const BacklogShimmer(),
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
  const _Body({required this.state});

  final BacklogLoaded state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<BacklogBloc>();
    final pick = state.backlog.pick!;

    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 40),
      children: [
        const SectionTitle('Main apa malam ini?'),
        TonightPickCard(
          game: pick,
          onStart: () {
            if (pick.id != null) bloc.add(BacklogEvent.startPressed(pick.id!));
          },
          onShuffle: () => bloc.add(const BacklogEvent.shuffled()),
        ),
        const SizedBox(height: 28),
        const SectionTitle('Paling lama di rak'),
        for (final game in state.backlog.oldest)
          _ShelfTile(
            game: game,
            onTap: () {
              if (game.id != null) {
                context.push(Routes.gameDetailLocation(game.id!));
              }
            },
          ),
      ],
    );
  }
}

class _ShelfTile extends StatelessWidget {
  const _ShelfTile({required this.game, required this.onTap});

  final GameEntity game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final since = game.purchaseDate ?? game.createdAt;
    final source = game.boughtOnSale
        ? 'diskon'
        : FormattedService.platformShort(game.platform);
    final prefix = game.purchaseDate != null ? 'Dibeli' : 'Ditambah';

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.line)),
        ),
        child: Row(
          children: [
            GameCover(
              title: game.title,
              coverPath: game.coverPath,
              coverUrl: game.coverUrl,
              width: 40,
              height: 52,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tsBodySemiBold(cs.onSurface, 15),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$prefix ${FormattedService.monthYear(since)} · $source',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tsBodyRegular(colors.muted, 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text(
              FormattedService.ageShort(since),
              style: tsHeadingExtraBold(context.accentText, 13),
            ),
          ],
        ),
      ),
    );
  }
}
