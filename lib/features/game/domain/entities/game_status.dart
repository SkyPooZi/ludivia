enum GameStatus {
  belumMain('BELUM_MAIN', 'Belum Main'),
  sedangMain('SEDANG_MAIN', 'Sedang Main'),
  tamat('TAMAT', 'Tamat'),
  ditinggalkan('DITINGGALKAN', 'Ditinggalkan');

  const GameStatus(this.dbValue, this.label);

  final String dbValue;
  final String label;

  static GameStatus fromDb(String? value) {
    return GameStatus.values.firstWhere(
      (e) => e.dbValue == value,
      orElse: () => GameStatus.belumMain,
    );
  }
}
