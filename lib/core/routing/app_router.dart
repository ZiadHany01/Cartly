import 'package:cartly/features/auth/presentation/views/auth_home_view.dart';
import 'package:cartly/features/auth/presentation/views/login_view.dart';
import 'package:cartly/features/auth/presentation/views/sign_up_view.dart';
import 'package:cartly/features/splash/views/splash_screen.dart';
import 'package:go_router/go_router.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String home = '/home';
}

abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    errorBuilder: (context, state) => const LoginView(),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const SignUpView(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const AuthHomeView(),
      ),
    ],
  );
}
