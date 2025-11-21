class Kendaraan {
  final String id;
  final String nama;
  final String kategori;
  final int tahun;
  final String gambar;

  Kendaraan({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.tahun,
    required this.gambar,
  });

  factory Kendaraan.fromJson(Map<String, dynamic> json) {
    return Kendaraan(
      id: json['id'],
      nama: json['nama'],
      kategori: json['kategori'],
      tahun: json['tahun'],
      gambar: json['gambar'],
    );
  }
}
