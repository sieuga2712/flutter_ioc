import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/network/api_endpoints.dart';
import 'package:flutter_ioc/core/network/dio_client.dart';
import 'package:flutter_ioc/features/auth/models/login_model.dart';
import 'package:flutter_ioc/features/auth/models/switch_account_model.dart';
import 'package:flutter_ioc/features/auth/services/menu_service.dart';
import 'package:flutter_ioc/features/auth/services/nguoi_dung_service.dart';

class AuthState {
  final bool isLoading;
  final String? errorMessage;

  const AuthState({this.isLoading = false, this.errorMessage});

  AuthState copyWith({bool? isLoading, String? errorMessage}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<bool> login(String tenTaiKhoan, String matKhau) async {
    state = state.copyWith(isLoading: true);

    try {
      // Bước 1: SSO login
      final loginRes = await DioClient().dio.post(
        ApiEndpoints.login,
        data: {'username': tenTaiKhoan, 'password': matKhau},
      );
      final ketQuaDangNhap = KetQuaDangNhap.fromJson(
        loginRes.data as Map<String, dynamic>,
      );
      final ssoToken = ketQuaDangNhap.ssoAccessToken;

      final macDinh = ketQuaDangNhap.accounts.firstWhere(
        (a) => a.laMacDinh,
        orElse: () => ketQuaDangNhap.accounts.first,
      );

      // Bước 2: Switch account → lấy access_token thật + thông tin user đầy đủ
      final switchRes = await DioClient().dio.post(
        ApiEndpoints.switch_account,
        data: {'idTaiKhoan': macDinh.idTaiKhoan},
        options: Options(headers: {'Authorization': 'Bearer $ssoToken'}),
      );
      final ketQuaChuyenTaiKhoan = KetQuaChuyenTaiKhoan.fromJson(
        switchRes.data as Map<String, dynamic>,
      );

      await NguoiDungService.luuTuSwitchAccount(ketQuaChuyenTaiKhoan);
      await MenuService.taiVaLuu();

      state = state.copyWith(isLoading: false);
      return true;
    } on DioException catch (e) {
      final msg = e.response?.data?['message'] as String? ??
          'Đăng nhập thất bại. Vui lòng thử lại.';
      state = state.copyWith(isLoading: false, errorMessage: msg);
      return false;
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
