import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../common/bloc/theme/theme_cubit.dart';
import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_section_title.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../config/router.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../domain/entities/profile_entity.dart';
import '../bloc/profile/profile_bloc.dart';
import '../shimmer/profile_shimmer.dart';
import '../widget/profile_menu_tile.dart';
import '../widget/profile_stat_box.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<ProfileBloc>().add(const ProfileEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileBloc, ProfileState>(
          listenWhen: (a, b) =>
              b is ProfileLoaded &&
              b.feedback != null &&
              (a is! ProfileLoaded || a.feedbackId != b.feedbackId),
          listener: (context, state) {
            if (state is! ProfileLoaded || state.feedback == null) return;
            if (state.feedbackIsError) {
              SnackBarError.showError(context, state.feedback!);
            } else {
              SnackBarSuccess.showSuccess(context, state.feedback!);
            }
          },
        ),
        BlocListener<ProfileBloc, ProfileState>(
          listenWhen: (a, b) =>
              b is ProfileLoaded &&
              (a is! ProfileLoaded || a.exportToken != b.exportToken),
          listener: (context, state) {
            if (state is! ProfileLoaded) return;
            final path = state.exportPath;
            if (path == null || state.exportToken == 0) return;
            SharePlus.instance.share(
              ShareParams(
                files: [XFile(path, mimeType: 'text/csv')],
                subject: 'Koleksi Ludivia',
              ),
            );
          },
        ),
      ],
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return Scaffold(
            body: Column(
              children: [
                const SlantedHeader(
                  title: 'PROFIL',
                  subtitle: 'Pengaturan & data kamu',
                ),
                Expanded(
                  child: switch (state) {
                    ProfileError(:final failure) => EmptyState(
                      icon: Icons.error_outline_rounded,
                      title: 'Profil gagal dimuat',
                      message: failure.message,
                      actionLabel: 'Coba lagi',
                      onAction: () => context.read<ProfileBloc>().add(
                        const ProfileEvent.started(),
                      ),
                    ),
                    ProfileLoaded(:final profile, :final exporting) =>
                      _ProfileContent(profile: profile, exporting: exporting),
                    _ => const ProfileShimmer(),
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ProfileContent extends StatelessWidget {
  const _ProfileContent({required this.profile, required this.exporting});

  final ProfileEntity profile;
  final bool exporting;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final themeMode = context.watch<ThemeCubit>().state.themeMode;
    final bloc = context.read<ProfileBloc>();
    final since = profile.shelfSince;

    return ListView(
      padding: const EdgeInsets.only(bottom: 120),
      children: [
        const SizedBox(height: 4),
        _Identity(profile: profile, since: since),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 22),
          child: Row(
            children: [
              Expanded(
                child: ProfileStatBox(
                  value: FormattedService.hoursNumber(profile.totalMinutes),
                  label: 'JAM',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ProfileStatBox(
                  value: '${profile.finishedCount}',
                  label: 'TAMAT',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ProfileStatBox(
                  value: '${profile.completionPercent}%',
                  label: 'SELESAI',
                ),
              ),
            ],
          ),
        ),
        const SectionTitle('Pengaturan'),
        ProfileMenuTile(
          icon: Icons.flag_outlined,
          title: 'Target main mingguan',
          value:
              '${FormattedService.hoursNumber(profile.weeklyMinutes)} / ${profile.weeklyTargetHours} jam minggu ini',
          onTap: () => _editTarget(context, profile.weeklyTargetHours),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(70, 0, 20, 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: profile.weeklyProgress,
              minHeight: 5,
              backgroundColor: colors.line,
              color: ColorsResources.yellow,
            ),
          ),
        ),
        ProfileMenuTile(
          icon: Icons.notifications_none_rounded,
          title: 'Pengingat backlog',
          value: 'Tiap Jumat, 20.00',
          onTap: () =>
              bloc.add(ProfileEvent.reminderToggled(!profile.reminderEnabled)),
          trailing: Switch(
            value: profile.reminderEnabled,
            onChanged: (v) => bloc.add(ProfileEvent.reminderToggled(v)),
          ),
        ),
        ProfileMenuTile(
          icon: Icons.contrast_rounded,
          title: 'Tema',
          value: ThemeCubit.label(themeMode),
          onTap: () => _pickTheme(context, themeMode),
        ),
        const SizedBox(height: 14),
        const SectionTitle('Data'),
        ProfileMenuTile(
          icon: Icons.ios_share_rounded,
          title: 'Ekspor koleksi',
          value: 'Simpan semua game sebagai file CSV',
          loading: exporting,
          onTap: () => bloc.add(const ProfileEvent.exportRequested()),
        ),
        ProfileMenuTile(
          icon: Icons.cloud_upload_outlined,
          title: 'Cadangkan data',
          value: profile.lastBackupAt == null
              ? 'Firebase · belum pernah dicadangkan'
              : 'Terakhir ${FormattedService.dateShort(profile.lastBackupAt!)}',
          onTap: () => context.push(Routes.backupPath),
        ),
        ProfileMenuTile(
          icon: Icons.sports_esports_outlined,
          title: 'Impor dari Steam',
          value: profile.steamLinked ? 'Akun terhubung' : 'Belum terhubung',
          onTap: () => context.push(Routes.steamPath),
        ),
        const SizedBox(height: 14),
        const SectionTitle('Lainnya'),
        ProfileMenuTile(
          icon: Icons.info_outline_rounded,
          title: 'Tentang Ludivia',
          onTap: () => _about(context),
        ),
        const SizedBox(height: 24),
        Center(
          child: Text(
            'Ludivia 1.0 · Tim Rongawi Kuno',
            style: tsCaption(cs.onSurface.withValues(alpha: 0.45)),
          ),
        ),
      ],
    );
  }

  Future<void> _editTarget(BuildContext context, int current) async {
    final bloc = context.read<ProfileBloc>();
    final result = await showDialog<int>(
      context: context,
      builder: (_) => _TargetDialog(initial: current),
    );
    if (result != null && result != current) {
      bloc.add(ProfileEvent.weeklyTargetChanged(result));
    }
  }

  Future<void> _pickTheme(BuildContext context, ThemeMode current) async {
    final cubit = context.read<ThemeCubit>();
    final result = await showDialog<ThemeMode>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Tema aplikasi'),
        children: [
          for (final mode in ThemeMode.values)
            ListTile(
              title: Text(ThemeCubit.label(mode)),
              trailing: mode == current
                  ? Icon(Icons.check_rounded, color: context.accentText)
                  : null,
              onTap: () => Navigator.of(dialogContext).pop(mode),
            ),
        ],
      ),
    );
    if (result != null) await cubit.setThemeMode(result);
  }

  void _about(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Ludivia',
      applicationVersion: '1.0',
      applicationLegalese:
          'Game Collection & Backlog Tracker\nTim Rongawi Kuno',
    );
  }
}

