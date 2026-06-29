import 'package:cloud_firestore/cloud_firestore.dart';

class SendMessageModel {
  const SendMessageModel({
    required this.createdAt,
    required this.message,
    required this.email,
    required this.userId,
  });

  final Timestamp createdAt;
  final String message;
  final String email;
  final String userId;

  factory SendMessageModel.fromJson(Map<String, dynamic> json) =>
      SendMessageModel(
        createdAt: json['createdAt'],
        message: json['message'],
        email: json['email'],
        userId: json['userId'],
      );

  factory SendMessageModel.fromFirebase(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) => SendMessageModel(
    createdAt: snapshot.data()?['createdAt'] as Timestamp,
    message: snapshot.data()?['message'],
    email: snapshot.data()?['email'],
    userId: snapshot.data()?['userId'],
  );

  Map<String, dynamic> toJson() => {
    'createdAt': createdAt,
    'message': message,
    'email': email,
    'userId': userId,
  };
}
