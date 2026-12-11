import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_parallelogram_border.dart';
import '../../../../../../common/common_skew_chip.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../common/common_star_rating.dart';
import '../../../../../../config/router.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../domain/entities/game_entity.dart';
import '../../../../domain/entities/game_status.dart';
import '../../../../domain/entities/play_session_entity.dart';
import '../../../../../../common/common_game_cover.dart';
import '../bloc/game_detail/game_detail_bloc.dart';
import '../shimmer/game_detail_shimmer.dart';
import '../widget/log_session_sheet.dart';
import '../widget/rating_dialog.dart';

class GameDetailScreen extends StatefulWidget {
  final int id;

  const GameDetailScreen({super.key, required this.id});

  @override
  State<GameDetailScreen> createState() => _GameDetailScreenState();
}

class _GameDetailScreenState extends State<GameDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<GameDetailBloc>().add(GameDetailEvent.started(widget.id));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GameDetailBloc, GameDetailState>(
      listenWhen: (a, b) {
        if (b is GameDetailDeleted) return a is! GameDetailDeleted;
        return b is GameDetailLoaded &&
            b.feedback != null &&
            (a is! GameDetailLoaded || a.feedbackId != b.feedbackId);
      },
      listener: (context, state) {
        if (state is GameDetailDeleted) {
          SnackBarSuccess.showSuccess(context, 'Game dihapus dari koleksi');
          context.pop();
        } else if (state is GameDetailLoaded && state.feedback != null) {
          if (state.feedbackIsError) {
            SnackBarError.showError(context, state.feedback!);
          } else {
            SnackBarSuccess.showSuccess(context, state.feedback!);
          }
        }
      },
      builder: (context, state) {
        final loaded = state is GameDetailLoaded && state.game.id == widget.id
            ? state
            : null;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Scaffold(
            body: switch (state) {
              GameDetailError(:final failure) => Center(
                child: EmptyState(
                  icon: Icons.error_outline_rounded,
                  title: 'Game tidak ditemukan',
                  message: failure.message,
                  actionLabel: 'Kembali',
                  onAction: () => context.pop(),
                ),
              ),
              final GameDetailLoaded s when s.game.id == widget.id => _Body(
                state: s,
                game: s.game,
              ),
              _ => const GameDetailShimmer(),
            },
            floatingActionButton: loaded == null
                ? null
                : _LogSessionButton(game: loaded.game),
          ),
        );
      },
    );
  }
}

class _LogSessionButton extends StatelessWidget {
  const _LogSessionButton({required this.game});

  final GameEntity game;

