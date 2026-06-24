import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/features/dieu_hanh/pages/dieu_hanh_controller.dart';

class DieuHanhView extends ConsumerWidget {
  const DieuHanhView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final danhSach = ref.watch(dieuHanhProvider);

    return ListView.builder(
      itemCount: danhSach.length,
      itemBuilder: (context, index) => ListTile(title: Text(danhSach[index])),
    );
  }
}
