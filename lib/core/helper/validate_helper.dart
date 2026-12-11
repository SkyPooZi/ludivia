class ValidateHelper {
  static String? requiredText(String? value, String label) {
    if (value == null || value.trim().isEmpty) return '$label wajib diisi';
    return null;
  }

  static String? title(String? value) => requiredText(value, 'Judul game');

  static String? platform(String? value) => requiredText(value, 'Platform');

  static String? optionalPositiveInt(String? value, {String label = 'Nilai'}) {
    if (value == null || value.trim().isEmpty) return null;
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed < 0) return '$label harus berupa angka';
    return null;
  }

  static bool isValidDuration(int minutes) => minutes > 0;

  static bool isValidProgress(int progress) => progress >= 0 && progress <= 100;

  static bool isValidRating(int rating) => rating >= 1 && rating <= 5;

  static String? game({
    required String title,
    required String platform,
    required int progress,
    num? price,
    int? currentChapter,
    int? totalChapters,
  }) {
    if (ValidateHelper.title(title) != null) return 'Judul game wajib diisi';
    if (ValidateHelper.platform(platform) != null) {
      return 'Platform wajib dipilih';
    }
    if (price != null && price < 0) return 'Harga tidak boleh negatif';
    final cur = currentChapter;
    final total = totalChapters;
    if ((cur != null && cur < 0) || (total != null && total < 0)) {
      return 'Bab tidak boleh negatif';
    }
    if (cur != null && total != null && cur > total) {
      return 'Bab sekarang melebihi total bab';
    }
    if (!isValidProgress(progress)) return 'Progres harus 0 sampai 100';
    return null;
  }
}
