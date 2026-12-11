import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../common/common_text_field.dart';
import '../../../../../../common/common_skew_chip.dart';
import '../../../../../../core/helper/snackbar.dart';
import '../../../../../../core/helper/validate_helper.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../domain/entities/game_entity.dart';
import '../../../../domain/entities/game_status.dart';
import '../../../../../../common/common_game_cover.dart';
import '../bloc/game_form/game_form_bloc.dart';
import '../shimmer/game_form_shimmer.dart';

const List<String> kPlatforms = [
  'PC · Steam',
  'PC · Epic Games',
  'PC · GOG',
  'PC · Lainnya',
  'PlayStation 5',
  'PlayStation 4',
  'Xbox',
  'Nintendo Switch',
  'Mobile',
  'Lainnya',
];

class GameFormScreen extends StatefulWidget {
  final int? id;

  const GameFormScreen({super.key, this.id});

  @override
  State<GameFormScreen> createState() => _GameFormScreenState();
}

class _GameFormScreenState extends State<GameFormScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) {
        context.read<GameFormBloc>().add(
          GameFormEvent.started(gameId: widget.id),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GameFormBloc, GameFormState>(
      listenWhen: (a, b) {
        if (b is GameFormSaved) return a is! GameFormSaved;
        return b is GameFormLoaded &&
            b.errorMessage != null &&
            (a is! GameFormLoaded || a.errorId != b.errorId);
      },
      listener: (context, state) {
        if (state is GameFormSaved) {
          SnackBarSuccess.showSuccess(
            context,
            state.isEdit ? 'Perubahan disimpan' : 'Game ditambahkan ke koleksi',
          );
          context.pop();
        } else if (state is GameFormLoaded && state.errorMessage != null) {
          SnackBarError.showError(context, state.errorMessage!);
        }
      },
      builder: (context, state) {
        return switch (state) {
          GameFormError(:final failure) => Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(failure.message)),
          ),
          GameFormLoaded(:final game, :final saving, :final loadId) =>
            _GameForm(
              key: ValueKey('${game?.id ?? 'new'}-$loadId'),
              initial: game,
              saving: saving,
            ),
          GameFormSaved() => const Scaffold(),
          _ => const Scaffold(body: SafeArea(child: GameFormShimmer())),
        };
      },
    );
  }
}

class _GameForm extends StatefulWidget {
  const _GameForm({super.key, this.initial, required this.saving});

  final GameEntity? initial;
  final bool saving;

  @override
  State<_GameForm> createState() => _GameFormState();
}

