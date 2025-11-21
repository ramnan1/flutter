class Booking {
  int? id;
  String namaKendaraan;
  String noPlat;

  Booking({this.id, required this.namaKendaraan, required this.noPlat});

  factory Booking.fromMap(Map<String, dynamic> json) => Booking(
    id: json['id'] as int?,
    namaKendaraan: json['namaKendaraan'] as String,
    noPlat: json['noPlat'] as String,
  );

  Map<String, dynamic> toMap() {
    return {'id': id, 'namaKendaraan': namaKendaraan, 'noPlat': noPlat};
  }
}
