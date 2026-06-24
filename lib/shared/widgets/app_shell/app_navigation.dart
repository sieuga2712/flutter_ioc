import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';
import 'package:flutter_ioc/features/auth/providers/nguoi_dung_provider.dart';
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
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.logout),
                  title: const Text('Đăng xuất'),
                  onTap: () => _logout(context, ref),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    await LocalStorage.removeToken();
    await LocalStorage.xoaNguoiDung();
    if (context.mounted) {
      ref.read(nguoiDungProvider.notifier).xoa();
      ref.read(currentTabProvider.notifier).state = 0;
      context.go('/login');
    }
  }
}

class _UserHeader extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nguoiDung = ref.watch(nguoiDungProvider);
    final tenDayDu = nguoiDung?.tenDayDu ?? '';
    final chucDanh = nguoiDung?.chucDanh ?? '';
    final tenTat   = nguoiDung?.tenTat ?? '';

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 48, 16, 16),
      width: double.infinity,
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 2,
              ),
            ),
            child: CircleAvatar(
              radius: 28,
              child: Text(
                tenTat,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tenDayDu,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
              const SizedBox(height: 4),
              Text(
                chucDanh,
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
        ],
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
      initiallyExpanded: false,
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
