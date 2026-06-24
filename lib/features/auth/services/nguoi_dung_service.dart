import 'package:flutter_ioc/core/mock/du_lieu_gia.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class NguoiDungService {
  NguoiDungService._();

  static Future<void> taiVaLuu(String tenTaiKhoan) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final data = DuLieuGia.nguoiDung[tenTaiKhoan];
    if (data != null) await LocalStorage.luuNguoiDung(data);
  }
}
