import 'package:flutter/material.dart';

import '../../../../../../common/common_button.dart';
import '../../../../../../common/common_skew_chip.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';

class LogSessionResult {
  const LogSessionResult({
    required this.date,
    required this.durationMinutes,
    required this.progress,
    this.progressNote,
  });

  final DateTime date;
  final int durationMinutes;
  final int progress;
  final String? progressNote;
}

class LogSessionSheet extends StatefulWidget {
  const LogSessionSheet({
    super.key,
    required this.gameTitle,
    required this.currentProgress,
    this.currentNote,
  });

  final String gameTitle;
  final int currentProgress;
  final String? currentNote;

  static Future<LogSessionResult?> show(
    BuildContext context, {
    required String gameTitle,
    required int currentProgress,
    String? currentNote,
  }) {
    return showModalBottomSheet<LogSessionResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => LogSessionSheet(
        gameTitle: gameTitle,
        currentProgress: currentProgress,
        currentNote: currentNote,
      ),
    );
  }

  @override
  State<LogSessionSheet> createState() => _LogSessionSheetState();
}

class _LogSessionSheetState extends State<LogSessionSheet> {
  static const int _step = 15;
  static const int _max = 24 * 60;

  late int _minutes = 60;
  late double _progress = widget.currentProgress.toDouble();
  late final TextEditingController _noteController = TextEditingController(
    text: widget.currentNote ?? '',
  );
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _add(int minutes) =>
      setState(() => _minutes = (_minutes + minutes).clamp(0, _max));

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year - 5),
      lastDate: now,
      locale: const Locale('id', 'ID'),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _save() {
    Navigator.of(context).pop(
      LogSessionResult(
        date: _date,
        durationMinutes: _minutes,
        progress: _progress.round(),
        progressNote: _noteController.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colors.line,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('CATAT SESI', style: tsDisplayBlack(cs.onSurface, 26)),
            const SizedBox(height: 2),
            Text(
              widget.gameTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: tsBodyRegular(colors.muted, 13),
            ),
            const SizedBox(height: 20),
            Text('DURASI', style: tsOverline(colors.muted)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _RoundButton(
                  icon: Icons.remove_rounded,
                  filled: false,
                  onTap: _minutes > 0 ? () => _add(-_step) : null,
                ),
                Text(
                  FormattedService.durationShort(_minutes),
                  style: tsDisplayBlack(cs.onSurface, 34),
                ),
                _RoundButton(
                  icon: Icons.add_rounded,
                  filled: true,
                  onTap: () => _add(_step),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final entry in const {
                  '+15 m': 15,
                  '+30 m': 30,
                  '+1 j': 60,
                  '+2 j': 120,
                }.entries)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: SkewChip(
                        label: entry.key,
                        selected: false,
                        style: SkewChipStyle.outlined,
                        fontSize: 10,
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        onTap: () => _add(entry.value),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('PROGRES', style: tsOverline(colors.muted)),
                const Spacer(),
                Text(
                  'dari ${widget.currentProgress}%',
                  style: tsBodyRegular(colors.muted, 12),
                ),
                const SizedBox(width: 10),
                Text(
                  '${_progress.round()}%',
                  style: tsDisplayBlack(context.accentText, 22),
                ),
              ],
            ),
            Slider(
              value: _progress,
              min: 0,
              max: 100,
              divisions: 100,
              onChanged: (v) => setState(() => _progress = v),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteController,
              cursorColor: ColorsResources.yellow,
              style: tsBodyMedium(cs.onSurface, 15),
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Sampai mana?',
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            const SizedBox(height: 14),
            InkWell(
              onTap: _pickDate,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Icon(IconsThemes.calendar, size: 22, color: cs.onSurface),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        FormattedService.sessionDateLabel(_date),
                        style: tsBodyMedium(cs.onSurface, 14),
                      ),
                    ),
                    Text(
                      'UBAH',
                      style: tsLabelBold(
                        context.accentText,
                        13,
                      ).copyWith(fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SkewButton(
                    label: 'Batal',
                    variant: SkewButtonVariant.text,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: SkewButton(
                    label: 'Simpan',
                    onPressed: _minutes > 0 ? _save : null,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.filled, this.onTap});

  final IconData icon;
  final bool filled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: filled ? ColorsResources.yellow : colors.cardAlt,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(
            icon,
            size: 26,
            color: filled ? ColorsResources.black : cs.onSurface,
          ),
        ),
      ),
    );
  }
}
