import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFC7A5A5),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 40),
              decoration: const BoxDecoration(
                color: Color(0xFFD2D3D5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(45), topRight: Radius.circular(45),
                  bottomLeft: Radius.circular(28), bottomRight: Radius.circular(28),
                ),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // ======================= HEADER UNGU =======================
                      Container(
                        width: double.infinity, height: 250,
                        decoration: const BoxDecoration(
                          color: Color(0xFF7A769F),
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(45), topRight: Radius.circular(45)),
                        ),
                        child: Stack(
                          children: [
                            // Dekorasi pink kiri atas
                            Positioned(
                              top: 0, left: 0,
                              child: Container(
                                width: 130, height: 110,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF49EB1),
                                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(100)),
                                ),
                              ),
                            ),
                            // TEKS "HELLO"
                            const Positioned(
                              top: 90, left: 25,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Hello!", style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold)),
                                  SizedBox(height: 4),
                                  Text("Selamat datang di Invenza", style: TextStyle(color: Colors.white, fontSize: 15)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 100),

                      // ======================= EMAIL =======================
                      Container(
                        width: 260,
                        decoration: BoxDecoration(color: const Color(0xFFF6F6F6), borderRadius: BorderRadius.circular(30)),
                        child: const TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none, prefixIcon: Icon(Icons.email_outlined),
                            hintText: "email", contentPadding: EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ======================= PASSWORD =======================
                      Container(
                        width: 260,
                        decoration: BoxDecoration(color: const Color(0xFFF6F6F6), borderRadius: BorderRadius.circular(70)),
                        child: const TextField(
                          obscureText: true,
                          decoration: InputDecoration(
                            border: InputBorder.none, prefixIcon: Icon(Icons.lock_outline),
                            hintText: "kata sandi", contentPadding: EdgeInsets.symmetric(vertical: 15),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),

                      // ======================= BUTTON MASUK =======================
                      SizedBox(
                        width: 260, height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7A769F),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                          ),
                          onPressed: () {
                            // Navigasi ke halaman HOME
                            Navigator.pushReplacementNamed(context, '/home');
                          },
                          child: const Text("MASUK", style: TextStyle(color: Colors.white, fontSize: 17, letterSpacing: 3, fontWeight: FontWeight.bold)),
                        ),
                      ),

                      const SizedBox(height: 20),
                      const Text("__________  Atau Lanjutkan dengan  __________", style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const SizedBox(height: 14),

                      // ======================= ICON LOGIN SOSIAL =======================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Pastikan aset gambar ini ada di folder assets/images/
                          // Jika tidak ada, ganti dengan Icon sementara
                          _buildSocialIcon('assets/images/google.png'),
                          const SizedBox(width: 12),
                          _buildSocialIcon('assets/images/facebook.png'),
                          const SizedBox(width: 12),
                          _buildSocialIcon('assets/images/apple.png'),
                          const SizedBox(width: 12),
                          _buildSocialIcon('assets/images/twitter.png'),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ======================= TEKS DAFTAR =======================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Belum punya akun? ", style: TextStyle(fontSize: 12, color: Colors.black54)),
                          InkWell(
                            onTap: () {
                              // Ke Halaman Register
                              Navigator.pushNamed(context, '/register');
                            },
                            child: const Text("Daftar", style: TextStyle(fontSize: 12, color: Colors.blue, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),

                  // ======================= GAMBAR MELAYANG =======================
                  Positioned(
                    top: 180, right: 10,
                    child: SizedBox(
                      width: 160,
                      // Pastikan gambar KartuStok.png ada di folder assets/images/
                      child: Image.asset("assets/images/KartuStok.png", 
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.card_giftcard, size: 100, color: Colors.pink), // Placeholder jika gambar tdk ada
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(String path) {
    return Image.asset(
      path, width: 32,
      errorBuilder: (context, error, stackTrace) => const Icon(Icons.circle, color: Colors.grey),
    );
  }
}