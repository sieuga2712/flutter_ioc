import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';
import 'package:flutter_ioc/shared/providers/navigation_provider.dart';

class AppNavigation extends ConsumerWidget {
  const AppNavigation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: Column(
        children: [
          _UserHeader(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _NhomMenu(
                  icon: Icons.bar_chart,
                  tieuDe: 'Biểu đồ',
                  cacMuc: const [
                    _MucMenu(nhan: 'Tổng quan', tabIndex: 0),
                    _MucMenu(nhan: 'Kinh tế', tabIndex: 1),
                    _MucMenu(nhan: 'Điều hành', tabIndex: 2),
                    _MucMenu(nhan: 'Dịch vụ công', tabIndex: 3),
                  ],
                ),
                _NhomMenu(
                  icon: Icons.settings,
                  tieuDe: 'Hệ thống',
                  cacMuc: const [
                    _MucMenu(nhan: 'Cá nhân', tabIndex: 4),
                    _MucMenu(nhan: 'Cài đặt', tabIndex: 5),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Đăng xuất'),
            onTap: () => _logout(context, ref),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    await LocalStorage.removeToken();
    if (context.mounted) {
      ref.read(currentTabProvider.notifier).state = 0;
      context.go('/login');
    }
  }
}

class _UserHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return UserAccountsDrawerHeader(
      accountName: const Text('Nguyễn Văn A'),
      accountEmail: const Text('Chuyên viên'),
      currentAccountPicture: const CircleAvatar(
        child: Text('A', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _NhomMenu extends ConsumerWidget {
  final IconData icon;
  final String tieuDe;
  final List<_MucMenu> cacMuc;

  const _NhomMenu({
    required this.icon,
    required this.tieuDe,
    required this.cacMuc,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ExpansionTile(
      leading: Icon(icon),
      title: Text(tieuDe),
      initiallyExpanded: true,
      children: cacMuc
          .map(
            (muc) => ListTile(
              contentPadding: const EdgeInsets.only(left: 56, right: 16),
              title: Text(muc.nhan),
              onTap: () {
                ref.read(currentTabProvider.notifier).state = muc.tabIndex;
                Navigator.of(context).pop();
              },
            ),
          )
          .toList(),
    );
  }
}

class _MucMenu {
  final String nhan;
  final int tabIndex;
  const _MucMenu({required this.nhan, required this.tabIndex});
}
