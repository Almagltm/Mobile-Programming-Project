import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Class SplashScreen ini akan dipanggil oleh main.dart sebagai halaman awal
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFBC9A9A),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 430,    // Memastikan tampilan proporsional di layar lebar
          ),
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF6B6B8F),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Stack(
              children: [
                // --- Dekorasi Lingkaran ---
                Positioned(
                  top: 50, left: 30,
                  child: CircleAvatar(radius: 35, backgroundColor: const Color(0xFFFFC7D4)),
                ),
                Positioned(
                  top: 40, right: 40,
                  child: CircleAvatar(radius: 10, backgroundColor: const Color(0xFFFFA4C8)),
                ),
                Positioned(
                  bottom: 40, right: -20,
                  child: CircleAvatar(radius: 48, backgroundColor: const Color(0xFFFFC7D4)),
                ),
                Positioned(
                  bottom: 30, left: 60,
                  child: CircleAvatar(radius: 18, backgroundColor: const Color(0xFFFF8FB4)),
                ),

                // --- Logo & Teks ---
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Pastikan gambar 'home.png' ada di folder assets/images/
                      Image.asset(
                        "assets/images/home.png", 
                        width: 110,
                        height: 110,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 100, color: Colors.white),
                      ),
                      const SizedBox(height: 25),
                      Text(
                        "INVENZA",
                        style: GoogleFonts.limelight(
                          color: Colors.white,
                          fontSize: 34,
                          letterSpacing: 5,
                        ),
                      ),
                    ],
                  ),
                ),

                // --- Tombol Selanjutnya ---
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    onPressed: () {
                      // Navigasi ke halaman Login menggunakan rute '/login'
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text(
                      "Selanjutnya",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}