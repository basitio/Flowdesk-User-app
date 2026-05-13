import 'package:go_router/go_router.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/registration_screen.dart';
import '../features/home/home_screen.dart';
import '../features/upload/upload_screen.dart';
import '../features/videos/videos_screen.dart';
import '../features/payments/payments_screen.dart';
import '../features/reports/reports_screen.dart';
import '../widgets/app_shell.dart';
import 'app_provider.dart';

class AppRouter {
  static GoRouter createRouter(AppProvider provider) {
    return GoRouter(
      initialLocation: '/login',
      refreshListenable: provider,
      redirect: (context, state) {
        final isLoggedIn = provider.isLoggedIn;
        final isAuthPath = state.uri.toString() == '/login' || state.uri.toString() == '/register';

        if (!isLoggedIn && !isAuthPath) return '/login';
        if (isLoggedIn && isAuthPath) return '/home';

        return null;
      },
      routes: [
        GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
        GoRoute(path: '/register', builder: (_, __) => const RegistrationScreen()),
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
            GoRoute(path: '/upload', builder: (_, __) => const UploadScreen()),
            GoRoute(path: '/videos', builder: (_, __) => const VideosScreen()),
            GoRoute(path: '/payments', builder: (_, __) => const PaymentsScreen()),
            GoRoute(path: '/reports', builder: (_, __) => const ReportsScreen()),
          ],
        ),
      ],
    );
  }
}
