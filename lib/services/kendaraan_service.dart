import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kendaraan.dart';

class KendaraanService {
  final String baseUrl =
      'https://691652f4a7a34288a27d0b74.mockapi.io/api/v1/kendaraan/data';

  Future<List<Kendaraan>> fetchKendaraan() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Kendaraan.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat data');
    }
  }
}
