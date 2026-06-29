import 'package:chat_app/feature/home/model/send_message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class HomeRepository {
  final _firestore = FirebaseFirestore.instance;

  static const String chatCollection = 'chats';

  Future<void> sendMessage(SendMessageModel sendMessage) async {
    await _firestore.collection(chatCollection).add(sendMessage.toJson());
  }

  Stream<List<SendMessageModel>> retrieveMessages() {
    return _firestore
        .collection(chatCollection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (querySnapshot) => querySnapshot.docs
              .map((doc) => SendMessageModel.fromFirebase(doc))
              .toList(),
        );
  }
}
