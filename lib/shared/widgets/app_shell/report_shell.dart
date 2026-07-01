import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/shared/providers/menu_provider.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_header.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_navigation.dart';

class ReportShell extends ConsumerStatefulWidget {
  final Widget child;
  final String path;

  const ReportShell({super.key, required this.path, required this.child});

  @override
  ConsumerState<ReportShell> createState() => _ReportShellState();
}

class _ReportShellState extends ConsumerState<ReportShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final listMenu = ref.watch(menuProvider);
    final menu = listMenu.where((m) => m.path == widget.path).firstOrNull;

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppHeader(
        title: menu?.tenMenu ?? '',
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      drawer: const AppNavigation(),
      body: widget.child,
    );
  }
}
