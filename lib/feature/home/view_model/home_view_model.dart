import 'package:chat_app/core/enums/ui_state.dart';
import 'package:chat_app/feature/home/model/home_state_model.dart';
import 'package:chat_app/feature/home/model/send_message_model.dart';
import 'package:chat_app/feature/home/repository/home_repository.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final _homeRepository = Provider((ref) => HomeRepository());

final homeViewModel =
    StateNotifierProvider<HomeViewModelNotifier, HomeStateModel>((ref) {
      final repository = ref.read(_homeRepository);
      return HomeViewModelNotifier(repository);
    });

class HomeViewModelNotifier extends StateNotifier<HomeStateModel> {
  HomeViewModelNotifier(this._homeRepository) : super(HomeStateModel());

  final HomeRepository _homeRepository;
  final _firebaseAuth = FirebaseAuth.instance;

  void setLoading() => state = state.copyWith(uiState: UiState.loading);

  void setError(String errorMessage) => state = state.copyWith(
    uiState: UiState.error,
    errorMessage: errorMessage,
  );

  void setDataState() => state = state.copyWith(uiState: UiState.data);

  void clearError() => state = state.copyWith(uiState: UiState.none, errorMessage: null);

  Future<void> sendMessage(String message) async {
    try {
      setLoading();
      await _homeRepository.sendMessage(
        SendMessageModel(
          createdAt: Timestamp.now(),
          message: message,
          email: _firebaseAuth.currentUser!.email!,
          userId: _firebaseAuth.currentUser!.uid,
        ),
      );
    } catch (error) {
      setError(error.toString());
    }
  }

  Stream<List<SendMessageModel>> retrieveMessages() {
    return _homeRepository.retrieveMessages();
  }
}
