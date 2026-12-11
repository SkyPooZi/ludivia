enum StatsRange {
  week('7 Hari', '7 hari sebelumnya'),
  month('30 Hari', '30 hari sebelumnya'),
  year('Tahun Ini', 'tahun lalu');

  const StatsRange(this.label, this.previousLabel);

  final String label;
  final String previousLabel;
}
