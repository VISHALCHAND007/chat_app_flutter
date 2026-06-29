import 'package:chat_app/core/enums/ui_state.dart';
import 'package:chat_app/core/notifications/notifications.dart';
import 'package:chat_app/feature/auth/view_model/auth_view_model.dart';
import 'package:chat_app/feature/home/view/widgets/chat_messages.dart';
import 'package:chat_app/feature/home/view/widgets/new_message.dart';
import 'package:chat_app/feature/home/view_model/home_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(homeViewModel, ((previous, next) {
      if (next.uiState == UiState.error) {
        Notifications.showError(context, next.errorMessage!);
        ref.read(homeViewModel.notifier).clearError();
      }
    }));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Chat'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(authViewModel.notifier).logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: const Column(
        children: [
          Expanded(child: ChatMessages()),
          NewMessage(),
        ],
      ),
    );
  }
}
