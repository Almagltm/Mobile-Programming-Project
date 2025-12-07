import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna yang digunakan
    const backgroundColor = Color(0xFFB98E8E);
    const topCardColor = Color(0xFF686991);
    const insideCardColor = Color(0xFFDDE0E2);
    const pinkBlobColor = Color(0xFFF79CB0);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 6.0, bottom: 10),
                  child: Text(
                    "register",
                    style: TextStyle(color: Colors.black87, fontSize: 14),
                  ),
                ),

                // ======= CARD =======
                Container(
                  decoration: BoxDecoration(
                    color: topCardColor,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Stack(
                    children: [
                      // ======= PINK BLOB =======
                      Positioned(
                        top: 0, left: 0,
                        child: SizedBox(
                          width: 160, height: 90,
                          child: CustomPaint(painter: _PinkBlobPainter(color: pinkBlobColor)),
                        ),
                      ),

                      // ======= CARD DALAM =======
                      Padding(
                        padding: const EdgeInsets.only(top: 85, left: 12, right: 12, bottom: 22),
                        child: Container(
                          decoration: BoxDecoration(
                            color: insideCardColor,
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                            child: Column(
                              children: [
                                const _PillField(icon: Icons.email_outlined, hint: "Masukkan email"),
                                const SizedBox(height: 18),
                                const _PillField(icon: Icons.edit_outlined, hint: "Masukkan nama"),
                                const SizedBox(height: 18),
                                const _PillField(icon: Icons.lock_outline, hint: "Buat password", obscure: true),
                                const SizedBox(height: 18),
                                const _PillField(icon: Icons.lock_outline, hint: "Konfirmasi password", obscure: true),
                                const SizedBox(height: 26),

                                // ======= Tombol Daftar =======
                                SizedBox(
                                  width: double.infinity, height: 52,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // Logika Daftar disini (Sementara balik ke Login)
                                      Navigator.pushReplacementNamed(context, '/login');
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: topCardColor,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                                      elevation: 0,
                                    ),
                                    child: const Text("D A F T A R", style: TextStyle(letterSpacing: 6, fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                                  ),
                                ),

                                const SizedBox(height: 18),

                                // ======= Sudah punya akun =======
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text("Sudah punya akun? ", style: TextStyle(fontSize: 12, color: Colors.black54)),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pushReplacementNamed(context, '/login');
                                      },
                                      child: const Text("Masuk", style: TextStyle(fontSize: 12, color: Colors.blue, decoration: TextDecoration.underline)),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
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

// Widget TextField Kapsul
class _PillField extends StatelessWidget {
  final IconData icon;
  final String hint;
  final bool obscure;

  const _PillField({required this.icon, required this.hint, this.obscure = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: TextField(
        obscureText: obscure,
        decoration: InputDecoration(
          filled: true, fillColor: Colors.white,
          prefixIcon: Icon(icon, color: Colors.grey[500]),
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(26), borderSide: const BorderSide(color: Colors.white)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(26), borderSide: const BorderSide(color: Colors.white)),
        ),
      ),
    );
  }
}

// Custom Painter Blob Pink
class _PinkBlobPainter extends CustomPainter {
  final Color color;
  const _PinkBlobPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();
    path.moveTo(0, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.2, size.height * 0.1, size.width * 0.6, 0);
    path.quadraticBezierTo(size.width * 0.9, size.height * 0.2, size.width, size.height * 0.5);
    path.lineTo(size.width, 0);
    path.lineTo(0, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}