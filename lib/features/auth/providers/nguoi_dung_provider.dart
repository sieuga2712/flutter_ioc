import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class ThongTinNguoiDung {
  final String tenDayDu;
  final String chucDanh;
  final String tenTat;

  const ThongTinNguoiDung({
    required this.tenDayDu,
    required this.chucDanh,
    required this.tenTat,
  });

  factory ThongTinNguoiDung.fromMap(Map<String, String> map) {
    return ThongTinNguoiDung(
      tenDayDu: map['tenDayDu'] ?? '',
      chucDanh: map['chucDanh'] ?? '',
      tenTat: map['tenTat'] ?? '',
    );
  }
}

class NguoiDungNotifier extends StateNotifier<ThongTinNguoiDung?> {
  NguoiDungNotifier() : super(null);

  Future<void> tai() async {
    final data = await LocalStorage.layNguoiDung();
    if (data != null) state = ThongTinNguoiDung.fromMap(data);
  }

  void xoa() => state = null;
}

final nguoiDungProvider =
    StateNotifierProvider<NguoiDungNotifier, ThongTinNguoiDung?>((ref) {
  return NguoiDungNotifier();
});
