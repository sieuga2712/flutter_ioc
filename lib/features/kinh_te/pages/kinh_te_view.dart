import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/kinh_te/pages/kinh_te_controller.dart';

class KinhTeView extends ConsumerWidget {
  const KinhTeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(kinhTeProvider);

    return ListView.builder(
      itemCount: danhSach.length,
      itemBuilder: (context, index) => ListTile(title: Text(danhSach[index])),
    );
  }
}
