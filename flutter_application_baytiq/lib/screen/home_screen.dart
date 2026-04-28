import 'package:flutter/material.dart';
import 'package:flutter_application_baytiq/app_theme.dart';
import 'package:flutter_application_baytiq/common_widgets.dart';
import 'package:flutter_application_baytiq/supabase_provide.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

final featuredProductsProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final supabase = ref.watch(supabaseProvider);

  final response = await supabase
      .from('products')
      .select('*, artisans(shop_name)')
      .limit(10);

  return List<Map<String, dynamic>>.from(response);
});

final featuredCoursesProvider =
    FutureProvider<List<Map<String, dynamic>>>((ref) async {
  final supabase = ref.watch(supabaseProvider);

  final response = await supabase
      .from('courses')
      .select()
      .limit(5);

  return List<Map<String, dynamic>>.from(response);
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  
 final productsAsync = ref.watch(featuredProductsProvider);
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          // ─── App Bar ─────────────────────────────────────────────────
          SliverAppBar(
            backgroundColor: AppTheme.background,
            floating: true,
            snap: true,
            elevation: 0,
            expandedHeight: 0,
            titleSpacing: 20,
            title: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selamat Datang 👋',
                        style: GoogleFonts.dmSans(
                            fontSize: 12, color: AppTheme.textSecondary)),
                    Text('BAYTIQ',
                        style: GoogleFonts.playfairDisplay(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.primary)),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => context.push('/cart'),
                  icon: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceVariant,
                          shape: BoxShape.circle,
                        ),
                        child:
                            const Icon(Icons.shopping_bag_outlined, size: 20),
                      ),
                      Positioned(
                        right: 0, top: 0,
                        child: Container(
                          width: 14, height: 14,
                          decoration: const BoxDecoration(
                              color: AppTheme.accent, shape: BoxShape.circle),
                          child: const Center(
                            child: Text('2',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: () => context.push('/profile'),
                  child: const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppTheme.primaryLight,
                    child: Icon(Icons.person, color: Colors.white, size: 18),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                const SizedBox(height: 8),

                // ─── Search Bar ─────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    onTap: () => context.go('/marketplace'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceVariant,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search_rounded,
                              color: AppTheme.textSecondary),
                          const SizedBox(width: 12),
                          Text('Cari batik, motif, penjahit...',
                              style: GoogleFonts.dmSans(
                                  color: AppTheme.textSecondary, fontSize: 14)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // ─── Hero Banner ─────────────────────────────────────────
                _HeroBanner(),
                const SizedBox(height: 28),

                // ─── Quick Actions ───────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _QuickActions(),
                ),
                const SizedBox(height: 28),

                // ─── Produk Trending ─────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SectionHeader(
                    title: 'Sedang Trending',
                    subtitle: 'Pilihan terpopuler minggu ini',
                    onSeeAll: () => context.go('/marketplace'),
                  ),
                ),
                const SizedBox(height: 16),
                productsAsync.when(
                  data: (products) => SizedBox(
                    height: 260,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: products.length,
                      itemBuilder: (ctx, i) {
                        final p = products[i];
                        return SizedBox(
                          width: 180,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 14),
                            child: ProductCard(
                              id: p['id'],
                              name: p['name'],
                              artisanName:
                                  p['artisans']?['shop_name'] ?? 'Perajin',
                              imageUrl: p['thumbnail_url'],
                              price: (p['price'] as num).toDouble(),
                              rating: p['rating'] != null
                                  ? (p['rating'] as num).toDouble()
                                  : null,
                              batikType: p['batik_type'],
                              onTap: () => context.go(
                                  '/marketplace/product/${p['id']}'),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  loading: () => SizedBox(
                    height: 260,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: 4,
                      itemBuilder: (_, __) => const Padding(
                        padding: EdgeInsets.only(right: 14),
                        child: LoadingShimmer(height: 260, width: 180),
                      ),
                    ),
                  ),
                  error: (e, _) => const SizedBox(),
                ),
                const SizedBox(height: 28),

                // ─── AI Features Banner ──────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _AiBanner(),
                ),
                const SizedBox(height: 28),

                // ─── Kursus Batik ────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SectionHeader(
                    title: 'Kursus Batik',
                    subtitle: 'Pelajari seni membatik',
                    onSeeAll: () => context.go('/courses'),
                  ),
                ),
                const SizedBox(height: 16),
                _CourseMiniList(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Hero Banner ──────────────────────────────────────────────────────────────
class _HeroBanner extends StatefulWidget {
  @override
  State<_HeroBanner> createState() => _HeroBannerState();
}

class _HeroBannerState extends State<_HeroBanner> {
  final _pageController = PageController();
  int _current = 0;

  final _banners = [
    {
      'title': 'Batik Tulis\nNusantara',
      'subtitle': 'Koleksi eksklusif dari perajin terbaik',
      'badge': '500+ Perajin',
      'gradient': [const Color(0xFF1A1040), const Color(0xFF2D1B69)],
    },
    {
      'title': 'Custom Baju\nImpianmu',
      'subtitle': 'Desain baju batik sesuai selera',
      'badge': 'AI-Powered',
      'gradient': [const Color(0xFF8B2500), const Color(0xFFD4853A)],
    },
    {
      'title': 'Ekspor ke\nMancanegara',
      'subtitle': 'Batik Indonesia mendunia',
      'badge': '30+ Negara',
      'gradient': [const Color(0xFF005C4B), const Color(0xFF2ECC71)],
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _banners.length,
            itemBuilder: (ctx, i) {
              final b = _banners[i];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: b['gradient'] as List<Color>,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Stack(
                    children: [
                      Positioned(
                        right: -20, bottom: -20,
                        child: Container(
                          width: 120, height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.white.withOpacity(0.1),
                                width: 30),
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(b['badge'] as String,
                                style: GoogleFonts.dmSans(
                                    fontSize: 11,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(b['title'] as String,
                                  style: GoogleFonts.playfairDisplay(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      height: 1.2)),
                              const SizedBox(height: 4),
                              Text(b['subtitle'] as String,
                                  style: GoogleFonts.dmSans(
                                      fontSize: 12,
                                      color: Colors.white.withOpacity(0.8))),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _banners.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _current ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == _current ? AppTheme.primary : AppTheme.divider,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Quick Actions ────────────────────────────────────────────────────────────
class _QuickActions extends StatelessWidget {
  final _actions = const [
    {'icon': Icons.storefront_rounded, 'label': 'Marketplace', 'route': '/marketplace'},
    {'icon': Icons.design_services_rounded, 'label': 'Custom Baju', 'route': '/custom-order'},
    {'icon': Icons.auto_awesome_rounded, 'label': 'AI Try-On', 'route': '/ai'},
    {'icon': Icons.school_rounded, 'label': 'Kursus', 'route': '/courses'},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _actions.map((a) {
        return GestureDetector(
          onTap: () => context.go(a['route'] as String),
          child: Column(
            children: [
              Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(a['icon'] as IconData, color: AppTheme.primary, size: 26),
              ),
              const SizedBox(height: 8),
              Text(a['label'] as String,
                  style: GoogleFonts.dmSans(
                      fontSize: 11, fontWeight: FontWeight.w500, color: AppTheme.primary)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ─── AI Features Banner ───────────────────────────────────────────────────────
class _AiBanner extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () => context.go('/ai'),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppTheme.accentGradient,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('✨ AI-Powered',
                        style: GoogleFonts.dmSans(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 8),
                  Text('Coba Batik\nSebelum Beli!',
                      style: GoogleFonts.playfairDisplay(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          height: 1.2)),
                  const SizedBox(height: 4),
                  Text('Virtual try-on & AI motif generator',
                      style: GoogleFonts.dmSans(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.85))),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('Coba Sekarang →',
                        style: GoogleFonts.dmSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.accent)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Container(
              width: 90, height: 90,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.auto_awesome_rounded,
                  size: 48, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Course Mini List ─────────────────────────────────────────────────────────
class _CourseMiniList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
final coursesAsync = ref.watch(featuredCoursesProvider);
    return coursesAsync.when(
      data: (list) => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: list.take(3).length,
        itemBuilder: (ctx, i) {
          final c = list[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primary.withOpacity(0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 60, height: 60,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryLight.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.play_circle_outline_rounded,
                    color: AppTheme.primary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c['title'] ?? '',
                        style: GoogleFonts.dmSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        c['level'] ?? '',
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  (c['price'] ?? 0) == 0
                      ? 'GRATIS'
                      : 'Rp ${c['price']}',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: (c['price'] ?? 0) == 0
                        ? AppTheme.success
                        : AppTheme.primary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            LoadingShimmer(height: 80),
            SizedBox(height: 12),
            LoadingShimmer(height: 80),
          ],
        ),
      ),
      error: (e, _) => Center(child: Text('Error: $e')),
    );
  }
}