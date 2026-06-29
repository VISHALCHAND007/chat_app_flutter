import 'dart:io';

import 'package:chat_app/feature/auth/model/auth_state_model.dart';
import 'package:chat_app/feature/auth/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../core/enums/ui_state.dart';

class AuthStateNotifier extends StateNotifier<AuthStateModel> {
  AuthStateNotifier(this._authRepository) : super(AuthStateModel());

  final AuthRepository _authRepository;

  void toggleIsLogin() {
    state = state.copyWith(isLogin: !state.isLogin);
  }

  void toggleShouldShowPassword() {
    state = state.copyWith(shouldShowPassword: !state.shouldShowPassword);
  }

  void setLoading() {
    state = state.copyWith(currentUIState: UiState.loading);
  }

  void setData() {
    state = state.copyWith(currentUIState: UiState.data);
  }

  void setError(String errorMessage) {
    state = state.copyWith(
      currentUIState: UiState.error,
      errorMessage: errorMessage,
    );
  }

  void clearError() {
    state = state.copyWith(currentUIState: UiState.none, errorMessage: null);
  }

  Future<void> signup({
    required String email,
    required String password,
    required File? userImage,
  }) async {
    try {
      setLoading();
      await _authRepository.signUp(email: email, password: password);
      setData();
    } catch (error) {
      setError(error.toString());
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      setLoading();
      await _authRepository.login(email: email, password: password);
      setData();
    } catch (error) {
      setError(error.toString());
    }
  }

  Future<void> logout() async {
    try {
      await _authRepository.logout();
    } catch (error) {
      setError(error.toString());
    }
  }

  String get getUid => FirebaseAuth.instance.currentUser!.uid;
}

final _authRepositoryProvider = Provider((ref) => AuthRepository());

final authViewModel = StateNotifierProvider<AuthStateNotifier, AuthStateModel>((
  ref,
) {
  final repository = ref.read(_authRepositoryProvider);
  return AuthStateNotifier(repository);
});
