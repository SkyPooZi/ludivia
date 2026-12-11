import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_section_title.dart';
import '../../../../../../common/common_skew_chip.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../config/router.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../game/domain/entities/game_entity.dart';
import '../../../../../game/domain/entities/game_status.dart';
import '../../../../../../common/common_game_list_tile.dart';
import '../../../../domain/entities/collection_sort.dart';
import '../../../../domain/entities/collection_summary_entity.dart';
import '../bloc/collection/collection_bloc.dart';
import '../shimmer/collection_shimmer.dart';
import '../widget/continue_card.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key});

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<CollectionBloc>().add(const CollectionEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CollectionBloc, CollectionState>(
      listenWhen: (a, b) =>
          b is CollectionLoaded &&
          b.feedback != null &&
          (a is! CollectionLoaded || a.feedbackId != b.feedbackId),
      listener: (context, state) {
        if (state is CollectionLoaded && state.feedback != null) {
          SnackBarSuccess.showSuccess(context, state.feedback!);
        }
      },
      builder: (context, state) {
        final summary = state is CollectionLoaded
            ? state.summary
            : CollectionSummaryEntity.empty;
        return Scaffold(
          body: Column(
            children: [
              SlantedHeader(
                title: 'KOLEKSI',
                subtitle:
                    '${summary.totalGames} game · ${FormattedService.hoursNumber(summary.totalMinutes)} jam tercatat',
                trailing: IconButton(
                  onPressed: () => context.read<CollectionBloc>().add(
                    const CollectionEvent.searchToggled(),
                  ),
                  icon: Icon(
                    state.searching ? Icons.close_rounded : IconsThemes.search,
                    color: ColorsResources.black,
                  ),
                ),
                bottom: state.searching ? const _SearchField() : null,
              ),
              Expanded(
                child: switch (state) {
                  CollectionError(:final failure) => EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: 'Gagal memuat koleksi',
                    message: failure.message,
                    actionLabel: 'Coba lagi',
                    onAction: () => context.read<CollectionBloc>().add(
                      const CollectionEvent.started(),
                    ),
                  ),
                  final CollectionLoaded s => _LoadedContent(state: s),
                  _ => const CollectionShimmer(),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SearchField extends StatefulWidget {
  const _SearchField();

  @override
  State<_SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<_SearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<CollectionBloc>().state.search,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CollectionBloc>();
    return TextField(
      autofocus: true,
      controller: _controller,
      cursorColor: ColorsResources.black,
      style: tsBodyMedium(ColorsResources.black, 15),
      onChanged: (v) => bloc.add(CollectionEvent.searchChanged(v)),
      decoration: InputDecoration(
        hintText: 'Cari judul, genre, atau platform',
        hintStyle: tsBodyRegular(
          ColorsResources.black.withValues(alpha: 0.55),
          14,
        ),
        prefixIcon: const Icon(
          IconsThemes.search,
          color: ColorsResources.black,
        ),
        isDense: true,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: ColorsResources.black,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: ColorsResources.black, width: 2),
        ),
      ),
    );
  }
}

class _LoadedContent extends StatelessWidget {
  const _LoadedContent({required this.state});

  final CollectionLoaded state;

  void _openDetail(BuildContext context, GameEntity game) {
    if (game.id != null) context.push(Routes.gameDetailLocation(game.id!));
  }

  Future<void> _showActions(BuildContext context, GameEntity game) async {
    final bloc = context.read<CollectionBloc>();
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  game.title.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tsHeadingExtraBold(
                    Theme.of(ctx).colorScheme.onSurface,
                    16,
                  ),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Edit game'),
              onTap: () => Navigator.pop(ctx, 'edit'),
            ),
            ListTile(
              leading: const Icon(
                Icons.delete_outline_rounded,
                color: ColorsResources.statusRed,
              ),
              title: const Text(
                'Hapus game',
                style: TextStyle(color: ColorsResources.statusRed),
              ),
              onTap: () => Navigator.pop(ctx, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (choice == null || !context.mounted) return;
    if (choice == 'edit' && game.id != null) {
      context.push(Routes.gameFormLocation(editId: game.id));
    } else if (choice == 'delete' && game.id != null) {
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
      if (ok == true) bloc.add(CollectionEvent.gameDeleted(game.id!));
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CollectionBloc>();
    final colors = Theme.of(context).extension<AppColors>()!;
    final cs = Theme.of(context).colorScheme;

    final summary = state.summary;

    final showHero =
        !state.isFiltering &&
        state.continueGame != null &&
        state.games.isNotEmpty;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 0, 18),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 20),
              child: Row(
                children: [
                  _chip(context, 'Semua', null, summary.totalGames),
                  for (final s in [
                    GameStatus.sedangMain,
                    GameStatus.belumMain,
                    GameStatus.tamat,
                    GameStatus.ditinggalkan,
                  ])
                    _chip(context, s.label, s, summary.countOf(s)),
                ],
              ),
            ),
          ),
        ),
        if (showHero)
          SliverToBoxAdapter(
            child: ContinueCard(
              game: state.continueGame!,
              onTap: () => _openDetail(context, state.continueGame!),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 18),
            child: SectionTitle(
              state.search.trim().isNotEmpty ? 'Hasil pencarian' : 'Semua game',
              trailing: PopupMenuButton<CollectionSort>(
                initialValue: state.sort,
                color: colors.card,
                onSelected: (v) => bloc.add(CollectionEvent.sortChanged(v)),
                itemBuilder: (_) => [
                  for (final s in CollectionSort.values)
                    PopupMenuItem(value: s, child: Text(s.label)),
                ],
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.sort.label,
                      style: tsBodyMedium(cs.onSurface, 12.5),
                    ),
                    const SizedBox(width: 2),
                    Icon(IconsThemes.chevronDown, color: cs.onSurface),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (state.games.isEmpty)
          SliverFillRemaining(hasScrollBody: false, child: _emptyState(context))
        else
          SliverList.builder(
            itemCount: state.games.length,
            itemBuilder: (context, i) {
              final game = state.games[i];
              return GameListTile(
                game: game,
                onTap: () => _openDetail(context, game),
                onLongPress: () => _showActions(context, game),
              );
            },
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }

  Widget _chip(
    BuildContext context,
    String label,
    GameStatus? status,
    int count,
  ) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SkewChip(
        label: label,
        count: count,
        selected: state.filter == status,
        onTap: () => context.read<CollectionBloc>().add(
          CollectionEvent.filterChanged(status),
        ),
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    if (state.search.trim().isNotEmpty) {
      return EmptyState(
        icon: IconsThemes.search,
        title: 'Tidak ada hasil',
        message: 'Tidak ada game yang cocok dengan "${state.search.trim()}".',
      );
    }
    if (state.filter != null) {
      return EmptyState(
        icon: Icons.inbox_outlined,
        title: 'Belum ada game',
        message: 'Tidak ada game berstatus ${state.filter!.label}.',
      );
    }
    return EmptyState(
      icon: Icons.sports_esports_outlined,
      title: 'Koleksi masih kosong',
      message: 'Tambahkan game pertamamu dan mulai pantau backlog.',
      actionLabel: 'Tambah game',
      onAction: () => context.push(Routes.gameFormLocation()),
    );
  }
}
