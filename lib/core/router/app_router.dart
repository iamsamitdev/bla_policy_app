import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/claim/presentation/pages/claims_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/payment/presentation/pages/payments_page.dart';
import '../../features/policy/domain/policy.dart';
import '../../features/policy/presentation/pages/policy_detail_page.dart';
import '../../features/policy/presentation/pages/policy_list_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import 'home_shell.dart';
import 'router_refresh.dart';

part 'app_router.g.dart';

/// GoRouter หลักของแอป + Route Guard (redirect) ที่ผูกกับ Auth State
@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: '/splash',
    // ให้ router คำนวณ redirect ใหม่ทุกครั้งที่ auth state เปลี่ยน
    refreshListenable: ref.watch(routerRefreshProvider),
    redirect: (context, state) {
      final auth = ref.read(authControllerProvider);
      final loc = state.matchedLocation;
      final onSplash = loc == '/splash';
      final onLogin = loc == '/login';

      // ระหว่างกู้ session หรือกำลัง login
      if (auth.isLoading) {
        // ถ้ากำลัง loading อยู่ที่หน้า login (กำลัง submit form) → อยู่หน้า login ต่อ
        if (onLogin) return null;
        // กรณีอื่น (กำลังกู้ session ตอนเปิดแอป) → แสดงหน้า Splash
        return onSplash ? null : '/splash';
      }

      final isLoggedIn = auth.valueOrNull != null;
      // ยังไม่ล็อกอิน → ไปหน้า login (ยกเว้นอยู่หน้า login อยู่แล้ว)
      if (!isLoggedIn) return onLogin ? null : '/login';
      // ล็อกอินแล้วแต่ยังค้างที่ splash/login → เข้าแอป
      if (onSplash || onLogin) return '/home';
      return null;
    },
    routes: [
      // หน้า Splash — แสดงระหว่างกู้ session (อยู่นอก Shell)
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      // หน้า Login อยู่นอก Shell (ไม่มี Bottom Navigation)
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      // Bottom Navigation 5 แท็บ — แต่ละแท็บมี stack แยกของตัวเอง
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            HomeShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: '/home', builder: (c, s) => const HomePage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/policies',
              builder: (c, s) => const PolicyListPage(),
              routes: [
                // /policies/:id — รับ Policy ผ่าน extra (ส่งทั้งก้อนจากการ์ดในลิสต์)
                GoRoute(
                  path: ':id',
                  builder: (c, s) =>
                      PolicyDetailPage(policy: s.extra as Policy),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/claims', builder: (c, s) => const ClaimsPage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/payments', builder: (c, s) => const PaymentsPage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: '/profile', builder: (c, s) => const ProfilePage()),
          ]),
        ],
      ),
    ],
  );
}
