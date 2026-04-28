import 'package:flutter_application_baytiq/supabase_provide.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// ─── Auth Model ───────────────────────────────────────────────────────────────
class AuthState {
  final bool isLoading;
  final String? error;
  final Session? session;

  const AuthState({
    this.isLoading = false,
    this.error,
    this.session,
  });

  AuthState copyWith({
    bool? isLoading,
    String? error,
    Session? session,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      session: session ?? this.session,
    );
  }
}

// ─── Auth Notifier ────────────────────────────────────────────────────────────
class AuthNotifier extends StateNotifier<AuthState> {
  final SupabaseClient _supabase;

  AuthNotifier(this._supabase) : super(const AuthState()) {
    _initSession();
  }

  // ✅ ambil session saat app start (auto login)
  void _initSession() {
    final session = _supabase.auth.currentSession;
    if (session != null) {
      state = state.copyWith(session: session);
    }
  }

  // ─── LOGIN ─────────────────────────────────────────
  Future<bool> login(String email, String password) async {
    try {
      state = state.copyWith(isLoading: true, error: null);

      final res = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (res.session == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Login gagal',
        );
        return false;
      }

      state = state.copyWith(
        isLoading: false,
        session: res.session,
      );

      return true;
    } on AuthException catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.message,
      );
      return false;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Terjadi kesalahan',
      );
      return false;
    }
  }

  // ─── REGISTER ──────────────────────────────────────
  Future<bool> register({
  required String email,
  required String password,
  required String fullName,
}) async {
  state = state.copyWith(isLoading: true, error: null);

  try {
    final res = await _supabase.auth.signUp(
      email: email,
      password: password,
    );

    final user = res.user;

    if (user == null) {
      state = state.copyWith(
        isLoading: false,
        error: 'User gagal dibuat',
      );
      return false;
    }

    // 🔥 MANUAL INSERT KE PROFILES
    await _supabase.from('profiles').insert({
      'id': user.id,
      'email': email,
      'full_name': fullName,
      'role': 'customer',
    });

    state = state.copyWith(isLoading: false);
    return true;

  } on AuthException catch (e) {
    state = state.copyWith(isLoading: false, error: e.message);
    return false;

  } catch (e) {
    state = state.copyWith(isLoading: false, error: e.toString());
    return false;
  }
}

  // ─── LOGOUT ────────────────────────────────────────
  Future<void> signOut() async {
    await _supabase.auth.signOut();
    state = const AuthState();
  }
}

// ─── Provider ───────────────────────────────────────
final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.watch(supabaseProvider));
});