import 'package:flutter_riverpod/legacy.dart';
import '../models/user.dart';

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  AuthState({this.user, this.isLoading = false, this.error});

  AuthState copyWith({User? user, bool? isLoading, String? error}) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState());

  void login(String phone) {
    state = state.copyWith(isLoading: true);
    // Simulate API call
    Future.delayed(const Duration(seconds: 2), () {
      state = state.copyWith(
        isLoading: false,
        user: User(id: 'unique_id_123', phoneNumber: phone),
      );
    });
  }

  void logout() {
    state = AuthState();
  }
}
