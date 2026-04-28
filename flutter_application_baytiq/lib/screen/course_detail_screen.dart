import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseDetailScreen extends StatefulWidget {
  final String courseId;
  const CourseDetailScreen({super.key, required this.courseId});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  bool _enrolled = false;

  final List<Map<String, dynamic>> _curriculum = [
    {'title': 'Pengenalan Alat & Bahan', 'duration': '15 mnt', 'free': true},
    {'title': 'Teknik Membuat Pola', 'duration': '22 mnt', 'free': true},
    {'title': 'Proses Pembatikan Dasar', 'duration': '35 mnt', 'free': false},
    {'title': 'Pewarnaan Kain', 'duration': '28 mnt', 'free': false},
    {'title': 'Finishing & Perawatan', 'duration': '18 mnt', 'free': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200,
                backgroundColor: const Color(0xFF8B5CF6),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  onPressed: () => context.pop(),
                ),
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)]),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 40),
                          Icon(Icons.play_circle_outline_rounded, color: Colors.white54, size: 72),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const Text('Dasar-Dasar Membatik', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.person_outline, color: Colors.white54, size: 16),
                        SizedBox(width: 4),
                        Text('Bu Siti Rahayu', style: TextStyle(color: Colors.white54, fontSize: 13)),
                        SizedBox(width: 16),
                        Icon(Icons.people_outline, color: Colors.white54, size: 16),
                        SizedBox(width: 4),
                        Text('1.240 peserta', style: TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _stat(Icons.play_lesson_outlined, '12 Pelajaran'),
                        const SizedBox(width: 16),
                        _stat(Icons.access_time_outlined, '4 Jam'),
                        const SizedBox(width: 16),
                        _stat(Icons.signal_cellular_alt, 'Pemula'),
                      ],
                    ),
                    const Divider(color: Colors.white12, height: 32),
                    const Text('Tentang Kursus', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text(
                      'Pelajari teknik membatik dari awal bersama instruktur berpengalaman. Kursus ini mencakup semua aspek dari memilih bahan hingga finishing produk batik yang siap jual.',
                      style: TextStyle(color: Colors.white60, fontSize: 14, height: 1.6),
                    ),
                    const Divider(color: Colors.white12, height: 32),
                    const Text('Kurikulum', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ..._curriculum.map((lesson) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E30),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: lesson['free'] as bool
                                  ? const Color(0xFF8B5CF6).withOpacity(0.2)
                                  : Colors.white12,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              lesson['free'] as bool ? Icons.play_arrow_rounded : Icons.lock_outline,
                              color: lesson['free'] as bool ? const Color(0xFF8B5CF6) : Colors.white38,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(lesson['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 13)),
                          ),
                          Text(lesson['duration'] as String, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                          if (lesson['free'] as bool) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981).withOpacity(0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('Gratis', style: TextStyle(color: Color(0xFF10B981), fontSize: 10)),
                            ),
                          ],
                        ],
                      ),
                    )),
                    const SizedBox(height: 90),
                  ]),
                ),
              ),
            ],
          ),

          // Bottom CTA
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              color: const Color(0xFF1A1A2E),
              child: ElevatedButton(
                onPressed: () => setState(() => _enrolled = !_enrolled),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _enrolled ? const Color(0xFF10B981) : const Color(0xFF8B5CF6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  elevation: 0,
                ),
                child: Text(
                  _enrolled ? '✓ Terdaftar - Mulai Belajar' : 'Daftar Kursus Gratis',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF8B5CF6), size: 16),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}
