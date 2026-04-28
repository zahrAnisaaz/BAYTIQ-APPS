import 'package:flutter/material.dart';
import 'package:flutter_application_baytiq/app_theme.dart';
import 'package:flutter_application_baytiq/auth_provider.dart';
import 'package:flutter_application_baytiq/common_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';


class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;
  bool _agreeTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
  FocusScope.of(context).unfocus();

  if (_nameCtrl.text.isEmpty ||
      _emailCtrl.text.isEmpty ||
      _passwordCtrl.text.isEmpty) {
    _showSnack('Semua field harus diisi');
    return;
  }

  if (_passwordCtrl.text.length < 6) {
    _showSnack('Password minimal 6 karakter');
    return;
  }

  if (_passwordCtrl.text != _confirmCtrl.text) {
    _showSnack('Password tidak cocok');
    return;
  }

  if (!_agreeTerms) {
    _showSnack('Setujui syarat terlebih dahulu');
    return;
  }

  final success = await ref.read(authNotifierProvider.notifier).register(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text.trim(),
        fullName: _nameCtrl.text.trim(),
      );

  if (!mounted) return;

  if (success) {
    _showSnack(
      'Berhasil daftar! Cek email untuk verifikasi',
      isError: false,
    );
    context.go('/auth/login');
  } else {
    final error = ref.read(authNotifierProvider).error;
    _showSnack(error ?? 'Register gagal');
  }
}

  void _showSnack(String msg, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: isError ? AppTheme.error : AppTheme.success,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ─── Header ───────────────────────────────────────────────────
            Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
              child: Stack(
                children: [
                  Positioned(
                    right: -60, top: -60,
                    child: Container(
                      width: 200, height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.white.withOpacity(0.06), width: 50),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () => context.go('/auth/login'),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_back_ios_rounded,
                                  color: Colors.white, size: 16),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text('Buat Akun Baru',
                              style: GoogleFonts.playfairDisplay(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white)),
                          Text('Bergabung dengan komunitas batik Indonesia',
                              style: GoogleFonts.dmSans(
                                  fontSize: 13,
                                  color: Colors.white.withOpacity(0.7))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ─── Form ────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameCtrl,
                    textCapitalization: TextCapitalization.words,
                    decoration: const InputDecoration(
                      labelText: 'Nama Lengkap',
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passwordCtrl,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _confirmCtrl,
                    obscureText: _obscureConfirm,
                    decoration: InputDecoration(
                      labelText: 'Konfirmasi Password',
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined),
                        onPressed: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Terms checkbox
                  Row(
                    children: [
                      Checkbox(
                        value: _agreeTerms,
                        onChanged: (v) =>
                            setState(() => _agreeTerms = v ?? false),
                        activeColor: AppTheme.primary,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: GoogleFonts.dmSans(
                                fontSize: 13, color: AppTheme.textSecondary),
                            children: [
                              const TextSpan(text: 'Saya setuju dengan '),
                              TextSpan(
                                text: 'Syarat & Ketentuan',
                                style: GoogleFonts.dmSans(
                                    color: AppTheme.accent,
                                    fontWeight: FontWeight.w600),
                              ),
                              const TextSpan(text: ' BAYTIQ'),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  PrimaryButton(
                    text: 'Daftar Sekarang',
                    onPressed: _handleRegister,
                    isLoading: authState.isLoading,
                    icon: Icons.how_to_reg_rounded,
                  ),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Sudah punya akun? ',
                          style: GoogleFonts.dmSans(
                              color: AppTheme.textSecondary)),
                      GestureDetector(
                        onTap: () => context.go('/auth/login'),
                        child: Text('Masuk',
                            style: GoogleFonts.dmSans(
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}