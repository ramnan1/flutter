import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:register_firebase/page_kendaraan.dart';

// Import halaman yang lain
import 'booking_page.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  final user = FirebaseAuth.instance.currentUser;
  int currentIndex = 3; // Index untuk Profile

  @override
  Widget build(BuildContext context) {
    String? nama = user?.uid ?? "Tidak ada nama";
    String? email = user?.email ?? "Tidak ada email";
    String? phone = user?.phoneNumber ?? "Tidak ada nomor";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF90CAF9), Color(0xFFE3F2FD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 60, color: Colors.black54),
              ),

              const SizedBox(height: 20),

              _buildField("Nama", nama),
              _buildField("Nomor Telepon", phone),
              _buildField("Email", email),
              _buildField("Alamat Rumah", "Belum diisi"),
              _buildField("Pekerjaan", "Mahasiswa"),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      // ----------------------------
      //         BOTTOM NAV
      // ----------------------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey.shade400,
        onTap: (index) {
          setState(() => currentIndex = index);

          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          } else if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const BookingPage()),
            );
          } else if (index == 2) {
            // 👉 Tidak melakukan navigasi (Point kosong)
            return;
          } else if (index == 3) {
            // Halaman Profile (tetap di sini)
          }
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
      ),
    );
  }

  Widget _buildField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            hintText: value,
          ),
        ),
        const SizedBox(height: 13),
      ],
    );
  }
}
