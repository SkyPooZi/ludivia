import 'package:flutter/material.dart';

const String kFontFamily = 'Poppins';

TextStyle _poppins(
  Color color,
  FontWeight weight,
  double size, {
  bool italic = false,
  double? height,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily: kFontFamily,
    color: color,
    fontWeight: weight,
    fontSize: size,
    fontStyle: italic ? FontStyle.italic : FontStyle.normal,
    height: height,
    letterSpacing: letterSpacing,
  );
}

TextStyle tsDisplayBlack(Color color, double size) =>
    _poppins(color, FontWeight.w900, size, italic: true, height: 1.05);

TextStyle tsHeadingExtraBold(Color color, double size) =>
    _poppins(color, FontWeight.w800, size, italic: true, height: 1.15);

TextStyle tsLabelBold(Color color, double size) =>
    _poppins(color, FontWeight.w700, size, italic: true, height: 1.1);

TextStyle tsBodyRegular(Color color, double size) =>
    _poppins(color, FontWeight.w400, size, height: 1.35);

TextStyle tsBodyMedium(Color color, double size) =>
    _poppins(color, FontWeight.w500, size, height: 1.35);

TextStyle tsBodySemiBold(Color color, double size) =>
    _poppins(color, FontWeight.w600, size, height: 1.3);

TextStyle tsBodyBold(Color color, double size) =>
    _poppins(color, FontWeight.w700, size, height: 1.3);

TextStyle tsCaption(Color color) =>
    _poppins(color, FontWeight.w400, 12, height: 1.3);

TextStyle tsOverline(Color color) =>
    _poppins(color, FontWeight.w600, 10, letterSpacing: 0.8, height: 1.2);
