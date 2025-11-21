import 'package:flutter/material.dart';
import '../services/kendaraan_service.dart';
import '../models/kendaraan.dart';
import 'booking_page.dart';
import 'profile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final KendaraanService _service = KendaraanService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _bottomNav(context),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),
                const SizedBox(height: 20),
                _promoBanner(),
                const SizedBox(height: 20),
                _menuIcons(),
                const SizedBox(height: 20),

                // =============================
                //     LIST KENDARAAN DARI API
                // =============================
                const Text(
                  "Pilih kendaraan yang ingin dicuci",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                SizedBox(
                  height: 450,
                  child: FutureBuilder<List<Kendaraan>>(
                    future: _service.fetchKendaraan(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text("Tidak ada kendaraan"));
                      }

                      final kendaraanList = snapshot.data!;

                      return ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemCount: kendaraanList.length,
                        itemBuilder: (context, index) {
                          final k = kendaraanList[index];
                          return _kendaraanCard(k);
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =====================================
  //              HEADER
  // =====================================
  Widget _header() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hi, Selamat Siang!",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: "Cari carwash atau layanan...",
            prefixIcon: Icon(Icons.search),
            filled: true,
            fillColor: Color(0xFFF2F2F2),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  // =====================================
  //            PROMO BANNER
  // =====================================
  Widget _promoBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade400,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
        "DISKON 20%\nUntuk pemesanan quick wash",
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  // =====================================
  //               MENU
  // =====================================
  Widget _menuIcons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _menuItem(Icons.local_car_wash, "Quick wash"),
        _menuItem(Icons.shower, "Premium"),
        _menuItem(Icons.build, "Detailing"),
        _menuItem(Icons.star, "Poles"),
      ],
    );
  }

  // =====================================
  //         CARD KENDARAAN API
  // =====================================
  Widget _kendaraanCard(Kendaraan k) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => BookingPage(kendaraan: k)),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(k.gambar, height: 60, fit: BoxFit.contain),
            const SizedBox(height: 10),
            Text(k.nama, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  // =====================================
  //         BOTTOM NAVIGATION
  // =====================================
  Widget _bottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey.shade400,

      onTap: (index) {
        if (index == 1) {
          // ➜ pindah ke halaman booking SQFLite kamu
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => BookingPage()),
          );
        }
        if (index == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => Profile()));
        }

        if (index == 0) {
          // jika ingin kembali ke home
          Navigator.pop(context);
        }

        // Jika nanti kamu butuh ke Point atau Profile tinggal tambahkan
      },

      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_border),
          label: "Booking",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.card_giftcard),
          label: "Point",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: "Profile",
        ),
      ],
    );
  }
}

class _menuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  const _menuItem(this.icon, this.title);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(icon, color: Colors.blue),
        ),
        const SizedBox(height: 6),
        Text(title, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
