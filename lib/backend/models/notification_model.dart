import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String id;
  final String? name;
  final String title;
  final String body;
  final DateTime timestamp;

  NotificationModel({
    required this.id,
     this.name,
    required this.title,
    required this.body,
    required this.timestamp,
  });

  factory NotificationModel.fromMap(Map<String, dynamic> data, String id) {
    return NotificationModel(
      id: id,
      name: data['name']??'',
      title: data['title'] ?? '',
      body: data['body'] ?? '',
      timestamp: (data['timestamp'] as Timestamp).toDate(),
    );
  }
}
