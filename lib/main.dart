import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/network/dio_client.dart';
import 'package:flutter_ioc/core/router/app_router.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';
import 'package:flutter_ioc/core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final isValid = await LocalStorage.isTokenValid();
  if (isValid) {
    final token = await LocalStorage.getToken();
    if (token != null) DioClient().setToken(token);
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter IOC',
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      routerConfig: appRouter,
    );
  }
}
