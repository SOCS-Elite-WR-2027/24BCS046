/// Domain model representing an in-app notification.
class NotificationItemModel {
  const NotificationItemModel({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAtIso,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String body;
  final String createdAtIso;
  final bool isRead;

  factory NotificationItemModel.fromJson(Map<String, dynamic> json) {
    return NotificationItemModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      createdAtIso: json['createdAtIso'] as String? ?? '',
      isRead: json['isRead'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'createdAtIso': createdAtIso,
      'isRead': isRead,
    };
  }
}
