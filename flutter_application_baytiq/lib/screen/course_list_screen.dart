import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CourseListScreen extends StatelessWidget {
  const CourseListScreen({super.key});

  final List<Map<String, dynamic>> _courses = const [
    {'id': 'c1', 'title': 'Dasar-Dasar Membatik', 'instructor': 'Bu Siti Rahayu', 'lessons': 12, 'duration': '4 jam', 'level': 'Pemula', 'color': 0xFF6366F1, 'enrolled': 1240},
    {'id': 'c2', 'title': 'Teknik Pewarnaan Alami', 'instructor': 'Pak Ahmad Zaki', 'lessons': 8, 'duration': '3 jam', 'level': 'Menengah', 'color': 0xFF10B981, 'enrolled': 856},
    {'id': 'c3', 'title': 'Desain Motif Modern', 'instructor': 'Bu Dewi Sartika', 'lessons': 15, 'duration': '6 jam', 'level': 'Lanjut', 'color': 0xFFEC4899, 'enrolled': 432},
    {'id': 'c4', 'title': 'Bisnis Batik Online', 'instructor': 'Pak Ridwan', 'lessons': 10, 'duration': '3.5 jam', 'level': 'Semua', 'color': 0xFFF59E0B, 'enrolled': 2100},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Kursus', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text('Belajar kerajinan tekstil bersama ahlinya', style: TextStyle(color: Colors.white54, fontSize: 14)),
                    const SizedBox(height: 16),
                    // Banner
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)]),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Mulai Belajar\nHari Ini!', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, height: 1.3)),
                                SizedBox(height: 4),
                                Text('20+ kursus tersedia', style: TextStyle(color: Colors.white70, fontSize: 13)),
                              ],
                            ),
                          ),
                          Icon(Icons.school_rounded, color: Colors.white30, size: 64),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Semua Kursus', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final course = _courses[i];
                    return GestureDetector(
                      onTap: () => context.go('/courses/${course['id']}'),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E1E30),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                color: Color(course['color'] as int).withOpacity(0.2),
                                borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                              ),
                              child: Icon(Icons.play_circle_outline_rounded, color: Color(course['color'] as int), size: 40),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      course['title'] as String,
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(course['instructor'] as String, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        _chip(course['level'] as String, Color(course['color'] as int)),
                                        const SizedBox(width: 8),
                                        const Icon(Icons.play_lesson_outlined, color: Colors.white38, size: 12),
                                        const SizedBox(width: 2),
                                        Text('${course['lessons']} pelajaran', style: const TextStyle(color: Colors.white38, fontSize: 11)),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 14),
                              child: Text(
                                course['duration'] as String,
                                style: const TextStyle(color: Colors.white54, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  childCount: _courses.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }
}
