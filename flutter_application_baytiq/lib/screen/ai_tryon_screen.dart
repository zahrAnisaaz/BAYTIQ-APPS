import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AiTryOnScreen extends StatefulWidget {
  const AiTryOnScreen({super.key});

  @override
  State<AiTryOnScreen> createState() => _AiTryOnScreenState();
}

class _AiTryOnScreenState extends State<AiTryOnScreen> {
  bool _photoUploaded = false;
  bool _processing = false;

  void _simulateProcess() async {
    setState(() => _processing = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _processing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('AI Try-On', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                        Text('Coba pakaian batik secara virtual', style: TextStyle(color: Colors.white54, fontSize: 14)),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => context.go('/ai/motif'),
                    icon: const Icon(Icons.auto_fix_high, size: 16),
                    label: const Text('Buat Motif'),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF8B5CF6),
                      backgroundColor: const Color(0xFF8B5CF6).withOpacity(0.1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Upload photo
              GestureDetector(
                onTap: () => setState(() => _photoUploaded = !_photoUploaded),
                child: Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E1E30),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _photoUploaded ? const Color(0xFF8B5CF6) : Colors.white12,
                      width: _photoUploaded ? 2 : 1,
                    ),
                  ),
                  child: _photoUploaded
                      ? Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFF6366F1).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Center(
                                child: Icon(Icons.person_outline, color: Color(0xFF6366F1), size: 80),
                              ),
                            ),
                            Positioned(
                              top: 10,
                              right: 10,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF8B5CF6),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('Foto Diunggah', style: TextStyle(color: Colors.white, fontSize: 11)),
                              ),
                            ),
                          ],
                        )
                      : const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined, color: Colors.white38, size: 48),
                            SizedBox(height: 12),
                            Text('Unggah Foto Kamu', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text('JPG, PNG hingga 10MB', style: TextStyle(color: Colors.white38, fontSize: 12)),
                          ],
                        ),
                ),
              ),

              const SizedBox(height: 16),

              // Select cloth
              const Text('Pilih Pakaian', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, i) {
                    final colors = [0xFF6366F1, 0xFFEC4899, 0xFFF59E0B, 0xFF10B981, 0xFF8B5CF6];
                    return Container(
                      width: 90,
                      decoration: BoxDecoration(
                        color: Color(colors[i]).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: i == 0 ? Border.all(color: Color(colors[i]), width: 2) : null,
                      ),
                      child: Center(
                        child: Icon(Icons.checkroom_outlined, color: Color(colors[i]), size: 36),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _photoUploaded && !_processing ? _simulateProcess : null,
                  icon: _processing
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Icon(Icons.auto_awesome),
                  label: Text(_processing ? 'Memproses...' : 'Coba Sekarang'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 0,
                  ),
                ),
              ),

              if (!_photoUploaded) ...[
                const SizedBox(height: 8),
                const Center(
                  child: Text('Upload foto terlebih dahulu', style: TextStyle(color: Colors.white38, fontSize: 12)),
                ),
              ],

              const SizedBox(height: 24),
              const Text('Hasil Try-On Terakhir', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E30),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.image_search_outlined, color: Colors.white24, size: 48),
                    SizedBox(height: 8),
                    Text('Belum ada hasil try-on', style: TextStyle(color: Colors.white38, fontSize: 13)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
