import 'package:intl/intl.dart';

class FormattedService {
  static const String locale = 'id_ID';

  static String durationShort(int minutes) {
    if (minutes <= 0) return '0 m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return '$m m';
    if (m == 0) return '$h j';
    return '$h j ${m.toString().padLeft(2, '0')} m';
  }

  static String hoursNumber(int minutes) {
    final hours = minutes / 60;
    final fixed = hours.toStringAsFixed(1);
    final text = fixed.endsWith('.0')
        ? fixed.substring(0, fixed.length - 2)
        : fixed;
    return text.replaceAll('.', ',');
  }

  static String hoursLabel(int minutes) => '${hoursNumber(minutes)} jam';

  static String hoursCompact(int minutes) => '${hoursNumber(minutes)} j';

  static String dateShort(DateTime date) =>
      DateFormat('EEE, d MMM', locale).format(date);

  static String dateFull(DateTime date) =>
      DateFormat('d MMM y', locale).format(date);

  static String monthYear(DateTime date) =>
      DateFormat('MMM y', locale).format(date);

  static String sessionDateLabel(DateTime date, {DateTime? now}) {
    final today = _dateOnly(now ?? DateTime.now());
    final d = _dateOnly(date);
    final diff = today.difference(d).inDays;
    if (diff == 0) return 'Hari ini, ${dateShort(d)}';
    if (diff == 1) return 'Kemarin, ${dateShort(d)}';
    return dateShort(d);
  }

  static String lastPlayedLabel(DateTime? date, {DateTime? now}) {
    if (date == null) return 'belum dibuka';
    final today = _dateOnly(now ?? DateTime.now());
    final diff = today.difference(_dateOnly(date)).inDays;
    if (diff <= 0) return 'hari ini';
    if (diff == 1) return 'kemarin';
    if (diff < 7) return '$diff hari lalu';
    if (diff < 30) return '${diff ~/ 7} minggu lalu';
    return dateFull(date);
  }

  static String rupiah(int amount) {
    return NumberFormat.currency(
      locale: locale,
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(amount);
  }

  static String ageShort(DateTime from, {DateTime? now}) {
    final end = _dateOnly(now ?? DateTime.now());
    final start = _dateOnly(from);
    var months = (end.year - start.year) * 12 + (end.month - start.month);
    if (end.day < start.day) months -= 1;
    if (months < 0) months = 0;
    if (months == 0) {
      final days = end.difference(start).inDays;
      return '${days < 0 ? 0 : days} HARI';
    }
    final years = months ~/ 12;
    final rest = months % 12;
    if (years == 0) return '$rest BLN';
    if (rest == 0) return '$years THN';
    return '$years THN $rest BLN';
  }

  static String ageSentence(DateTime from, {DateTime? now}) {
    final end = _dateOnly(now ?? DateTime.now());
    final start = _dateOnly(from);
    final months = (end.year - start.year) * 12 + (end.month - start.month);
    if (months <= 0) {
      final days = end.difference(start).inDays;
      if (days <= 0) return 'hari ini';
      return '$days hari lalu';
    }
    if (months >= 24) return '${months ~/ 12} tahun lalu';
    return '$months bulan lalu';
  }

  static String platformShort(String platform) {
    switch (platform) {
      case 'PlayStation 5':
        return 'PS5';
      case 'PlayStation 4':
        return 'PS4';
      case 'Nintendo Switch':
        return 'Switch';
      default:
        return platform;
    }
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  static String isoDate(DateTime d) => DateFormat('yyyy-MM-dd').format(d);
}
