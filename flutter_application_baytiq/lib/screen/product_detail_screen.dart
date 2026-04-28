import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;
  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _qty = 1;
  bool _wishlisted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                backgroundColor: const Color(0xFF1E1E30),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
                actions: [
                  IconButton(
                    icon: Icon(
                      _wishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                      color: _wishlisted ? const Color(0xFFEC4899) : Colors.white70,
                    ),
                    onPressed: () => setState(() => _wishlisted = !_wishlisted),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share_outlined, color: Colors.white70),
                    onPressed: () {},
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    color: const Color(0xFF6366F1).withOpacity(0.15),
                    child: const Center(
                      child: Icon(Icons.diamond_outlined, color: Color(0xFF6366F1), size: 100),
                    ),
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          child: Text(
                            'Batik Mega Mendung Premium',
                            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5CF6).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('Batik', style: TextStyle(color: Color(0xFF8B5CF6), fontSize: 12)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Rp 350.000',
                      style: TextStyle(color: Color(0xFF8B5CF6), fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 16),
                        const SizedBox(width: 4),
                        const Text('4.8', style: TextStyle(color: Colors.white, fontSize: 14)),
                        const Text(' (120 ulasan)', style: TextStyle(color: Colors.white54, fontSize: 13)),
                        const Spacer(),
                        const Text('120 terjual', style: TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                    const Divider(color: Colors.white12, height: 32),

                    // Seller
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5CF6).withOpacity(0.2),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.store_rounded, color: Color(0xFF8B5CF6), size: 22),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Toko Cirebon', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            Text('Cirebon, Jawa Barat', style: TextStyle(color: Colors.white54, fontSize: 12)),
                          ],
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () => context.go('/chat'),
                          style: TextButton.styleFrom(
                            foregroundColor: const Color(0xFF8B5CF6),
                            side: const BorderSide(color: Color(0xFF8B5CF6)),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          child: const Text('Chat', style: TextStyle(fontSize: 13)),
                        ),
                      ],
                    ),

                    const Divider(color: Colors.white12, height: 32),
                    const Text('Deskripsi Produk', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text(
                      'Batik Mega Mendung adalah motif batik khas Cirebon yang menggambarkan awan bergulir. Dibuat dengan teknik batik tulis menggunakan pewarna alami, setiap lembar kain memiliki keunikan tersendiri.\n\nBahan: Kain Primissima 100% katun\nUkuran: 2.5m x 1.1m\nPewarnaan: Pewarna alam & sintetis',
                      style: TextStyle(color: Colors.white60, fontSize: 14, height: 1.6),
                    ),
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          ),

          // Bottom bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              decoration: const BoxDecoration(
                color: Color(0xFF1A1A2E),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  // Qty
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F0F1A),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () { if (_qty > 1) setState(() => _qty--); },
                          icon: const Icon(Icons.remove, color: Colors.white70, size: 18),
                        ),
                        Text('$_qty', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        IconButton(
                          onPressed: () => setState(() => _qty++),
                          icon: const Icon(Icons.add, color: Colors.white70, size: 18),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => context.go('/cart'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5CF6),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text('Tambah ke Keranjang', style: TextStyle(fontWeight: FontWeight.bold)),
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
