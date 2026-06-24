import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/dashboard/providers/tong_quan_provider.dart';

class DashboardView extends ConsumerWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(tongQuanProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: danhSach.map((muc) => _TheThongKe(muc: muc)).toList(),
      ),
    );
  }
}

class _TheThongKe extends StatelessWidget {
  final MucThongKe muc;

  const _TheThongKe({required this.muc});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(muc.icon, size: 32),
        title: Text(muc.tieuDe),
        trailing: Text(
          muc.giaTri,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
    );
  }
}
