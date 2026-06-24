import 'package:flutter_ioc/core/mock/du_lieu_gia.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';

class TongQuanService {
  TongQuanService._();

  static Future<void> taiVaLuu() async {
    await Future.delayed(const Duration(milliseconds: 200));
    await LocalStorage.luuTongQuan(DuLieuGia.thongKeTongQuan);
  }
}