class _GameFormState extends State<_GameForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _genre;
  late final TextEditingController _price;
  late final TextEditingController _note;
  late final TextEditingController _chapter;
  late final TextEditingController _totalChapters;
  late final TextEditingController _purchaseDateText;

  late String? _platform;
  late GameStatus _status;
  late bool _onSale;
  DateTime? _purchaseDate;
  String? _coverPath;
  String? _pickedCoverSource;
  bool _removeCover = false;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final g = widget.initial;
    _title = TextEditingController(text: g?.title ?? '');
    _genre = TextEditingController(text: g?.genre ?? '');
    _price = TextEditingController(text: g?.price?.toString() ?? '');
    _note = TextEditingController(text: g?.note ?? '');
    _chapter = TextEditingController(text: g?.currentChapter?.toString() ?? '');
    _totalChapters = TextEditingController(
      text: g?.totalChapters?.toString() ?? '',
    );
    _purchaseDateText = TextEditingController(
      text: g?.purchaseDate == null
          ? ''
          : FormattedService.dateFull(g!.purchaseDate!),
    );
    _platform = g?.platform;
    _status = g?.status ?? GameStatus.belumMain;
    _onSale = g?.boughtOnSale ?? false;
    _purchaseDate = g?.purchaseDate;
    _coverPath = g?.coverPath;
  }

  @override
  void dispose() {
    _title.dispose();
    _genre.dispose();
    _price.dispose();
    _note.dispose();
    _chapter.dispose();
    _totalChapters.dispose();
    _purchaseDateText.dispose();
    super.dispose();
  }

  Future<void> _pickCover() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Pilih dari galeri'),
              onTap: () => Navigator.pop(ctx, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Ambil dengan kamera'),
              onTap: () => Navigator.pop(ctx, 'camera'),
            ),
            if (_coverPath != null || _pickedCoverSource != null)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded),
                title: const Text('Hapus cover'),
                onTap: () => Navigator.pop(ctx, 'remove'),
              ),
          ],
        ),
      ),
    );
    if (choice == null) return;
    if (choice == 'remove') {
      setState(() {
        _pickedCoverSource = null;
        _coverPath = null;
        _removeCover = true;
      });
      return;
    }
    try {
      final file = await ImagePicker().pickImage(
        source: choice == 'camera' ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 900,
        imageQuality: 85,
      );
      if (file != null) {
        setState(() {
          _pickedCoverSource = file.path;
          _removeCover = false;
        });
      }
    } catch (_) {
      if (mounted) {
        SnackBarError.showError(context, 'Tidak bisa membuka gambar.');
      }
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _purchaseDate ?? now,
      firstDate: DateTime(2000),
      lastDate: now,
      locale: const Locale('id', 'ID'),
    );
    if (picked != null) {
      setState(() {
        _purchaseDate = picked;
        _purchaseDateText.text = FormattedService.dateFull(picked);
      });
    }
  }

  int? _intOrNull(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : int.tryParse(t);
  }

  void _submit() {
    if (widget.saving) return;
    if (!_formKey.currentState!.validate()) return;

    final base = widget.initial;
    final status = _status;
    final draft = GameEntity(
      id: base?.id,
      title: _title.text.trim(),
      platform: _platform ?? '',
      genre: _genre.text.trim().isEmpty ? null : _genre.text.trim(),
      status: status,
      progress: status == GameStatus.tamat ? 100 : (base?.progress ?? 0),
      progressNote: base?.progressNote,
      rating: base?.rating,
      review: base?.review,
      note: _note.text.trim().isEmpty ? null : _note.text.trim(),
      createdAt: base?.createdAt ?? DateTime.now(),
      purchaseDate: _purchaseDate,
      price: _intOrNull(_price),
      boughtOnSale: _onSale,
      coverPath: _removeCover ? null : _coverPath,
      coverUrl: _removeCover ? null : base?.coverUrl,
      currentChapter: _intOrNull(_chapter),
      totalChapters: _intOrNull(_totalChapters),
      steamAppId: base?.steamAppId,
    );
    context.read<GameFormBloc>().add(
      GameFormEvent.submitted(
        draft: draft,
        newCoverSourcePath: _pickedCoverSource,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        _isEdit ? 'EDIT GAME' : 'TAMBAH GAME',
                        style: tsDisplayBlack(cs.onSurface, 20),
                      ),
                    ),
                    TextButton(
                      onPressed: widget.saving ? null : _submit,
                      child: widget.saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              'SIMPAN',
                              style: tsLabelBold(
                                context.accentText,
                                15,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _CoverPicker(
                      title: _title.text,
                      coverPath: _coverPath,
                      pickedPath: _pickedCoverSource,
                      onTap: _pickCover,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Opsional. Tanpa cover, Ludivia membuat sampul dari judul game.',
                          style: tsBodyRegular(colors.muted, 12.5),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                CommonTextField(
                  label: 'Judul game',
                  controller: _title,
                  validator: ValidateHelper.title,
                  textInputAction: TextInputAction.next,
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _platform,
                  isExpanded: true,
                  icon: const Icon(IconsThemes.chevronDown),
                  dropdownColor: colors.card,
                  style: tsBodyMedium(cs.onSurface, 15),
                  decoration: const InputDecoration(
                    labelText: 'Platform',
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                  ),
                  hint: Text(
                    'Pilih platform',
                    style: tsBodyRegular(colors.muted, 15),
                  ),
                  validator: ValidateHelper.platform,
                  items: [
                    for (final p in {...kPlatforms, ?_platform})
                      DropdownMenuItem(value: p, child: Text(p)),
                  ],
                  onChanged: (v) => setState(() => _platform = v),
                ),
                const SizedBox(height: 16),
                CommonTextField(
                  label: 'Genre',
                  hint: 'Contoh: JRPG, Roguelike',
                  controller: _genre,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 20),
                Text('STATUS AWAL', style: tsOverline(colors.muted)),
                const SizedBox(height: 8),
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
                            selected: _status == s,
                            selectedColor: ColorsResources.offWhite,
                            fontSize: 10.5,
                            onTap: () => setState(() => _status = s),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextField(
                        label: 'Tanggal beli',
                        readOnly: true,
                        controller: _purchaseDateText,
                        suffixIcon: const Icon(IconsThemes.calendar, size: 20),
                        onTap: _pickDate,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CommonTextField(
                        label: 'Harga beli',
                        controller: _price,
                        prefixText: 'Rp ',
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) => ValidateHelper.optionalPositiveInt(
                          v,
                          label: 'Harga',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dibeli saat diskon',
                            style: tsBodySemiBold(cs.onSurface, 15),
                          ),
                          Text(
                            'Masuk statistik beli-tapi-belum-main',
                            style: tsBodyRegular(colors.muted, 12),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _onSale,
                      onChanged: (v) => setState(() => _onSale = v),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextField(
                        label: 'Bab sekarang',
                        controller: _chapter,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CommonTextField(
                        label: 'Total bab',
                        controller: _totalChapters,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        validator: (v) {
                          final cur = int.tryParse(_chapter.text.trim());
                          final total = int.tryParse((v ?? '').trim());
                          if (cur != null && total != null && cur > total) {
                            return 'Kurang dari bab sekarang';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CommonTextField(
                  label: 'Catatan (opsional)',
                  hint: 'Kenapa beli game ini?',
                  controller: _note,
                  minLines: 3,
                  maxLines: 5,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CoverPicker extends StatelessWidget {
  const _CoverPicker({
    required this.title,
    required this.coverPath,
    required this.pickedPath,
    required this.onTap,
  });

  final String title;
  final String? coverPath;
  final String? pickedPath;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final cs = Theme.of(context).colorScheme;
    final hasImage =
        pickedPath != null || (coverPath != null && coverPath!.isNotEmpty);

    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 92,
        height: 124,
        child: hasImage
            ? Stack(
                fit: StackFit.expand,
                children: [
                  pickedPath != null
                      ? Image.file(File(pickedPath!), fit: BoxFit.cover)
                      : GameCover(
                          title: title,
                          coverPath: coverPath,
                          width: 92,
                          height: 124,
                          radius: 0,
                        ),
                  Positioned(
                    right: 4,
                    bottom: 4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      color: Colors.black.withValues(alpha: 0.6),
                      child: const Icon(
                        Icons.edit_rounded,
                        size: 14,
                        color: ColorsResources.offWhite,
                      ),
                    ),
                  ),
                ],
              )
            : CustomPaint(
                painter: _DashedBorderPainter(color: colors.muted),
                child: Container(
                  color: colors.card,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(IconsThemes.add, color: cs.onSurface),
                      const SizedBox(height: 4),
                      Text('Cover', style: tsBodyMedium(cs.onSurface, 12)),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    const dash = 6.0;
    const gap = 4.0;
    final rect = Rect.fromLTWH(0.75, 0.75, size.width - 1.5, size.height - 1.5);
    final path = Path()..addRect(rect);
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + dash), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) => old.color != color;
}
