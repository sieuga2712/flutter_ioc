import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class MucThongKe {
  final String tieuDe;
  final String giaTri;
  final IconData icon;

  const MucThongKe({
    required this.tieuDe,
    required this.giaTri,
    required this.icon,
  });
}

class TongQuanNotifier extends StateNotifier<List<MucThongKe>> {
  TongQuanNotifier() : super([]);

  static const _banDoIcon = {
    'attach_money':          Icons.attach_money,
    'people_outlined':       Icons.people_outlined,
    'assignment_outlined':   Icons.assignment_outlined,
    'notifications_outlined': Icons.notifications_outlined,
  };

  Future<void> tai() async {
    final data = await LocalStorage.layTongQuan();
    if (data == null) return;
    state = data
        .map((e) => MucThongKe(
              tieuDe: e['tieuDe'] ?? '',
              giaTri: e['giaTri'] ?? '',
              icon: _banDoIcon[e['iconKey']] ?? Icons.info_outlined,
            ))
        .toList();
  }
}

final tongQuanProvider =
    StateNotifierProvider<TongQuanNotifier, List<MucThongKe>>((ref) {
  return TongQuanNotifier();
});
