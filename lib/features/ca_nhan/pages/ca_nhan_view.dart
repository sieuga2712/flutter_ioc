import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/ca_nhan/pages/ca_nhan_controller.dart';

class CaNhanView extends ConsumerWidget {
  const CaNhanView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(caNhanProvider);

    return ListView.builder(
      itemCount: danhSach.length,
      itemBuilder: (context, index) => ListTile(title: Text(danhSach[index])),
    );
  }
}
