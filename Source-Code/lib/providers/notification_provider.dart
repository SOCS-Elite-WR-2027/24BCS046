import 'package:flutter/foundation.dart';
import '../models/notification_item_model.dart';
import '../repositories/notification_repository.dart';

/// State provider for local in-app notifications.
class NotificationProvider extends ChangeNotifier {
  NotificationProvider(this._repository);

  final NotificationRepository _repository;

  List<NotificationItemModel> _notifications = [];
  bool _isLoading = false;

  List<NotificationItemModel> get notifications =>
      List.unmodifiable(_notifications);
  bool get isLoading => _isLoading;
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> loadNotifications() async {
    _isLoading = true;
    notifyListeners();
    try {
      _notifications = await _repository.fetchNotifications();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addNotification({
    required String title,
    required String body,
  }) async {
    final item = NotificationItemModel(
      id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      body: body,
      createdAtIso: DateTime.now().toIso8601String(),
      isRead: false,
    );
    _notifications = [item, ..._notifications];
    notifyListeners();
    await _repository.saveNotifications(_notifications);
  }

  Future<void> markAsRead(String id) async {
    _notifications = _notifications.map((n) {
      if (n.id != id) return n;
      return NotificationItemModel(
        id: n.id,
        title: n.title,
        body: n.body,
        createdAtIso: n.createdAtIso,
        isRead: true,
      );
    }).toList();
    notifyListeners();
    await _repository.saveNotifications(_notifications);
  }

  Future<void> markAllRead() async {
    _notifications = _notifications
        .map(
          (n) => NotificationItemModel(
            id: n.id,
            title: n.title,
            body: n.body,
            createdAtIso: n.createdAtIso,
            isRead: true,
          ),
        )
        .toList();
    notifyListeners();
    await _repository.saveNotifications(_notifications);
  }
}
