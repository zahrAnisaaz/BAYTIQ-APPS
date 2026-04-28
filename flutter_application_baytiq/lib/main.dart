import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_baytiq/app_router.dart';
import 'package:flutter_application_baytiq/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  await Supabase.initialize(
    url: 'https://opmuxtixemhydtjhfuns.supabase.co', // Ganti dengan URL project kamu
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9wbXV4dGl4ZW1oeWR0amhmdW5zIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzcyODUzODEsImV4cCI6MjA5Mjg2MTM4MX0.xGgPhn4TGti-kx4dHbqCZKx7ahheYkZ8qwidJ2nfaUM',               // Ganti dengan anon key kamu
  );

  runApp(
    const ProviderScope(
      child: BaytiqApp(),
    ),
  );
}

class BaytiqApp extends ConsumerWidget {
  const BaytiqApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'BAYTIQ',
      theme: AppTheme.lightTheme,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}