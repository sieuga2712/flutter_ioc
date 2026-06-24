import 'package:go_router/go_router.dart';
import 'package:flutter_ioc/features/auth/pages/login_view.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const AppShell(),
    ),
  ],
);
