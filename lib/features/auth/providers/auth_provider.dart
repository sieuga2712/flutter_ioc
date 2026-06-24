import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ioc/core/mock/du_lieu_gia.dart';
import 'package:flutter_ioc/features/auth/services/nguoi_dung_service.dart';
import 'package:flutter_ioc/features/dashboard/services/tong_quan_service.dart';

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

    await Future.delayed(const Duration(milliseconds: 300));

    if (DuLieuGia.taiKhoan[tenTaiKhoan] == matKhau) {
      await Future.wait([
        NguoiDungService.taiVaLuu(tenTaiKhoan),
        TongQuanService.taiVaLuu(),
      ]);
      state = state.copyWith(isLoading: false);
      return true;
    }

    state = state.copyWith(
      isLoading: false,
      errorMessage: 'Tên đăng nhập hoặc mật khẩu không đúng',
    );
    return false;
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
