import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/router/page_registry.dart';
import 'package:flutter_ioc/shared/providers/menu_provider.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_header.dart';
import 'package:flutter_ioc/shared/widgets/app_shell/app_navigation.dart';

class MenuStatsPage extends ConsumerStatefulWidget {
  const MenuStatsPage({super.key});

  @override
  ConsumerState<MenuStatsPage> createState() => _MenuStatsPageState();
}

class _MenuStatsPageState extends ConsumerState<MenuStatsPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final listMenu = ref.watch(menuProvider);

    final daCo = listMenu.where((m) => PageRegistry.coPage(m.path)).toList();
    final chuaCo = listMenu.where((m) => !PageRegistry.coPage(m.path)).toList();

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppHeader(
        title: 'Thống kê page menu',
        onMenuTap: () => _scaffoldKey.currentState?.openDrawer(),
      ),
      drawer: const AppNavigation(),
      body: Column(
        children: [
          _TomTat(tong: listMenu.length, daCo: daCo.length, chuaCo: chuaCo.length),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: [
                if (chuaCo.isNotEmpty) ...[
                  _NhanMuc('Chưa có page (${chuaCo.length})', Colors.orange),
                  ...chuaCo.map((m) => _DongMenu(muc: m, daCo: false)),
                  const SizedBox(height: 8),
                ],
                if (daCo.isNotEmpty) ...[
                  _NhanMuc('Đã có page (${daCo.length})', Colors.green),
                  ...daCo.map((m) => _DongMenu(muc: m, daCo: true)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TomTat extends StatelessWidget {
  final int tong;
  final int daCo;
  final int chuaCo;

  const _TomTat({required this.tong, required this.daCo, required this.chuaCo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          _TheSoLieu('Tổng', tong.toString(), Colors.blue),
          const SizedBox(width: 12),
          _TheSoLieu('Đã có', daCo.toString(), Colors.green),
          const SizedBox(width: 12),
          _TheSoLieu('Chưa có', chuaCo.toString(), Colors.orange),
        ],
      ),
    );
  }
}

class _TheSoLieu extends StatelessWidget {
  final String nhan;
  final String giaTri;
  final Color mau;

  const _TheSoLieu(this.nhan, this.giaTri, this.mau);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: mau.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: mau.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(giaTri, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: mau)),
            Text(nhan, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _NhanMuc extends StatelessWidget {
  final String text;
  final Color mau;

  const _NhanMuc(this.text, this.mau);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(text, style: TextStyle(fontWeight: FontWeight.w600, color: mau, fontSize: 13)),
    );
  }
}

class _DongMenu extends StatelessWidget {
  final MucMenu muc;
  final bool daCo;

  const _DongMenu({required this.muc, required this.daCo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: Icon(
        daCo ? Icons.check_circle : Icons.radio_button_unchecked,
        color: daCo ? Colors.green : Colors.orange,
        size: 20,
      ),
      title: Text(muc.tenMenu, style: const TextStyle(fontSize: 14)),
      subtitle: Text(muc.path, style: const TextStyle(fontSize: 11)),
      trailing: muc.idCha != null
          ? const Text('con', style: TextStyle(fontSize: 10))
          : null,
    );
  }
}
