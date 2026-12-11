import 'package:flutter/material.dart';

import '../../../../../../common/common_button.dart';
import '../../../../../../common/common_star_rating.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';

class RatingResult {
  const RatingResult({this.rating, this.review});

  final int? rating;
  final String? review;
}

class RatingDialog extends StatefulWidget {
  const RatingDialog({super.key, this.initialRating, this.initialReview});

  final int? initialRating;
  final String? initialReview;

  static Future<RatingResult?> show(
    BuildContext context, {
    int? rating,
    String? review,
  }) {
    return showDialog<RatingResult>(
      context: context,
      builder: (_) =>
          RatingDialog(initialRating: rating, initialReview: review),
    );
  }

  @override
  State<RatingDialog> createState() => _RatingDialogState();
}

class _RatingDialogState extends State<RatingDialog> {
  late int? _rating = widget.initialRating;
  late final TextEditingController _review = TextEditingController(
    text: widget.initialReview ?? '',
  );

  @override
  void dispose() {
    _review.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final muted = Theme.of(context).extension<AppColors>()!.muted;
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('RATING & ULASAN', style: tsDisplayBlack(cs.onSurface, 20)),
            const SizedBox(height: 14),
            Center(
              child: StarRating(
                rating: _rating,
                size: 38,
                onChanged: (v) => setState(() => _rating = v),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _review,
              minLines: 2,
              maxLines: 4,
              cursorColor: ColorsResources.yellow,
              style: tsBodyMedium(cs.onSurface, 14),
              decoration: InputDecoration(
                labelText: 'Ulasan singkat (opsional)',
                hintText: 'Apa yang paling kamu ingat dari game ini?',
                hintStyle: tsBodyRegular(muted, 13),
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                if (widget.initialRating != null)
                  Expanded(
                    child: SkewButton(
                      label: 'Hapus',
                      variant: SkewButtonVariant.text,
                      height: 44,
                      fontSize: 12,
                      onPressed: () => Navigator.of(context)
                          .pop(const RatingResult(rating: null, review: null)),
                    ),
                  ),
                Expanded(
                  child: SkewButton(
                    label: 'Batal',
                    variant: SkewButtonVariant.text,
                    height: 44,
                    fontSize: 12,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: SkewButton(
                    label: 'Simpan',
                    height: 44,
                    fontSize: 12,
                    onPressed: _rating == null
                        ? null
                        : () => Navigator.of(context).pop(
                            RatingResult(rating: _rating, review: _review.text),
                          ),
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
