import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  static const _validUsername = 'admin';
  static const _validPassword = '123456';

  Future<bool> login(String username, String password) async {
    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(milliseconds: 300));

    if (username == _validUsername && password == _validPassword) {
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
