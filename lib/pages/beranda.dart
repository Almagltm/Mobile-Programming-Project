import 'package:flutter/material.dart';
import '../models/product.dart';
import '../helpers/database_helper.dart';

// Class utama yang dipanggil oleh main.dart
class BerandaPage extends StatefulWidget {
  final List<Product> products; // Keep for compatibility if needed, but we'll fetch from DB
  const BerandaPage({super.key, required this.products});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  bool _showDashboard = true; 
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final data = await DatabaseHelper().getProducts();
    if (mounted) {
      setState(() {
        _products = data.map((e) => Product.fromMap(e)).toList();
      });
    }
  }

  void _navigateToProductList() { setState(() { _showDashboard = false; }); }
  void _navigateToDashboard() { setState(() { _showDashboard = true; }); }

  @override
  Widget build(BuildContext context) {
    // Refresh data when building to ensure latest stock
    _loadProducts(); 
    
    return _showDashboard 
        ? DashboardScreen(
            onSeeProductTap: _navigateToProductList,
            products: _products.take(3).toList(),
          )
        : ProductScreen(
            products: _products,
            onBackTap: _navigateToDashboard,
          );
  }
}

// --- Dashboard Screen ---
class DashboardScreen extends StatelessWidget {
  final VoidCallback onSeeProductTap;
  final List<Product> products;
  const DashboardScreen({super.key, required this.onSeeProductTap, required this.products});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF7B669D);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 100, // Reduced height
            decoration: const BoxDecoration(
              color: primaryColor,
              // Removed borderRadius
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text('Dasbor', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1)),
                  const SizedBox(height: 30),
                  const Text('Semua informasi stok terkini (real-time) bisnis Anda ada di sini.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87)),
                  const SizedBox(height: 30),
                  GestureDetector(
                    onTap: onSeeProductTap,
                    child: Container(
                      width: double.infinity, height: 90,
                      decoration: BoxDecoration(
                        color: const Color(0xFF75749E),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: const Color(0xFF75749E).withValues(alpha: 0.4), blurRadius: 15, offset: const Offset(0, 8))],
                      ),
                      child: const Center(child: Text('Lihat Produk', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 1.2))),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
                    padding: const EdgeInsets.all(15),
                    child: ListView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: products.length, itemBuilder: (context, index) { return ProductCard(product: products[index], isDashboardPreview: true); }),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Product Screen ---
class ProductScreen extends StatefulWidget {
  final List<Product> products;
  final VoidCallback onBackTap;
  const ProductScreen({super.key, required this.products, required this.onBackTap});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String _selectedCategory = 'Semua';
  final TextEditingController _searchController = TextEditingController();
  late final List<String> _categories = ['Semua', 'Makanan', 'Minuman', 'Kosmetik', 'Lainnya'];

  @override
  Widget build(BuildContext context) {
    final List<Product> filteredProducts = widget.products.where((product) {
      final matchesCategory = _selectedCategory == 'Semua' || product.category == _selectedCategory;
      final matchesSearch = _searchController.text.isEmpty || product.name.toLowerCase().contains(_searchController.text.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      body: Column(
        children: [
          Container(height: 25, width: double.infinity, decoration: const BoxDecoration(color: Color(0xFF7B669D))),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                children: [
                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        GestureDetector(
                          onTap: widget.onBackTap,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                            child: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
                          ),
                        ),
                        const SizedBox(width: 15),
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(color: Colors.black, fontSize: 20),
                            children: [
                              const TextSpan(text: 'Produk ', style: TextStyle(fontWeight: FontWeight.bold)),
                              TextSpan(text: '(${filteredProducts.length})', style: const TextStyle(fontWeight: FontWeight.w300, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ]),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Search Bar
                  TextField(
                    controller: _searchController,
                    onChanged: (val) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Cari produk...',
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: Colors.grey.shade200)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xFF75749E), width: 1.5)),
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Category List
                  SizedBox(
                    height: 35,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) { 
                        final category = _categories[index];
                        final isSelected = _selectedCategory == category;
                        return GestureDetector(
                          onTap: () { setState(() { _selectedCategory = category; }); },
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: isSelected ? const Color(0xFFFF79B0) : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: isSelected ? const Color(0xFFFF79B0) : Colors.grey.shade300),
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.grey.shade600,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ); 
                      },
                    ),
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Product List
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: filteredProducts[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Widget Product Card ---
class ProductCard extends StatelessWidget {
  final Product product;
  final bool isDashboardPreview; 
  const ProductCard({super.key, required this.product, this.isDashboardPreview = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200, width: 1), boxShadow: [BoxShadow(color: Colors.grey.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))]),
      child: Row(
        children: [
          Container(width: 70, height: 70, padding: const EdgeInsets.all(5), decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12)), child: Image.asset(product.imagePath, fit: BoxFit.contain, errorBuilder: (context, error, stackTrace) => const Icon(Icons.image_not_supported, color: Colors.grey))),
          const SizedBox(width: 15),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            _buildStockRow('Stok Masuk', product.stockIn, Colors.blue.shade700),
            _buildStockRow('Stok Keluar', product.stockOut, Colors.orange.shade700),
            _buildStockRow('Stok Sisa', product.stockRemaining, Colors.green.shade700),
          ])),
        ],
      ),
    );
  }
  Widget _buildStockRow(String label, int value, Color color) {
    return Row(children: [SizedBox(width: 80, child: Text(label, style: TextStyle(fontSize: 11, color: Colors.grey.shade600))), Text('$value', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: color))]);
  }
}