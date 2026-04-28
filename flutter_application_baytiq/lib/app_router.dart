import 'package:flutter_application_baytiq/main_shell.dart';
import 'package:flutter_application_baytiq/screen/ai_motif_screen.dart';
import 'package:flutter_application_baytiq/screen/ai_tryon_screen.dart';
import 'package:flutter_application_baytiq/screen/cart_list_screen.dart';
import 'package:flutter_application_baytiq/screen/cart_screen.dart';
import 'package:flutter_application_baytiq/screen/chat_room_screen.dart';
import 'package:flutter_application_baytiq/screen/course_detail_screen.dart';
import 'package:flutter_application_baytiq/screen/course_list_screen.dart';
import 'package:flutter_application_baytiq/screen/custom_order_screen.dart';
import 'package:flutter_application_baytiq/screen/home_screen.dart';
import 'package:flutter_application_baytiq/screen/login_screen.dart';
import 'package:flutter_application_baytiq/screen/marketplace_screen.dart';
import 'package:flutter_application_baytiq/screen/orders_screen.dart';
import 'package:flutter_application_baytiq/screen/product_detail_screen.dart';
import 'package:flutter_application_baytiq/screen/profile_screen.dart';
import 'package:flutter_application_baytiq/screen/register_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',

    /// 🔥 AUTH GUARD
    redirect: (context, state) {
      final session = Supabase.instance.client.auth.currentSession;
      final isLoggedIn = session != null;

      final isAuthRoute = state.matchedLocation.startsWith('/auth');

      if (!isLoggedIn && !isAuthRoute) {
        return '/auth/login';
      }

      if (isLoggedIn && isAuthRoute) {
        return '/';
      }

      return null;
    },

    routes: [
      // ================= AUTH =================
      GoRoute(
        path: '/auth/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // ================= MAIN (BOTTOM NAV) =================
      ShellRoute(
        builder: (context, state, child) {
          return MainShell(child: child);
        },
        routes: [
          // HOME
          GoRoute(
            path: '/',
            name: 'home',
            builder: (context, state) => const HomeScreen(),
          ),

          // MARKETPLACE
          GoRoute(
            path: '/marketplace',
            name: 'marketplace',
            builder: (context, state) => const MarketplaceScreen(),
            routes: [
              GoRoute(
                path: 'product/:id',
                name: 'product_detail',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return ProductDetailScreen(productId: id);
                },
              ),
            ],
          ),

          // AI FEATURES
          GoRoute(
            path: '/ai',
            name: 'ai',
            builder: (context, state) => const AiTryOnScreen(),
            routes: [
              GoRoute(
                path: 'motif',
                name: 'ai_motif',
                builder: (context, state) => const AiMotifScreen(),
              ),
            ],
          ),

          // CHAT
          GoRoute(
            path: '/chat',
            name: 'chat',
            builder: (context, state) => const ChatListScreen(),
            routes: [
              GoRoute(
                path: 'room/:roomId',
                name: 'chat_room',
                builder: (context, state) {
                  final roomId = state.pathParameters['roomId']!;
                  final partnerName = state.extra as String? ?? '';
                  return ChatRoomScreen(
                    roomId: roomId,
                    partnerName: partnerName,
                  );
                },
              ),
            ],
          ),

          // COURSES
          GoRoute(
            path: '/courses',
            name: 'courses',
            builder: (context, state) => const CourseListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                name: 'course_detail',
                builder: (context, state) {
                  final id = state.pathParameters['id']!;
                  return CourseDetailScreen(courseId: id);
                },
              ),
            ],
          ),
        ],
      ),

      // ================= FULL PAGE =================
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/orders',
        name: 'orders',
        builder: (context, state) => const OrdersScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/custom-order',
        name: 'custom_order',
        builder: (context, state) => const CustomOrderScreen(),
      ),
    ],
  );
});




// import 'package:flutter/material.dart';
// import 'package:flutter_application_baytiq/screen/login_screen.dart';
// import 'package:flutter_application_baytiq/main_shell.dart';
// import 'package:flutter_application_baytiq/screen/register_screen.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// // AUTH
// import '../../features/auth/presentation/login_screen.dart';
// import '../../features/auth/presentation/register_screen.dart';

