import 'package:chat_app/feature/auth/view_model/auth_view_model.dart';
import 'package:chat_app/feature/home/view/widgets/chat_bubbles/receive_message_bubble.dart';
import 'package:chat_app/feature/home/view/widgets/chat_bubbles/send_message_bubble.dart';
import 'package:chat_app/feature/home/view_model/home_view_model.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatMessages extends ConsumerStatefulWidget {
  const ChatMessages({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _ChatMessagesState();
  }
}

class _ChatMessagesState extends ConsumerState<ChatMessages> {

  @override
  void initState() {
    super.initState();
    setUpNotifications();
  }

  void setUpNotifications() async {
    final fcm = FirebaseMessaging.instance;
    await fcm.requestPermission();
    // final token = await fcm.getToken();
    // if(kDebugMode) print(token);

    fcm.subscribeToTopic('chat');
  }


  @override
  Widget build(BuildContext context) {
    final currentUserID = ref.read(authViewModel.notifier).getUid;
    final homeViewModelNotifier = ref.watch(homeViewModel.notifier);

    return Padding(
      padding: const .all(16),
      child: StreamBuilder(
        stream: homeViewModelNotifier.retrieveMessages(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error occurred:: ${snapshot.error}'));
          }
          final messages = snapshot.data!;

          return messages.isEmpty
              ? const Center(
                  child: Text(
                    'No messages found!',
                    style: TextStyle(color: Colors.white),
                  ),
                )
              : ListView.builder(
                  reverse: true,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (ctx, ind) {
                    final currentMsg = messages[ind];
                    final nextMsg = ind + 1 < messages.length
                        ? messages[ind + 1]
                        : null;
                    final shouldShowImg = currentMsg.userId != nextMsg?.userId;
                    if (messages[ind].userId == currentUserID) {
                      return SendMessageBubble(
                        message: messages[ind],
                        shouldShowImg: shouldShowImg,
                      );
                    } else {
                      return ReceiveMessageBubble(
                        message: messages[ind],
                        shouldShowImg: shouldShowImg,
                      );
                    }
                  },
                );
        },
      ),
    );
  }
}
