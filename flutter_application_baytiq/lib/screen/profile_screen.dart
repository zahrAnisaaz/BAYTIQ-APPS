import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await Supabase.instance.client.auth.signOut();
    if (context.mounted) context.go('/auth/login');
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final name = user?.userMetadata?['full_name'] as String? ?? 'Pengguna';
    final email = user?.email ?? '-';

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white70, size: 20),
          onPressed: () => context.pop(),
        ),
        title: const Text('Profil', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)]),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.person_rounded, color: Colors.white, size: 48),
            ),
            const SizedBox(height: 14),
            Text(name, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(email, style: const TextStyle(color: Colors.white54, fontSize: 14)),
            const SizedBox(height: 28),

            // Stats
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E30),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _stat('5', 'Pesanan'),
                  _divider(),
                  _stat('12', 'Wishlist'),
                  _divider(),
                  _stat('3', 'Kursus'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Menu
            _section('Akun', [
              _menuItem(Icons.person_outline, 'Edit Profil', () {}),
              _menuItem(Icons.location_on_outlined, 'Alamat Pengiriman', () {}),
              _menuItem(Icons.payment_outlined, 'Metode Pembayaran', () {}),
            ]),
            const SizedBox(height: 16),
            _section('Aktivitas', [
              _menuItem(Icons.receipt_long_outlined, 'Pesanan Saya', () => context.push('/orders')),
              _menuItem(Icons.favorite_outline, 'Wishlist', () {}),
              _menuItem(Icons.star_outline, 'Ulasan Saya', () {}),
            ]),
            const SizedBox(height: 16),
            _section('Lainnya', [
              _menuItem(Icons.help_outline, 'Bantuan', () {}),
              _menuItem(Icons.info_outline, 'Tentang Aplikasi', () {}),
            ]),
            const SizedBox(height: 20),

            // Logout
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () => _logout(context),
                icon: const Icon(Icons.logout_rounded, color: Colors.red, size: 20),
                label: const Text('Keluar', style: TextStyle(color: Colors.red, fontSize: 16)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }

  Widget _divider() => Container(width: 1, height: 36, color: Colors.white12);

  Widget _section(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E30),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _menuItem(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.white54, size: 22),
      title: Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
      onTap: onTap,
      dense: true,
    );
  }
}
