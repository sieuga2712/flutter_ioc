import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/dashboard/pages/dashboard_view.dart';
import 'package:flutter_ioc/features/kinh_te/pages/kinh_te_view.dart';
import 'package:flutter_ioc/features/dieu_hanh/pages/dieu_hanh_view.dart';
import 'package:flutter_ioc/features/dich_vu_cong/pages/dich_vu_cong_view.dart';
import 'package:flutter_ioc/features/ca_nhan/pages/ca_nhan_view.dart';
import 'package:flutter_ioc/features/cai_dat/pages/cai_dat_view.dart';
import 'package:flutter_ioc/features/auth/providers/nguoi_dung_provider.dart';
import 'package:flutter_ioc/features/dashboard/providers/tong_quan_provider.dart';
import 'package:flutter_ioc/shared/providers/navigation_provider.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_header.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_footer.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_navigation.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  static const _titles = [
    'Tổng quan',
    'Kinh tế',
    'Điều hành',
    'Dịch vụ công',
    'Cá nhân',
    'Cài đặt',
  ];

  static const _pages = [
    DashboardView(),
    KinhTeView(),
    DieuHanhView(),
    DichVuCongView(),
    CaNhanView(),
    CaiDatView(),
  ];

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await ref.read(nguoiDungProvider.notifier).tai();
      await ref.read(tongQuanProvider.notifier).tai();
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = ref.watch(currentTabProvider);

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppHeader(
        title: _titles[currentTab],
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      drawer: const AppNavigation(),
      body: IndexedStack(
        index: currentTab,
        children: _pages,
      ),
      bottomNavigationBar: currentTab < 5
          ? AppFooter(
              currentIndex: currentTab,
              onTap: (index) =>
                  ref.read(currentTabProvider.notifier).state = index,
            )
          : null,
    );
  }
}
