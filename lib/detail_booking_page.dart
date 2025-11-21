import 'package:flutter/material.dart';
import '../models/booking.dart';

class DetailBookingPage extends StatelessWidget {
  final Booking booking;
  const DetailBookingPage({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ringkasan Pemesanan")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Icon(Icons.local_car_wash, size: 80, color: Colors.blue),
            const SizedBox(height: 20),
            Text(
              booking.namaKendaraan,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("No Pesanan: #${booking.id ?? '-'}"),
            Text("No Plat: ${booking.noPlat}"),
            const SizedBox(height: 16),
            const Text("Waktu Diperkirakan: 2-4 Jam"),
            const SizedBox(height: 8),
            const Text("Harga: Rp 180.000"),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("SELESAI"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
