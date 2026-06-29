import 'package:chat_app/feature/home/model/send_message_model.dart';
import 'package:flutter/material.dart';

class ReceiveMessageBubble extends StatelessWidget {
  const ReceiveMessageBubble({
    super.key,
    required this.message,
    required this.shouldShowImg,
  });

  final SendMessageModel message;
  final bool shouldShowImg;
  static const double radius = 8.0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .fromLTRB(50, 7, 5, 7),
      child: Row(
        mainAxisAlignment: .end,
        children: [
          Expanded(
            child: Container(
              padding: const .symmetric(vertical: 8, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: const .only(
                  topLeft: .circular(radius),
                  bottomLeft: .circular(radius),
                  bottomRight: .circular(radius),
                ),
                color: Theme.of(context).colorScheme.secondary,
              ),
              child: Text(
                message.message,
                softWrap: true,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
          const SizedBox(width: 10),
          if (shouldShowImg)
            CircleAvatar(
              radius: 20,
              child: Center(
                child: Text(message.email.substring(0, 2).toUpperCase()),
              ),
            ),
          if(!shouldShowImg)
            const CircleAvatar(radius: 20, backgroundColor: Colors.transparent,)
        ],
      ),
    );
  }
}