// // MAIN FEATURES
// import '../../features/home/presentation/home_screen.dart';
// import '../../features/marketplace/presentation/marketplace_screen.dart';
// import '../../features/marketplace/presentation/product_detail_screen.dart';
// import '../../features/custom_order/presentation/custom_order_screen.dart';
// import '../../features/ai_features/presentation/ai_tryon_screen.dart';
// import '../../features/ai_features/presentation/ai_motif_screen.dart';
// import '../../features/chat/presentation/chat_list_screen.dart';
// import '../../features/chat/presentation/chat_room_screen.dart';
// import '../../features/course/presentation/course_list_screen.dart';
// import '../../features/course/presentation/course_detail_screen.dart';
// import '../../features/cart/presentation/cart_screen.dart';
// import '../../features/orders/presentation/orders_screen.dart';
// import '../../features/profile/presentation/profile_screen.dart';

// // SHELL
// import '../../shared/widgets/main_shell.dart';

// final appRouterProvider = Provider<GoRouter>((ref) {
//   return GoRouter(
//     initialLocation: '/',

//     /// 🔥 AUTH GUARD
//     redirect: (context, state) {
//       final session = Supabase.instance.client.auth.currentSession;
//       final isLoggedIn = session != null;

//       final isAuthRoute = state.matchedLocation.startsWith('/auth');

//       // belum login → paksa ke login
//       if (!isLoggedIn && !isAuthRoute) {
//         return '/auth/login';
//       }

//       // sudah login → jangan balik ke login/register
//       if (isLoggedIn && isAuthRoute) {
//         return '/';
//       }

//       return null;
//     },

//     routes: [
//       // ================= AUTH =================
//       GoRoute(
//         path: '/auth/login',
//         name: 'login',
//         builder: (context, state) => const LoginScreen(),
//       ),
//       GoRoute(
//         path: '/auth/register',
//         name: 'register',
//         builder: (context, state) => const RegisterScreen(),
//       ),

//       // ================= MAIN (BOTTOM NAV) =================
//       ShellRoute(
//         builder: (context, state, child) {
//           return MainShell(child: child);
//         },
//         routes: [
//           // HOME
//           GoRoute(
//             path: '/',
//             name: 'home',
//             builder: (context, state) => const HomeScreen(),
//           ),

//           // MARKETPLACE
//           GoRoute(
//             path: '/marketplace',
//             name: 'marketplace',
//             builder: (context, state) => const MarketplaceScreen(),
//             routes: [
//               GoRoute(
//                 path: 'product/:id',
//                 name: 'product_detail',
//                 builder: (context, state) {
//                   final id = state.pathParameters['id']!;
//                   return ProductDetailScreen(productId: id);
//                 },
//               ),
//             ],
//           ),

//           // AI FEATURES
//           GoRoute(
//             path: '/ai',
//             name: 'ai',
//             builder: (context, state) => const AiTryOnScreen(),
//             routes: [
//               GoRoute(
//                 path: 'motif',
//                 name: 'ai_motif',
//                 builder: (context, state) => const AiMotifScreen(),
//               ),
//             ],
//           ),

//           // CHAT
//           GoRoute(
//             path: '/chat',
//             name: 'chat',
//             builder: (context, state) => const ChatListScreen(),
//             routes: [
//               GoRoute(
//                 path: 'room/:roomId',
//                 name: 'chat_room',
//                 builder: (context, state) {
//                   final roomId = state.pathParameters['roomId']!;
//                   final partnerName = state.extra as String? ?? '';
//                   return ChatRoomScreen(
//                     roomId: roomId,
//                     partnerName: partnerName,
//                   );
//                 },
//               ),
//             ],
//           ),

//           // COURSES
//           GoRoute(
//             path: '/courses',
//             name: 'courses',
//             builder: (context, state) => const CourseListScreen(),
//             routes: [
//               GoRoute(
//                 path: ':id',
//                 name: 'course_detail',
//                 builder: (context, state) {
//                   final id = state.pathParameters['id']!;
//                   return CourseDetailScreen(courseId: id);
//                 },
//               ),
//             ],
//           ),
//         ],
//       ),

//       // ================= FULL PAGE =================
//       GoRoute(
//         path: '/cart',
//         name: 'cart',
//         builder: (context, state) => const CartScreen(),
//       ),
//       GoRoute(
//         path: '/orders',
//         name: 'orders',
//         builder: (context, state) => const OrdersScreen(),
//       ),
//       GoRoute(
//         path: '/profile',
//         name: 'profile',
//         builder: (context, state) => const ProfileScreen(),
//       ),
//       GoRoute(
//         path: '/custom-order',
//         name: 'custom_order',
//         builder: (context, state) => const CustomOrderScreen(),
//       ),
//     ],
//   );
// });