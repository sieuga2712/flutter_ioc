import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/dich_vu_cong/pages/dich_vu_cong_controller.dart';

class DichVuCongView extends ConsumerWidget {
  const DichVuCongView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(dichVuCongProvider);

    return ListView.builder(
      itemCount: danhSach.length,
      itemBuilder: (context, index) => ListTile(title: Text(danhSach[index])),
    );
  }
}
