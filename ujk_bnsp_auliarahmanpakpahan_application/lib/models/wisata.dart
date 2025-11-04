class Wisata {
  final String nama;
  final String kota;
  final String kategori;
  bool favorit;

  Wisata({
    required this.nama,
    required this.kota,
    this.kategori = "Umum",
    this.favorit = false,
  });
}
