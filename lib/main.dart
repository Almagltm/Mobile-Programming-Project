import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'pages/beranda.dart';
import 'pages/login.dart';
import 'pages/register.dart';
import 'pages/splash_screen.dart';
import 'pages/tambah_barang_page.dart';
import 'pages/analysis_page.dart';
import 'pages/profile.dart';

void main() {
  runApp(const InvenzaApp());
}

class InvenzaApp extends StatelessWidget {
  const InvenzaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Invenza',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF7B669D),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Poppins', 
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => const MainScreen(),
        '/beranda': (context) => const MainScreen(), // Alias for home
      },
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  
  // --- DAFTAR HALAMAN ---
  late final List<Widget> _widgetOptions = <Widget>[
    BerandaPage(products: dummyProducts),                // Halaman 0: Beranda
    TambahBarangPage(products: dummyProducts),           // Halaman 1: Tambah
    const AnalysisPage(),                                // Halaman 2: Analisis
    const ProfileScreen(),                               // Halaman 3: Profil
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF7B669D);

    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          items: <BottomNavigationBarItem>[
            _buildNavItem(Icons.home_filled, 'Beranda'),
            _buildNavItem(Icons.add_circle_outline, 'Tambah'),
            _buildNavItem(Icons.bar_chart_rounded, 'Analisis'),
            _buildNavItem(Icons.person_outline, 'Profil'),
          ],
          currentIndex: _selectedIndex,
          // --- WARNA ICON PINK ---
          selectedItemColor: const Color(0xFFFF79B0), 
          unselectedItemColor: Colors.white.withValues(alpha: 0.6),
          onTap: _onItemTapped,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 10),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: const EdgeInsets.only(bottom: 4),
        child: Icon(icon, size: 28),
      ),
      label: label,
    );
  }
}