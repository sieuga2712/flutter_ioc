import 'package:flutter_ioc/core/network/dio_client.dart';
import 'package:flutter_ioc/core/storage/local_storage.dart';
import 'package:flutter_ioc/features/auth/models/switch_account_model.dart';

class NguoiDungService {
  NguoiDungService._();

  static Future<void> luuTuSwitchAccount(KetQuaChuyenTaiKhoan response) async {
    final user = response.user;
    final hoTen = user.hoTen;
    final expiresAt = DateTime.now().millisecondsSinceEpoch +
        response.expiresIn * 1000;

    DioClient().setToken(response.accessToken);

    await Future.wait([
      LocalStorage.saveToken(response.accessToken),
      LocalStorage.saveExpiresAt(expiresAt),
      LocalStorage.luuNguoiDung({
        'tenDayDu': hoTen,
        'chucDanh': user.tenDonVi,
        'tenTat': hoTen.isNotEmpty ? hoTen[0] : '',
      }),
      LocalStorage.luuTaiKhoanChon({
        'idTaiKhoan': user.id.toString(),
        'tenantId': user.tenantId,
        'maTenant': user.maTenant,
        'idDonVi': user.idDonVi.toString(),
        'vaiTro': user.vaiTro,
      }),
      LocalStorage.luuListQuyen(user.quyens),
    ]);
  }
}