class _Identity extends StatelessWidget {
  const _Identity({required this.profile, required this.since});

  final ProfileEntity profile;
  final DateTime? since;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
      child: Row(
        children: [
          Transform(
            transform: Matrix4.skewX(-0.2),
            alignment: Alignment.center,
            child: Container(
              width: 72,
              height: 72,
              alignment: Alignment.center,
              color: ColorsResources.yellow,
              child: Transform(
                transform: Matrix4.skewX(0.2),
                alignment: Alignment.center,
                child: Text(
                  profile.initials,
                  style: tsDisplayBlack(ColorsResources.black, 26),
                ),
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        profile.displayName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: tsHeadingExtraBold(cs.onSurface, 20),
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () => _editName(context),
                      icon: Icon(
                        Icons.edit_outlined,
                        size: 18,
                        color: colors.muted,
                      ),
                    ),
                  ],
                ),
                Text(
                  since == null
                      ? 'Rak masih kosong'
                      : 'Rak sejak ${FormattedService.monthYear(since!)}',
                  style: tsBodyRegular(colors.muted, 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _editName(BuildContext context) async {
    final bloc = context.read<ProfileBloc>();
    final result = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(initial: profile.displayName),
    );
    if (result != null && result.trim().isNotEmpty) {
      bloc.add(ProfileEvent.nameChanged(result));
    }
  }
}

class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});

  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.initial,
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nama kamu'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLength: 30,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(hintText: 'Nama tampilan'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _controller.text),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}

class _TargetDialog extends StatefulWidget {
  const _TargetDialog({required this.initial});

  final int initial;

  @override
  State<_TargetDialog> createState() => _TargetDialogState();
}

class _TargetDialogState extends State<_TargetDialog> {
  late double _value = widget.initial.toDouble();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Target main mingguan'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${_value.round()} jam / minggu',
            style: tsHeadingExtraBold(
              Theme.of(context).colorScheme.onSurface,
              20,
            ),
          ),
          Slider(
            value: _value,
            min: 1,
            max: 40,
            divisions: 39,
            label: '${_value.round()}',
            onChanged: (v) => setState(() => _value = v),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, _value.round()),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
