import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../common/common_button.dart';
import '../../../../../../common/common_text_field.dart';
import '../../../../../../common/common_empty_state.dart';
import '../../../../../../common/common_section_title.dart';
import '../../../../../../common/common_slanted_header.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../bloc/steam/steam_bloc.dart';
import '../shimmer/steam_shimmer.dart';

class SteamScreen extends StatefulWidget {
  const SteamScreen({super.key});

  @override
  State<SteamScreen> createState() => _SteamScreenState();
}

class _SteamScreenState extends State<SteamScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<SteamBloc>().add(const SteamEvent.started());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SteamBloc, SteamState>(
      listenWhen: (a, b) =>
          b is SteamLoaded &&
          b.feedback != null &&
          (a is! SteamLoaded || a.feedbackId != b.feedbackId),
      listener: (context, state) {
        if (state is! SteamLoaded || state.feedback == null) return;
        if (state.feedbackIsError) {
          SnackBarError.showError(context, state.feedback!);
        } else {
          SnackBarSuccess.showSuccess(context, state.feedback!);
        }
      },
      builder: (context, state) {
        if (state is SteamLoaded) return _SteamForm(state: state);
        return Scaffold(
          body: Column(
            children: [
              SlantedHeader(
                title: 'STEAM',
                subtitle: 'Impor game & jam main',
                trailing: IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(
                    IconsThemes.back,
                    color: ColorsResources.black,
                  ),
                ),
              ),
              Expanded(
                child: state is SteamError
                    ? EmptyState(
                        icon: Icons.error_outline_rounded,
                        title: 'Gagal memuat akun Steam',
                        message: state.failure.message,
                        actionLabel: 'Coba lagi',
                        onAction: () => context.read<SteamBloc>().add(
                          const SteamEvent.started(),
                        ),
                      )
                    : const SteamShimmer(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SteamForm extends StatefulWidget {
  const _SteamForm({required this.state});

  final SteamLoaded state;

  @override
  State<_SteamForm> createState() => _SteamFormState();
}

class _SteamFormState extends State<_SteamForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _keyController;

  @override
  void initState() {
    super.initState();
    final creds = widget.state.credentials;
    _idController = TextEditingController(text: creds?.steamId ?? '');
    _keyController = TextEditingController(text: creds?.apiKey ?? '');
  }

  @override
  void dispose() {
    _idController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  void _submit({required bool importAfter}) {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    context.read<SteamBloc>().add(
      SteamEvent.credentialsSubmitted(
        steamId: _idController.text,
        apiKey: _keyController.text,
        importAfter: importAfter,
      ),
    );
  }

  Future<void> _confirmDisconnect() async {
    final bloc = context.read<SteamBloc>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Putuskan akun Steam?'),
        content: const Text(
          'SteamID dan API key dihapus dari perangkat ini. Game dan jam main '
          'yang sudah diimpor tetap ada di koleksi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Putuskan'),
          ),
        ],
      ),
    );
    if (ok == true) {
      bloc.add(const SteamEvent.disconnected());
      _idController.clear();
      _keyController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;

    final state = widget.state;
    final busy = state.importing || state.saving;
    return Scaffold(
      body: Column(
        children: [
          SlantedHeader(
            title: 'STEAM',
            subtitle: 'Impor game & jam main',
            trailing: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(IconsThemes.back, color: ColorsResources.black),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
              children: [
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CommonTextField(
                        label: 'SteamID64 atau vanity URL',
                        controller: _idController,
                        hint: '7656119xxxxxxxxxx',
                        textInputAction: TextInputAction.next,
                        validator: (v) => (v == null || v.trim().isEmpty)
                            ? 'SteamID wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      CommonTextField(
                        label: 'Steam Web API key',
                        controller: _keyController,
                        hint: '32 karakter',
                        isPassword: true,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[A-Za-z0-9]'),
                          ),
                          LengthLimitingTextInputFormatter(32),
                        ],
                        validator: (v) => (v == null || v.trim().length != 32)
                            ? 'API key berisi 32 karakter'
                            : null,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SkewButton(
                  label: state.importing ? 'MENGIMPOR...' : 'SIMPAN & IMPOR',
                  icon: Icons.download_rounded,
                  loading: state.importing,
                  onPressed: busy ? null : () => _submit(importAfter: true),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: SkewButton(
                        label: 'SIMPAN',
                        variant: SkewButtonVariant.outlined,
                        height: 42,
                        fontSize: 12,
                        onPressed: busy
                            ? null
                            : () => _submit(importAfter: false),
                      ),
                    ),
                    if (state.credentials != null) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: SkewButton(
                          label: 'PUTUSKAN',
                          variant: SkewButtonVariant.outlined,
                          height: 42,
                          fontSize: 12,
                          onPressed: busy ? null : _confirmDisconnect,
                        ),
                      ),
                    ],
                  ],
                ),
                if (state.errorMessage != null)
                  _InfoCard(
                    icon: Icons.error_outline_rounded,
                    color: ColorsResources.statusRed,
                    title: 'Impor gagal',
                    message: state.errorMessage!,
                  ),
                if (state.result != null)
                  _InfoCard(
                    icon: Icons.check_circle_outline_rounded,
                    color: ColorsResources.statusGreen,
                    title: 'Impor selesai',
                    message:
                        '${state.result!.added} game baru · '
                        '${state.result!.updated} diperbarui · '
                        '${state.result!.linked} ditautkan dengan game manual',
                  ),
                if (state.lastImportAt != null && state.result == null)
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: Text(
                      'Impor terakhir ${FormattedService.dateFull(state.lastImportAt!)}',
                      style: tsBodyRegular(colors.muted, 12),
                    ),
                  ),
                const SizedBox(height: 26),
                const SectionTitle(
                  'Cara mendapatkan data',
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(height: 10),
                _Step(
                  n: 1,
                  text: 'Buka steamcommunity.com/dev/apikey, lalu buat API key (domain bebas, mis. localhost).',
                ),
                _Step(
                  n: 2,
                  text: 'SteamID64 ada di steamid.io, atau tempel link profil / vanity URL kamu.',
                ),
                _Step(
                  n: 3,
                  text: 'Di Steam, set Profile > Privacy Settings > Game details ke Public. Profil privat tidak bisa dibaca.',
                ),
                const SizedBox(height: 14),
                Text(
                  'Jam main dari Steam masuk sebagai total waktu, jadi tidak dihitung di grafik per periode. '
                  'Rating, ulasan, dan status tetap kamu isi manual dan disimpan lokal. '
                  'API key disimpan di penyimpanan lokal perangkat ini tanpa enkripsi.',
                  style: tsBodyRegular(cs.onSurface.withValues(alpha: 0.6), 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: tsBodyBold(cs.onSurface, 14)),
                const SizedBox(height: 2),
                Text(message, style: tsBodyRegular(cs.onSurface, 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.n, required this.text});

  final int n;
  final String text;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            color: ColorsResources.yellow,
            child: Text('$n', style: tsBodyBold(ColorsResources.black, 12)),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: tsBodyRegular(cs.onSurface, 13))),
        ],
      ),
    );
  }
}
