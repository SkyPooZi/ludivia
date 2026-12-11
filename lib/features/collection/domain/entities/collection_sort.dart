enum CollectionSort {
  lastPlayed('Terakhir dimainkan'),
  title('Judul A-Z'),
  rating('Rating tertinggi'),
  hours('Jam main terbanyak'),
  added('Terbaru ditambahkan');

  const CollectionSort(this.label);

  final String label;
}
