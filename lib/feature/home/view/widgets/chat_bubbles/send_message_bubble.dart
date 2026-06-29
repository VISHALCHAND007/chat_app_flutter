import 'package:chat_app/feature/home/model/send_message_model.dart';
import 'package:flutter/material.dart';

class SendMessageBubble extends StatelessWidget {
  const SendMessageBubble({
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
      padding: const .fromLTRB(5, 7, 50, 7),
      child: Row(
        children: [
          if (!shouldShowImg)
            const CircleAvatar(radius: 20, backgroundColor: Colors.transparent),
          if (shouldShowImg)
            CircleAvatar(
              radius: 20,
              child: Center(
                child: Text(message.email.substring(0, 2).toUpperCase()),
              ),
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const .symmetric(vertical: 8, horizontal: 15),
              decoration: BoxDecoration(
                borderRadius: const .only(
                  topRight: .circular(radius),
                  bottomLeft: .circular(radius),
                  bottomRight: .circular(radius),
                ),
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text(
                message.message,
                softWrap: true,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
