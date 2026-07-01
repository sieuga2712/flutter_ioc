import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class MucMenu {
  final int id;
  final int? idCha;
  final String tenMenu;
  final String path;
  final String iconKey;
  final int thuTu;

  const MucMenu({
    required this.id,
    required this.idCha,
    required this.tenMenu,
    required this.path,
    required this.iconKey,
    required this.thuTu,
  });

  factory MucMenu.fromMap(Map<String, dynamic> map) {
    return MucMenu(
      id: map['id'] as int,
      idCha: map['id_cha'] as int?,
      tenMenu: map['ten_menu'] as String? ?? '',
      path: map['path'] as String? ?? '',
      iconKey: map['icon_key'] as String? ?? '',
      thuTu: map['thu_tu'] as int? ?? 0,
    );
  }
}

class MenuNotifier extends StateNotifier<List<MucMenu>> {
  MenuNotifier() : super([]);

  Future<void> tai() async {
    final data = await LocalStorage.layListMenu();
    if (data == null) return;
    state = data.map(MucMenu.fromMap).toList();
  }

  void xoa() => state = [];
}

final menuProvider =
    StateNotifierProvider<MenuNotifier, List<MucMenu>>((ref) {
  return MenuNotifier();
});
