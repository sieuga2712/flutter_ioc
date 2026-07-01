import 'package:go_router/go_router.dart';
import 'package:flutter_ioc/core/router/page_registry.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';
import 'package:flutter_ioc/features/auth/pages/login_view.dart';
import 'package:flutter_ioc/shared/pages/menu_stats_page.dart';
import 'package:flutter_ioc/shared/pages/not_found_page.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_shell.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/report_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/login',
  errorBuilder: (context, state) => const NotFoundPage(),
  redirect: (context, state) async {
    final isValid = await LocalStorage.isTokenValid();
    final dangOLogin = state.matchedLocation == '/login';
    if (isValid && dangOLogin) return '/home';
    if (!isValid && !dangOLogin) return '/login';
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const AppShell(),
    ),
    GoRoute(
      path: '/menu-stats',
      builder: (context, state) => const MenuStatsPage(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        final path = state.uri.path.replaceFirst('/report', '');
        return ReportShell(path: path, child: child);
      },
      routes: [
        GoRoute(
          path: '/report/:code',
          builder: (context, state) {
            final code = state.pathParameters['code']!;
            final builder = PageRegistry.layBuilder(code);
            if (builder == null) return const NotFoundPage();
            return builder(context);
          },
        ),
        GoRoute(
          path: '/report/:category/:code',
          builder: (context, state) {
            final category = state.pathParameters['category']!;
            final code = state.pathParameters['code']!;
            final builder = PageRegistry.layBuilder('$category/$code');
            if (builder == null) return const NotFoundPage();
            return builder(context);
          },
        ),
      ],
    ),
  ],
);