  Future<void> _open(BuildContext context) async {
    final result = await LogSessionSheet.show(
      context,
      gameTitle: game.title,
      currentProgress: game.progress,
      currentNote: game.progressNote,
    );
    if (result == null || !context.mounted) return;
    context.read<GameDetailBloc>().add(
      GameDetailEvent.sessionLogged(
        date: result.date,
        durationMinutes: result.durationMinutes,
        progress: result.progress,
        progressNote: result.progressNote,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: const ParallelogramBorder(skew: 10),
        onTap: () => _open(context),
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
          decoration: const ShapeDecoration(
            color: ColorsResources.yellow,
            shape: ParallelogramBorder(skew: 10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                IconsThemes.add,
                color: ColorsResources.black,
                size: 22,
              ),
              const SizedBox(width: 8),
              Text(
                'CATAT SESI',
                style: tsLabelBold(
                  ColorsResources.black,
                  14,
                ).copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state, required this.game});

  final GameDetailLoaded state;
  final GameEntity game;

  Future<void> _confirmDelete(BuildContext context) async {
    final bloc = context.read<GameDetailBloc>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('HAPUS GAME?'),
        content: Text(
          '"${game.title}" beserta seluruh riwayat sesinya akan dihapus permanen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: ColorsResources.statusRed),
            ),
          ),
        ],
      ),
    );
    if (ok == true) bloc.add(const GameDetailEvent.deleted());
  }

  Future<void> _editRating(BuildContext context) async {
    final bloc = context.read<GameDetailBloc>();
    final result = await RatingDialog.show(
      context,
      rating: game.rating,
      review: game.review,
    );
    if (result == null) return;
    bloc.add(
      GameDetailEvent.ratingSaved(rating: result.rating, review: result.review),
    );
  }

  Future<bool> _confirmDeleteSession(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('HAPUS SESI?'),
        content: const Text(
          'Jam main game ini akan berkurang sesuai durasi sesi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: ColorsResources.statusRed),
            ),
          ),
        ],
      ),
    );
    return ok == true;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final top = MediaQuery.of(context).padding.top;
    final bloc = context.read<GameDetailBloc>();

    final metaParts = <String>[
      game.platform,
      if (game.genre != null && game.genre!.isNotEmpty) game.genre!,
      if (game.purchaseDate != null)
        'dibeli ${FormattedService.monthYear(game.purchaseDate!)}',
    ];

    return ListView(
      padding: const EdgeInsets.only(bottom: 110),
      children: [
        Stack(
          children: [
            ClipPath(
              clipper: const SlantClipper(34),
              child: GameCover(
                title: game.title,
                coverPath: game.coverPath,
                coverUrl: game.coverUrl,
                width: double.infinity,
                height: 280 + top * 0.4,
                radius: 0,
                fontSize: 120,
              ),
            ),
            Positioned(
              left: 12,
              top: top + 8,
              child: _CircleIconButton(
                icon: IconsThemes.back,
                onTap: () => context.pop(),
              ),
            ),
            Positioned(
              right: 12,
              top: top + 8,
              child: PopupMenuButton<String>(
                color: colors.card,
                onSelected: (v) {
                  if (v == 'edit') {
                    context.push(Routes.gameFormLocation(editId: game.id));
                  } else if (v == 'delete') {
                    _confirmDelete(context);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'edit', child: Text('Edit game')),
                  PopupMenuItem(
                    value: 'delete',
                    child: Text(
                      'Hapus game',
                      style: TextStyle(color: ColorsResources.statusRed),
                    ),
                  ),
                ],
                child: const _CircleIconButton(icon: IconsThemes.more),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                game.title.toUpperCase(),
                style: tsDisplayBlack(cs.onSurface, 25),
              ),
              const SizedBox(height: 6),
              Text(
                metaParts.join(' · '),
                style: tsBodyRegular(colors.muted, 12.5),
              ),
              if (game.price != null || game.boughtOnSale) ...[
                const SizedBox(height: 2),
                Text(
                  [
                    if (game.price != null)
                      FormattedService.rupiah(game.price!),
                    if (game.boughtOnSale) 'dibeli saat diskon',
                  ].join(' · '),
                  style: tsBodyRegular(colors.muted, 12),
                ),
              ],
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                child: Row(
                  children: [
                    for (final s in GameStatus.values)
                      Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: SkewChip(
                          label: s.label,
                          selected: game.status == s,
                          fontSize: 10.5,
                          onTap: game.status == s
                              ? null
                              : () =>
                                    bloc.add(GameDetailEvent.statusChanged(s)),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                      child: _Stat(
                        value: FormattedService.hoursNumber(game.totalMinutes),
                        label: 'JAM MAIN',
                      ),
                    ),
                    VerticalDivider(color: colors.line, width: 1, thickness: 1),
                    Expanded(
                      child: _Stat(
                        value: '${game.progress}%',
                        label: 'PROGRES',
                        highlight: true,
                      ),
                    ),
                    VerticalDivider(color: colors.line, width: 1, thickness: 1),
                    Expanded(
                      child: InkWell(
                        onTap: () => _editRating(context),
                        child: _Stat(
                          value: game.rating == null ? '-' : '${game.rating},0',
                          label: 'RATING',
                          trailing: Icon(
                            IconsThemes.star,
                            size: 20,
                            color: context.accentText,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              _ProgressBlock(game: game),
              if (game.progressNote != null &&
                  game.progressNote!.isNotEmpty) ...[
                const SizedBox(height: 22),
                _Section('Catatan terakhir'),
                Text(
                  game.progressNote!,
                  style: tsBodyRegular(cs.onSurface, 14),
                ),
              ],
              if (game.note != null && game.note!.isNotEmpty) ...[
                const SizedBox(height: 22),
                _Section('Catatan'),
                Text(game.note!, style: tsBodyRegular(colors.muted, 14)),
              ],
              const SizedBox(height: 22),
              _Section('Rating & ulasan'),
              InkWell(
                onTap: () => _editRating(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StarRating(rating: game.rating, size: 22),
                      const SizedBox(height: 6),
                      Text(
                        game.review?.isNotEmpty == true
                            ? game.review!
                            : 'Ketuk untuk memberi rating dan ulasan.',
                        style: tsBodyRegular(
                          game.review?.isNotEmpty == true
                              ? cs.onSurface
                              : colors.muted,
                          13.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              _Section('Riwayat sesi'),
              if (state.sessions.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    'Belum ada sesi. Tekan Catat Sesi setelah bermain.',
                    style: tsBodyRegular(colors.muted, 13),
                  ),
                )
              else
                for (final s in state.sessions)
                  _SessionRow(
                    session: s,
                    onConfirmDelete: () => _confirmDeleteSession(context),
                    onDelete: () {
                      if (s.id != null) {
                        bloc.add(GameDetailEvent.sessionDeleted(s.id!));
                      }
                    },
                  ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.55),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: ColorsResources.offWhite, size: 22),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.value,
    required this.label,
    this.highlight = false,
    this.trailing,
  });

  final String value;
  final String label;
  final bool highlight;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final muted = Theme.of(context).extension<AppColors>()!.muted;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tsDisplayBlack(
                    highlight ? ColorsResources.yellow : cs.onSurface,
                    28,
                  ),
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 6), trailing!],
            ],
          ),
          Text(label, style: tsOverline(muted)),
        ],
      ),
    );
  }
}

class _ProgressBlock extends StatelessWidget {
  const _ProgressBlock({required this.game});

  final GameEntity game;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final hasChapters =
        game.currentChapter != null && game.totalChapters != null;
    final left = game.chaptersLeft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              hasChapters
                  ? 'Bab ${game.currentChapter} dari ${game.totalChapters}'
                  : 'Progres game',
              style: tsBodySemiBold(cs.onSurface, 14),
            ),
            const Spacer(),
            Text(
              hasChapters ? '$left bab lagi' : '${game.progress}%',
              style: tsBodyRegular(colors.muted, 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(1),
          child: LinearProgressIndicator(
            value: game.progress / 100,
            minHeight: 8,
            backgroundColor: colors.cardAlt,
          ),
        ),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: tsHeadingExtraBold(Theme.of(context).colorScheme.onSurface, 14),
      ),
    );
  }
}

class _SessionRow extends StatelessWidget {
  const _SessionRow({
    required this.session,
    required this.onConfirmDelete,
    required this.onDelete,
  });

  final PlaySessionEntity session;
  final Future<bool> Function() onConfirmDelete;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final fromSteam = session.source == PlaySessionEntity.sourceSteam;

    return Dismissible(
      key: ValueKey('session-${session.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => onConfirmDelete(),
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 16),
        color: ColorsResources.statusRed,
        child: const Icon(
          Icons.delete_outline_rounded,
          color: ColorsResources.offWhite,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: cs.surface,
          border: Border(bottom: BorderSide(color: colors.line)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    FormattedService.dateShort(session.date),
                    style: tsBodyMedium(cs.onSurface, 14),
                  ),
                  if (fromSteam)
                    Text('Impor dari Steam', style: tsCaption(colors.muted))
                  else if (session.note != null && session.note!.isNotEmpty)
                    Text(
                      session.note!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tsCaption(colors.muted),
                    ),
                ],
              ),
            ),
            Text(
              FormattedService.durationShort(session.durationMinutes),
              style: tsHeadingExtraBold(context.accentText, 15),
            ),
          ],
        ),
      ),
    );
  }
}
