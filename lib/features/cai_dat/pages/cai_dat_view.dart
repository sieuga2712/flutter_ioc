import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/cai_dat/pages/cai_dat_controller.dart';

class CaiDatView extends ConsumerWidget {
  const CaiDatView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(caiDatProvider);

    return ListView.builder(
      itemCount: danhSach.length,
      itemBuilder: (context, index) => ListTile(title: Text(danhSach[index])),
    );
  }
}
