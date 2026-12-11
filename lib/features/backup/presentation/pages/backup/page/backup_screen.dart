import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_button.dart';
import '../../../../../../common/common_text_field.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../../common/common_empty_state.dart';
import '../bloc/backup/backup_bloc.dart';
import '../shimmer/backup_shimmer.dart';

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<BackupBloc>().add(const BackupEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BackupBloc, BackupState>(
      listenWhen: (a, b) =>
          b is BackupLoaded &&
          b.feedback != null &&
          (a is! BackupLoaded || a.feedbackId != b.feedbackId),
      listener: (context, state) {
        if (state is! BackupLoaded || state.feedback == null) return;
        if (state.feedbackIsError) {
          SnackBarError.showError(context, state.feedback!);
        } else {
          SnackBarSuccess.showSuccess(context, state.feedback!);
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Column(
            children: [
              SlantedHeader(
                title: 'CADANGAN',
                subtitle: 'Firebase · akun & Firestore',
                trailing: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(
                    IconsThemes.back,
                    color: ColorsResources.black,
                  ),
                ),
              ),
              Expanded(
                child: switch (state) {
                  BackupError(:final failure) => EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: 'Gagal memuat status cadangan',
                    message: failure.message,
                    actionLabel: 'Coba lagi',
                    onAction: () => context.read<BackupBloc>().add(
                      const BackupEvent.started(),
                    ),
                  ),
                  final BackupLoaded s => ListView(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
                    children: [
                      if (!s.available)
                        const _NotConfiguredCard()
                      else if (s.user == null)
                        _AuthForm(state: s)
                      else
                        _BackupPanel(state: s),
                    ],
                  ),
                  _ => const BackupShimmer(),
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NotConfiguredCard extends StatelessWidget {
  const _NotConfiguredCard();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.card,
        border: Border(
          left: BorderSide(color: ColorsResources.yellow, width: 4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Firebase belum dikonfigurasi',
            style: tsBodyBold(cs.onSurface, 15),
          ),
          const SizedBox(height: 8),
          Text(
            'Cadangan cloud bersifat opsional. Semua fitur lain tetap jalan offline '
            'dengan data lokal. Untuk mengaktifkannya:',
            style: tsBodyRegular(cs.onSurface, 13),
          ),
          const SizedBox(height: 12),
          for (final (i, step) in const [
            'Buat project di console.firebase.google.com, aktifkan Authentication (Email/Password) dan Cloud Firestore.',
            'Jalankan: dart pub global activate flutterfire_cli',
            'Jalankan di folder project: flutterfire configure',
            'Build ulang aplikasi.',
          ].indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${i + 1}.', style: tsBodyBold(context.accentText, 13)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(step, style: tsBodyRegular(cs.onSurface, 13)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _AuthForm extends StatefulWidget {
  const _AuthForm({required this.state});

  final BackupLoaded state;

  @override
  State<_AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<_AuthForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _register = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final bloc = context.read<BackupBloc>();
    bloc.add(
      _register
          ? BackupEvent.registerSubmitted(_email.text, _password.text)
          : BackupEvent.signInSubmitted(_email.text, _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final busy = widget.state.busy == BackupBusy.auth;
    final error = widget.state.errorMessage;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _register ? 'Buat akun cadangan' : 'Masuk untuk mencadangkan',
            style: tsHeadingExtraBold(cs.onSurface, 18),
          ),
          const SizedBox(height: 6),
          Text(
            'Akun ini hanya dipakai untuk menyimpan salinan koleksi kamu di Firestore.',
            style: tsBodyRegular(cs.onSurface.withValues(alpha: 0.65), 13),
          ),
          const SizedBox(height: 20),
          CommonTextField(
            label: 'Email',
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) return 'Email wajib diisi';
              if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(t)) {
                return 'Format email tidak valid';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          CommonTextField(
            label: 'Kata sandi',
            controller: _password,
            isPassword: true,
            validator: (v) =>
                (v == null || v.length < 6) ? 'Minimal 6 karakter' : null,
          ),
          const SizedBox(height: 20),
          SkewButton(
            label: _register ? 'DAFTAR' : 'MASUK',
            loading: busy,
            onPressed: busy ? null : _submit,
          ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                error,
                style: tsBodyMedium(ColorsResources.statusRed, 13),
              ),
            ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: busy
                ? null
                : () => setState(() => _register = !_register),
            child: Text(
              _register
                  ? 'Sudah punya akun? Masuk'
                  : 'Belum punya akun? Daftar',
            ),
          ),
        ],
      ),
    );
  }
}

class _BackupPanel extends StatelessWidget {
  const _BackupPanel({required this.state});

  final BackupLoaded state;

  Future<void> _confirmRestore(BuildContext context) async {
    final bloc = context.read<BackupBloc>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pulihkan dari cadangan?'),
        content: const Text(
          'Seluruh game dan sesi di perangkat ini akan diganti dengan isi cadangan. '
          'Perubahan yang belum dicadangkan akan hilang. Foto sampul dari galeri '
          'tidak ikut tercadangkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Pulihkan'),
          ),
        ],
      ),
    );
    if (ok == true) bloc.add(const BackupEvent.restorePressed());
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final user = state.user!;
    final bloc = context.read<BackupBloc>();
    final last = state.lastBackupAt;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: colors.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MASUK SEBAGAI', style: tsOverline(colors.muted)),
              const SizedBox(height: 4),
              Text(user.email, style: tsBodyBold(cs.onSurface, 15)),
              const SizedBox(height: 10),
              Text(
                last == null
                    ? 'Belum pernah dicadangkan'
                    : 'Cadangan terakhir ${FormattedService.dateFull(last)}',
                style: tsBodyRegular(colors.muted, 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SkewButton(
          label: 'CADANGKAN SEKARANG',
          icon: Icons.cloud_upload_outlined,
          loading: state.busy == BackupBusy.uploading,
          onPressed: (state.busy != BackupBusy.none)
              ? null
              : () => bloc.add(const BackupEvent.uploadPressed()),
        ),
        const SizedBox(height: 10),
        SkewButton(
          label: 'PULIHKAN DATA',
          icon: Icons.cloud_download_outlined,
          variant: SkewButtonVariant.outlined,
          loading: state.busy == BackupBusy.restoring,
          onPressed: (state.busy != BackupBusy.none)
              ? null
              : () => _confirmRestore(context),
        ),
        const SizedBox(height: 10),
        SkewButton(
          label: 'KELUAR',
          variant: SkewButtonVariant.text,
          onPressed: (state.busy != BackupBusy.none)
              ? null
              : () => bloc.add(const BackupEvent.signOutPressed()),
        ),
        const SizedBox(height: 20),
        Text(
          'Yang dicadangkan: data game, rating, ulasan, dan seluruh sesi main. '
          'Tersimpan di Firestore pada users/<akunmu>/.',
          style: tsBodyRegular(cs.onSurface.withValues(alpha: 0.6), 12),
        ),
      ],
    );
  }
}
