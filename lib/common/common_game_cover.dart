import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'common_scanline_overlay.dart';
import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';

class GameCover extends StatelessWidget {
  const GameCover({
    super.key,
    required this.title,
    this.coverPath,
    this.coverUrl,
    this.width = 40,
    this.height = 52,
    this.radius = 2,
    this.fontSize,
  });

  final String title;
  final String? coverPath;
  final String? coverUrl;
  final double width;
  final double height;
  final double radius;
  final double? fontSize;

  static const List<Color> palette = [
    Color(0xFF2F55D4),
    Color(0xFF6A2FA0),
    Color(0xFFC2406E),
    Color(0xFF7A5A2A),
    Color(0xFF7A2323),
    Color(0xFF3E5E96),
    Color(0xFF2B2F7A),
    Color(0xFF1E7A6B),
    Color(0xFFB5541C),
  ];

  static Color colorFor(String title) {
    var hash = 5381;
    for (final unit in title.trim().toLowerCase().codeUnits) {
      hash = ((hash << 5) + hash + unit) & 0x7fffffff;
    }
    return palette[hash % palette.length];
  }

  static const Map<String, String> _roman = {
    'II': '2',
    'III': '3',
    'IV': '4',
    'V': '5',
    'VI': '6',
    'VII': '7',
    'VIII': '8',
    'IX': '9',
    'X': '10',
  };

  static const Set<String> _stopWords = {'the', 'of', 'a', 'an', 'and', 'to'};

  static String initials(String title) {
    final cleaned = title
        .replaceAll(RegExp(r"['’`]"), '')
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
    var words = cleaned
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '?';
    if (words.length == 1) {
      final w = words.first;
      return (w.length <= 2 ? w : w.substring(0, 2)).toUpperCase();
    }
    final filtered = words
        .where((w) => !_stopWords.contains(w.toLowerCase()))
        .toList();
    if (filtered.length >= 2) words = filtered;

    final buffer = StringBuffer();
    for (final w in words.take(3)) {
      final upper = w.toUpperCase();
      if (_roman.containsKey(upper)) {
        buffer.write(_roman[upper]);
      } else if (RegExp(r'^\d+$').hasMatch(w)) {
        buffer.write(w);
      } else {
        buffer.write(upper[0]);
      }
    }
    return buffer.toString();
  }

  Widget _generated() {
    final base = colorFor(title);
    final text = initials(title);
    final size = fontSize ?? (width * (text.length >= 3 ? 0.30 : 0.38));
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: base),
        Align(
          alignment: Alignment.bottomCenter,
          child: FractionallySizedBox(
            heightFactor: 0.28,
            widthFactor: 1,
            child: ColoredBox(color: Colors.black.withValues(alpha: 0.28)),
          ),
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              text,
              maxLines: 1,
              style: tsDisplayBlack(
                ColorsResources.offWhite,
                size,
              ).copyWith(letterSpacing: -0.5),
            ),
          ),
        ),
        const ScanlineOverlay(color: Color(0x1A000000), spacing: 3),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget child;
    final path = coverPath;
    final url = coverUrl;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      child = Image.file(
        File(path),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => _generated(),
      );
    } else if (url != null && url.isNotEmpty) {
      child = CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        placeholder: (_, _) => _generated(),
        errorWidget: (_, _, _) => _generated(),
        fadeInDuration: const Duration(milliseconds: 150),
      );
    } else {
      child = _generated();
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(width: width, height: height, child: child),
    );
  }
}
