import 'package:flutter/material.dart';
import '../models/kendaraan.dart';
import '../models/booking.dart';
import '../database/db_helper.dart';
import 'detail_booking_page.dart';

class BookingPage extends StatefulWidget {
  final Kendaraan? kendaraan;

  const BookingPage({super.key, this.kendaraan});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final TextEditingController namaCtrl = TextEditingController();
  final TextEditingController platCtrl = TextEditingController();

  List<Booking> bookings = [];
  bool loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.kendaraan == null) {
      _loadBookings();
    } else {
      // jika datang dari Home (kendaraan terpilih), isi field nama dengan nama kendaraan
      namaCtrl.text = widget.kendaraan!.nama;
    }
  }

  Future<void> _loadBookings() async {
    setState(() => loading = true);
    bookings = await DBHelper.instance.getBookings();
    setState(() => loading = false);
  }

  Future<void> _saveBooking() async {
    if (namaCtrl.text.isEmpty || platCtrl.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Isi semua field")));
      return;
    }

    final booking = Booking(
      namaKendaraan: namaCtrl.text,
      noPlat: platCtrl.text,
    );

    // simpan ke DB dan dapatkan id yang di-generate
    final int newId = await DBHelper.instance.insertBooking(booking);

    // set id agar muncul di detail
    booking.id = newId;

    // Tampilkan SnackBar sukses
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Pesanan berhasil disimpan")));

    // beri delay singkat supaya user melihat SnackBar, lalu pindah ke halaman detail
    await Future.delayed(const Duration(milliseconds: 500));

    // ganti halaman form dengan halaman detail (struk)
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DetailBookingPage(booking: booking)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Mode FORM (ketika ada kendaraan)
    if (widget.kendaraan != null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Pemesanan")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Image.network(
                widget.kendaraan!.gambar,
                height: 140,
                errorBuilder:
                    (_, __, ___) => const Icon(Icons.directions_car, size: 100),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: namaCtrl,
                decoration: const InputDecoration(
                  labelText: "Nama Kendaraan / Pemilik",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: platCtrl,
                decoration: const InputDecoration(
                  labelText: "Nomor Plat",
                  border: OutlineInputBorder(),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveBooking,
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Mode LIST BOOKING (ketika kendaraan == null)
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body:
          loading
              ? const Center(child: CircularProgressIndicator())
              : bookings.isEmpty
              ? const Center(child: Text("Belum ada pesanan"))
              : RefreshIndicator(
                onRefresh: _loadBookings,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: bookings.length,
                  itemBuilder: (_, i) {
                    final b = bookings[i];
                    return Card(
                      child: ListTile(
                        leading: const Icon(
                          Icons.directions_car,
                          color: Colors.blue,
                        ),
                        title: Text(b.namaKendaraan.toUpperCase()),
                        subtitle: Text("No Plat: ${b.noPlat}"),
                        trailing: ElevatedButton(
                          child: const Text("Selesai"),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailBookingPage(booking: b),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
    );
  }
}
