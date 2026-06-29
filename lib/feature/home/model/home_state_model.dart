import 'package:chat_app/core/enums/ui_state.dart';

class HomeStateModel {
  HomeStateModel({this.uiState = UiState.none, this.errorMessage});

  UiState uiState;
  String? errorMessage;


  HomeStateModel copyWith({
    UiState? uiState,
    String? errorMessage,
}) {
    return HomeStateModel(
      uiState: uiState ?? this.uiState,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
