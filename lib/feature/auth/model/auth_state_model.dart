import 'package:chat_app/core/enums/ui_state.dart';

class AuthStateModel {
  AuthStateModel({
    this.isLogin = true,
    this.shouldShowPassword = false,
    this.currentUIState = UiState.none,
    this.errorMessage,
  });

  AuthStateModel copyWith({
    bool? isLogin,
    bool? shouldShowPassword,
    UiState? currentUIState,
    String? errorMessage,
  }) {
    return AuthStateModel(
      isLogin: isLogin ?? this.isLogin,
      shouldShowPassword: shouldShowPassword ?? this.shouldShowPassword,
      currentUIState: currentUIState ?? this.currentUIState,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  UiState currentUIState;
  bool isLogin;
  bool shouldShowPassword;
  String? errorMessage;
}
